<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// toot13-modern.csd - Spectral Fusion
// from An Instrument Design TOOTorial by Dr. Richard Boulanger
// MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

Sine@global:i    = ftgen(0, 0, 8192, 10, 1)
Sigmoid@global:i = ftgen(0, 0, 2048, 19, 0.5, 1, 270, 1)

instr Fusion
  amp:i  = ampdbfs(p4) / 2            // each layer is a pair of generators
  freq:i = p5

  // 1. plucked string attack (times are portions of p3)
  pluckEnv:a = linseg(p6, p7 * p3, 0, p3 * (1 - p7), 0)
  string1:a  = pluck(amp, freq, freq, 0, 1)
  string2:a  = pluck(amp, freq * 1.003, freq * 1.003, 0, 1)
  strings:a  = (string1 + string2) * pluckEnv

  // 2. FM sustain: one envelope shapes both loudness and brightness
  fmEnv:k = linseg(0, p9 * p3, p8, p10 * p3, 0, p3 * (1 - p9 - p10), 0)
  index:k = fmEnv * p11
  fm1:a   = foscili(amp, freq, 1, 2, index, Sine)
  fm2:a   = foscili(amp, freq * 1.003, 1.003, 2.003, index, Sine)
  fm:a    = (fm1 + fm2) * interp(fmEnv)

  // 3. vocal release: a formant at 650 Hz
  voiceEnv:a = linseg(0, p15 * p3, p14, p3 * (1 - p15), 0)
  vib:k      = lfo(p12, p13)
  voice1:a   = fof(amp, freq + vib, 650, 0, 40, .003, .017, .007, 10, Sine, Sigmoid, p3)
  voice2:a   = fof(amp, freq * 1.001 + vib * .009, 650, 0, 40, .003, .017, .007, 10, Sine, Sigmoid, p3)
  voice:a    = (voice1 + voice2) * voiceEnv

  outall(strings + fm + voice)
endin

</CsInstruments>
<CsScore>
//                                p6     p7     p8   p9    p10   p11    p12    p13   p14    p15
//  instr     start dur dBFS freq plkAmp plkDur fmAmp fmRise fmDec index vibDep vibRate voxAmp voxRise
i   "Fusion"  0     5   -10  200  .8     .3     .7    .2     .35   8     1      5       3      .5
i   "Fusion"  5     8   -10  100  .8     .4     .7    .35    .35   7     1      6       3      .7
i   "Fusion"  13    13  -10  50   .8     .3     .7    .2     .4    6     1      4       3      .6

</CsScore>
</CsoundSynthesizer>
