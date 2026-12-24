<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-gamma1-modern.csd: A Tune That Wanders
// Skupinsk. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  k1:k = linen:k(0.473, 0.1, p3, 0.1)
  k2:k = linen:k(5000, 0.5, p3, 0.2)
  a1:a = oscil:a(k1, cpspch(p5), 1)
  // a2       oscil     k2,   cpspch(p5 * 1.5), 1
  // a2       reverb    a1, .5
  // a3       balance   (a2 + a1), a1
  kpan:k = oscil:k(1, 0.25, 1)
  outs a1 * (1 + kpan) / 2, a1 * (1 - ((1 + kpan) / 2))

endin
</CsInstruments>
<CsScore>
t 0 60
i 1 0 .5 .2 8.07
i 1 + .  .  8.08
i 1 + .  .  8.07
i 1 + .  .  8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 + . . 8.07
i 1 + . . 8.08
i 1 + . . 8.07
i 1 + . . 8.04

i 1 0 3 .2 7.01
i 1 + 1 .  7.03
i 1 + 2 .  7.04
i 1 + 2 .  7.01

i 1 9 3 . 7.01
i 1 + 1 . 7.03
i 1 + 2 . 7.04
i 1 + 2 . 7.01
i 1 + 8 . 7.07
e
</CsScore>
</CsoundSynthesizer>
