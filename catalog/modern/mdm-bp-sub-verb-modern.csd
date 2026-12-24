<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-bp-sub-verb-modern.csd: Bohlen-Pierce: Saw in a Costello Reverb
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

gfn1@global:i = ftgen(1, 0, 16384, 10, 1, 0.5, 0.333333, 0.25, 0.2, 0.166667, 0.142857, 0.125, 0.111111, 0.1, 0.090909, 0.083333, 0.076923)

// Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gpierce@global:i = ftgen(22, 0, 32, -2, 13, 3, 261.625565, 60, 1 / 1, 4825 / 4434, 5794 / 4893, 8989 / 6976, 11146 / 7949, 3691 / 2419, 16310 / 9823, 1646 / 911, 7257 / 3691, 8680 / 4057, 19573 / 8407, 21451 / 8467, 25504 / 9251, 3 / 1)

// maxalloc 1, 12

turnon 20
instr 1999          // the end
  event_i "e", 0, 11
endin

instr 1

  vol:k = 0.944882  // controller 7, 0 to 1
  vol = port(vol, 0.1)

  kpan:k = 0.496063 // controller 6, 1 to 0
  kpan = port(kpan, 0.1)

  kflt:k = 9512.6   // controller 9, 300 to 12000
  kflt = port(kflt, 0.1)

  cps:i = cpstuni(p4, gpierce)
  amp:i = 5000 * p5 / 127

  env:k = madsr:k(0.02, 0.2, 0.9, 0.2)

  cut:k = cps + kflt

  // synth

  a1:a = oscili:a(amp, cps, 1)
  a2:a = oscili:a(amp, cps + 0.1, 1)
  a3:a = oscili:a(amp, cps - 0.1, 1)

  mix:a = (a1 + a2 + a3) / 3

  aflt:a = resonx(mix, cut, cut * 0.65, 8, 2)

  sig:a = aflt * vol * env

  sig = clip(sig, 1, 18000)
  aL:a = sig * kpan
  aR:a = sig * (1 - kpan)
  outs aL / 96376, aR / 96376
  vincr ga1, aL * 0.44
  vincr ga2, aR * 0.44
endin

// Reverb
// Coded by Sean Costello, October 1999

instr 20

  denorm ga1, ga2

  Lin:a = buthp(ga1, 111)
  Rin:a = buthp(ga2, 111)

  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0
  filt5:a init 0
  filt6:a init 0
  filt7:a init 0
  filt8:a init 0

  idel1:i = (2473.000 / sr)
  idel2:i = (2767.000 / sr)
  idel3:i = (3217.000 / sr)
  idel4:i = (3557.000 / sr)
  idel5:i = (3907.000 / sr)
  idel6:i = (4127.000 / sr)
  idel7:i = (2143.000 / sr)
  idel8:i = (1933.000 / sr)

  igain:i = 0.9     // gain of reverb. Adjust empirically
  // for desired reverb time. .6 gives
  // a good small "live" room sound, .8
  // a small hall, .9 a large hall,
  // .99 an enormous stone cavern.

  pitchmod:i = 1    // amount of random pitch modulation
  // for the delay lines. 1 is the "normal"
  // amount, but this may be too high for
  // held pitches such as piano tones.
  // Adjust to taste.

  itone:i = 820     // Cutoff frequency of lowpass filters
  // in feedback loops of delay lines,
  // in Hz. Lower cutoff frequencies results
  // in a sound with more high-frequency
  // damping.

  // k1-k8 are used to add random pitch modulation to the
  // delay lines. Helps eliminate metallic overtones
  // in the reverb sound.

  k1:k = randi:k(0.001, 3.1, 0.06)
  k2:k = randi:k(0.0011, 3.5, 0.9)
  k3:k = randi:k(0.0017, 1.11, 0.7)
  k4:k = randi:k(0.0006, 3.973, 0.3)
  k5:k = randi:k(0.001, 2.341, 0.63)
  k6:k = randi:k(0.0011, 1.897, 0.7)
  k7:k = randi:k(0.0017, 0.891, 0.9)
  k8:k = randi:k(0.0006, 3.221, 0.44)

  // apj is used to calculate "resultant junction pressure" for
  // the scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. If you wish to
  // add more delay lines, simply add them to the following
  // equation, and replace the .25 by 2/N, where N is the
  // number of delay lines.

  apj:a = 0.25 * (filt1 + filt2 + filt3 + filt4 + filt5 + filt6 + filt7 + filt8)

  dum1:a delayr 1
  adel1:a = deltapi(idel1 + k1 * pitchmod)
  delayw Lin + apj - filt1

  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * pitchmod)
  delayw Rin + apj - filt2

  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * pitchmod)
  delayw Lin + apj - filt3

  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * pitchmod)
  delayw Rin + apj - filt4

  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * pitchmod)
  delayw Lin + apj - filt5

  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * pitchmod)
  delayw Rin + apj - filt6

  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * pitchmod)
  delayw Lin + apj - filt7

  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * pitchmod)
  delayw Rin + apj - filt8

  // 1st order lowpass filters in feedback
  // loops of delay lines.

  filt1 = tone(adel1 * igain, itone)
  filt2 = tone(adel2 * igain, itone)
  filt3 = tone(adel3 * igain, itone)
  filt4 = tone(adel4 * igain, itone)
  filt5 = tone(adel5 * igain, itone)
  filt6 = tone(adel6 * igain, itone)
  filt7 = tone(adel7 * igain, itone)
  filt8 = tone(adel8 * igain, itone)

  // The outputs of the delay lines are summed
  // and sent to the stereo outputs. This could
  // easily be modified for a 4 or 8-channel
  // sound system.

  aL:a = (filt1 + filt3 + filt5 + filt7)
  aR:a = (filt2 + filt4 + filt6 + filt8)

  aL = clip(aL, 1, 20000)
  aR = clip(aR, 1, 20000)
  outs aL / 96376, aR / 96376
  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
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
