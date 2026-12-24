<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-verb-epiano-modern.csd: FM Piano in a Costello Reverb
// Sean Costello. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

ga1@global:a init 0
gfn1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1           // counterpoint homework

  // init

  iamp:i = 1250 * p5 / 127
  kamp:k = iamp
  cps:k = cpsmidinn(p4)
  ndx:k = expon:k(1, 0.3, 0.01)

  // synth

  a1:a = foscili(kamp, cps, 1, 12, ndx, 1)
  a2:a = foscili(kamp, cps + 0.1, 1, 12, ndx, 1)
  a3:a = foscili(kamp, cps - 0.1, 1, 12, ndx, 1)

  osc:a = a1 + a2 + a3

  env:k = mxadsr:k(0.01, 0.1, 0.8, 0.1)

  osc = osc * 0.5

  outs (osc * env) / 14895, (osc * env) / 14895

  ga1 = ga1 + (osc + 0.1)

endin

// Reverb
// 8 delay line FDN reverb, with feedback matrix based upon
// physical modeling scattering junction of 8 lossless waveguides
// of equal characteristic impedance. Based on Julius O. Smith III,
// "A New Approach to Digital Reverberation using Closed Waveguide
// Networks," Proceedings of the International Computer Music
// Conference 1985, p. 47-53 (also available as a seperate
// publication from CCRMA), as well as some more recent papers by
// Smith and others.
// Coded by Sean Costello, October 1999
instr 25          // Reverb
  // Note: ga1 is the global input to the reverb.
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

  igain:i = 0.89  // gain of reverb. Adjust empirically
  // for desired reverb time. .6 gives
  // a good small "live" room sound, .8
  // a small hall, .9 a large hall,
  // .99 an enormous stone cavern.

  pitchmod:i = 1  // amount of random pitch modulation
  // for the delay lines. 1 is the "normal"
  // amount, but this may be too high for
  // held pitches such as piano tones.
  // Adjust to taste.

  itone:i = 420   // Cutoff frequency of lowpass filters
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
  delayw ga1 + apj - filt1

  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * pitchmod)
  delayw ga1 + apj - filt2

  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * pitchmod)
  delayw ga1 + apj - filt3

  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * pitchmod)
  delayw ga1 + apj - filt4

  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * pitchmod)
  delayw ga1 + apj - filt5

  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * pitchmod)
  delayw ga1 + apj - filt6

  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * pitchmod)
  delayw ga1 + apj - filt7

  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * pitchmod)
  delayw ga1 + apj - filt8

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

  out1:a = (filt1 + filt3 + filt5 + filt7)
  out2:a = (filt2 + filt4 + filt6 + filt8)

  outs out1 / 14895, out2 / 14895

  ga1 = 0
endin
</CsInstruments>
<CsScore>
i 25 0 30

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
e
</CsScore>
</CsoundSynthesizer>
