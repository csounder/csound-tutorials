<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-waveguide-guitar-modern.csd: Waveguide Guitar on the Keys
// Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sine wave
Tab2@global:i = ftgen(2, 0, 8193, -27, 0, 1, 512, 1.0092, 1024, 1.0092, 2048, 1.0221, 4096, 1.0396, 8192, 1.0798)
Tab3@global:i = ftgen(3, 0, 16384, 1, "zGuitar.wav", 0, 0, 0)  // normalized IR

instr 3
  // MIDI controlled acoustic guitar
  // commuted waveguide synthesis
  // linear interp. for fractional delays (*biquad*) by now...
  // guitar loop filter from tero tolonen (*FILTER2*)
  // impulse response from dr. julius smith
  // implemented by josep m comajuncosas / augâ´98-febâ´99
  // note there is no compensation yet
  // for the phase delay induced by the loop filter.
  // anyway the guitar is not terribly out of tune ;-)

  // model parameters : better not touch them !
  att1:i = 0.996                        // attenuation
  fco1:i = -0.058                       // freq dependent decay

  att2:i = 0.992                        // attenuation
  fco2:i = -0.053                       // freq dependent decay
  chorus:i = 1.002                      // detuning factor ~1

  amp:i = 0.732                         // expected maximum output amplitude

  // MIDI setup
  frequency:i = pchmidinn(p4)
  // print               ifrequency                                             ; displays current note being played
  ifreq:i = cpsmidinn(p4)

  ampn:i = 1 * p5 / 127                 // normalised amplitude
  // print     iampn

  ipluck:i = 0.5 * (1.05 - ampn)        // pluck point (dependent on note loudness)

  kmp:k = linsegr:k(1, 10, 1, 0.04, 0)  // add some release

  kfreq:k = cpsmidinn(p4)               // + range in semitones (+-2?)

  // table lookup for fine tuning up to .08*sr (about 3500Hz at sr=44100, enough for a guitar)
  // kfreqn  = kfreq/sr
  // kfreqncorr tablei kfreqn/.08,2,1,0,0
  // kfreq   = kfreq*kfreqncorr

  dlt1:k = 1 / kfreq
  dlt2:k = dlt1 / chorus

  // calculations for fractional delay interpolation filter
  // delay time *in samples* (integer)
  dltn1:k = int(sr * dlt1)
  dltn2:k = int(sr * dlt2)
  // remainig fractional delay *in fractions of a sample
  dltf1:k = frac(sr * dlt1)             // note than time=int(time)+frac(time) ;-)
  dltf2:k = frac(sr * dlt2)

  // string excitation (single impulse) convolved w.ir of the body
  // ir of the body of course...

  knoise:k = oscil1i(0, 1, ftlen(3) / sr, 3)
  anoise:a = upsamp(knoise)

  // lowpass filter the excitation signal
  // at low amplitude levels
  anoise = butterlp(anoise, ampn * ampn * sr / 2) // tune this at your own taste

  // filtering caused by plucking point

  acomb:a = delay(anoise, ipluck * ifreq)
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

  // sound output
  outall amp * ampn * kmp * aout

endin
</CsInstruments>
<CsScore>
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
i 3 0   0.66 48 100
i 3 0.6 0.66 55 80
i 3 1.2 0.66 60 90
i 3 1.8 0.66 63 85
i 3 2.4 0.66 67 95
i 3 3   0.66 72 110
i 3 3.6 0.66 70 90
i 3 4.2 1.32 67 80
i 3 5.4 3    48 85
i 3 5.4 3    60 85
i 3 5.4 3    63 85
i 3 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
