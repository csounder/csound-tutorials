<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-guitar-modern.csd: Bohlen-Pierce: Waveguide Guitar
// Richard Boulanger and Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave
Tab2@global:i = ftgen(2, 0, 8193, -27, 0, 1, 512, 1.0092, 1024, 1.0092, 2048, 1.0221, 4096, 1.0396, 8192, 1.0798)
Tab3@global:i = ftgen(3, 0, 16384, 1, "sa_guitar.wav", 0, 0, 0)  // normalized IR

ga1@global:a init 0
ga2@global:a init 0

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3)

// maxalloc 1, 12

turnon 20
instr 1999                        // the end
  event_i "e", 0, 11
endin

instr 1

  // MIDI controlled acoustic guitar
  // commuted waveguide synthesis
  // linear interp. for fractional delays (*biquad*) by now...
  // guitar loop filter from tero tolonen (*FILTER2*)
  // impulse response from dr. julius smith
  // implemented by josep m comajuncosas / augâ´98-febâ´99
  // note there is no compensation yet
  // for the phase delay induced by the loop filter.
  // anyway the guitar is not terribly out of tune ;-)

  vol:k = 0.944882                // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063               // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  // model parameters : better not touch them !
  att1:i = 0.996                  // attenuation
  fco1:i = -0.058                 // freq dependent decay

  att2:i = 0.992                  // attenuation
  fco2:i = -0.053                 // freq dependent decay
  chorus:i = 1.002                // detuning factor ~1

  amp:i = 1.53                    // expected maximum output amplitude

  // MIDI setup

  freq:i = cpstuni(p4, gpierce)

  ampn:i = 1 * p5 / 127           // normalised amplitude

  ipluck:i = 0.5 * (1.05 - ampn)  // pluck point (dependent on note loudness)

  kmp:k = linsegr:k(1, 10, 1, 0.04, 0) // add some release

  // table lookup for fine tuning up to .08*sr (about 3500Hz at sr=44100, enough for a guitar)
  // kfreqn  = kfreq/sr
  // kfreqncorr tablei kfreqn/.08,2,1,0,0
  // kfreq   = kfreq*kfreqncorr

  dlt1:k = 1 / freq
  dlt2:k = dlt1 / chorus

  // calculations for fractional delay interpolation filter
  // delay time *in samples* (integer)
  dltn1:k = int(sr * dlt1)
  dltn2:k = int(sr * dlt2)
  // remainig fractional delay *in fractions of a sample
  dltf1:k = frac(sr * dlt1)       // note than time=int(time)+frac(time) ;-)
  dltf2:k = frac(sr * dlt2)

  // string excitation (single impulse) convolved w.ir of the body
  // ir of the body of course...

  knoise:k = oscil1i(0, 1, ftlen(3) / sr, 3)
  anoise:a = upsamp(knoise)

  // lowpass filter the excitation signal
  // at low amplitude levels
  anoise = butterlp(anoise, ampn * ampn * sr / 2) // tune this at your own taste

  // filtering caused by plucking point

  acomb:a = delay(anoise, ipluck * freq)
  noize:a = anoise - acomb

  // set waveguide
  // w. loop filter and fractional delay filter
  // 2 parallel structures to simulate coupling of vertical & horizontal polarisations

  wgout1:a init 0
  wgout2:a init 0

  input:a = noize

  imp:i = 0.5
  input1:a = input * imp
  input2:a = input * (1 - imp)

  temp1:a delayr 1 / 20
  wg1:a = deltapn(dltn1)
  lpf1:a = filter2:a(wg1, 1, 1, 1 + fco1, fco1)
  fdf1:a = biquad(lpf1, 1 - dltf1, dltf1, 0, 1, 0, 0)
  wgout1 = att1 * fdf1
  delayw input1 + wgout1

  igc:i = 0.01

  temp2:a delayr 1 / 20
  wg2:a = deltapn(dltn2)
  lpf2:a = filter2:a(wg2, 1, 1, 1 + fco2, fco2)
  fdf2:a = biquad(lpf2, 1 - dltf2, dltf2, 0, 1, 0, 0)
  wgout2 = 0.97 * att2 * lpf2
  delayw input2 + igc * wgout1 + wgout2

  input2 = wgout2

  imo:i = 0.5

  aout:a = imo * wgout1 + (1 - imo) * wgout2

  sig:a = amp * ampn * kmp * vol * aout
  // sound output
  sig = clip(sig, 1, 28000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL, aR
  vincr ga1, aL * 0.34
  vincr ga2, aR * 0.34
endin

instr 20
  denorm ga1, ga2
  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)
  aL:a, aR:a reverbsc Lin, Rin, 0.850, 12000, sr, 0.5, 1
  aL = clip(aL, 1, 30000)
  aR = clip(aR, 1, 30000)
  outs aL, aR
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds

// Tuning table calibrated from 220 hz up to 3520 hz (4 octaves)
// This table goes from dc to 0.08*sr only !

// DATA USED FOR THIS TABLE :
// Expected freq. -> corr. factor (multiply expected freq. by this)
// 220  =  0.005*sr ->  * 1.0092 (at  0.0625th of the table length)     :point 512
// 440  =  0.01*sr  ->  * 1.0092 (id. at  0.125)                             :point 1024
// 880  =  0.02*sr  ->  * 1.0221 (id. at  0.25)                              :point 2048
// 1760 = 0.04*sr -> * 1.0396 (id. at 0.5) :point 4096
// 3520 = 0.08*sr -> * 1.0798 (id. at 1) :point 8192

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
