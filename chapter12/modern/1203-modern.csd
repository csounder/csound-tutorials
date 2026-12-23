<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1203-modern.csd: Simple Phase Modulation
// Russell Pinkston. From The Csound Book, chapter 12. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 2048, 10, 1)  // sine

instr 1203                                   // simple phase modulation
  amp:i = p4
  pitch:i = cpspch(p5) + p18                   // detuned by p18
  carrier:i = pitch * p6
  modulator:i = pitch * p7
  index:i = p8 / (2 * $M_PI)                   // from radians to a fraction of one cycle
  env:k = linseg(0, p9, amp, p10, p11 * amp, p3 - p9 - p10 - p12, p11 * amp, p12, 0)
  bright:k = linseg(p13, p14, 1, p15, p16, p3 - p14 - p15 - p17, p16, p17, p13)

  // the carrier is a phasor that reads a sine, and the modulator pushes its phase
  mod:a = oscili(index * bright, modulator, Sine)
  phase:a = phasor(carrier)
  outall(tablei:a(phase + mod, Sine, 1, 0, 1) * env)
endin
</CsInstruments>
<CsScore>
//ins   strt   dur  amp  pch   cfac  mfac  index  rise  dec  afact  rel  xfac1  xris  xdec  xfac2  xrel  detune
i 1203  0      1    0.6  8.09  1     1     5      .05   .01  1      .2   0      .1    .5    .25    .25   0
i 1203  2      1    0.6  8.09  3     1     2      .05   .01  1      .2   0      .1    .01   1      .25   0
i 1203  4      1    0.6  6.09  5     1     1.5    .05   .01  1      .2   0      .1    .01   1      .25   0
i 1203  6      1    0.6  8.09  3     2     4      .05   .01  1      .2   .5     .1    .01   1      .25   0

// THREE NOTES, SLIGHTLY DETUNED, WITH SLIGHTLY STAGGERED ENTRANCES
//ins   strt   dur  amp  pch   cfac  mfac  index  rise  dec  afact  rel  xfac1  xris  xdec  xfac2  xrel  detune
i 1203  8      6    0.3  6.00  1     1.4   10     3     1.9  .7     1    0      3     1.9   .25    1     0
i 1203  8.005  6    0.3  6.00  1     1.4   10     3     1.9  .7     1    0      3     1.9   .25    1     1
i 1203  8.012  6    0.3  6.00  1     1.4   10     3     1.9  .7     1    0      3     1.9   .25    1     -1
</CsScore>
</CsoundSynthesizer>
