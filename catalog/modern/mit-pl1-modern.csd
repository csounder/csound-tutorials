<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-pl1-modern.csd: Five Kinds of Pluck
// Sprouse. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // a simple averaging instrument
  k1:k = linen:k(p5, 0, p3, 0.5)
  a1:a = pluck(k1, cpspch(p4), cpspch(p4), 0, 1)
  outall a1
endin

instr 4  // a simple averaging with a 2x buffer size
  k1:k = linen:k(p5, 0, p3, 0.5)
  a1:a = pluck(k1, cpspch(p4), cpspch(p4 * 2), 0, 1)
  outall a1
endin

instr 3  // a weighted averaging instrument with .9,.1 weights
  k1:k = linen:k(p5, 0, p3, 0.5)
  a1:a = pluck(k1, cpspch(p4), cpspch(p4), 0, 5, 0.9, 0.1)
  outall a1
endin

instr 2  // a first order recursive filter instrument
  k1:k = linen:k(p5, 0, p3, 0.5)
  a1:a = pluck(k1, cpspch(p4), cpspch(p4), 0, 6)
  outall a1
endin

instr 5  // a stretched drum, roughness .02, stretch 3
  k1:k = linen:k(p5, 0, p3, 0.5)
  a1:a = pluck(k1, cpspch(p4), cpspch(p4), 0, 4, 0.02, 3)
  outall a1
endin

instr 6  // a simple drum instrument with roughness .05
  k1:k = linen:k(p5, 0, p3, 0.5)
  a1:a = pluck(k1, cpspch(p4), cpspch(p4), 0, 3, 0.05)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0    5.25 6.09 .323
i 1 5    2.5  7.03 .485
i 1 8.5  1    6.11 .
i 1 20.5 2    6.04 .162

i 2 11.5 .5  7.03 .485
i 2 11.7 .5  7.10 >
i 2 11.9 1.6 7.11 >
i 2 12.1 1.4 8.03 >
i 2 12.3 1.2 8.06 .0809

i 4 3 1 8.09 .485
i 4 4 . 8.11 .

i 4 7.5 .5 8.10 .485
i 4 8   .2 8.09 .
i 4 8.1 .  8.04 .
i 4 8.2 .  7.11 .
i 4 8.3 .  7.07 .
i 4 8.4 .  7.00 .

i 3 1    .75  7.09 .485
i 3 1.75 1.25 7.11 .
i 3 5.66 1.33 7.10 .

i 1 8.7 .8 7.08 .162
i 1 8.9 .6 7.11 >
i 1 9.1 .4 8.03 >
i 1 9.3 .2 8.06 .485

i 4 19    .75 7.11 .485
i 4 19.17 .58 7.08 >
i 4 19.34 .41 7.06 >
i 4 19.5  2   7.04 .162

i 2 2    1    8.02 .485
i 2 2.33 .66  8.06 .
i 2 2.66 .33  8.09 .
i 2 6    2    8.01 .
i 2 6.33 1.66 8.06 .
i 2 6.66 1.33 8.08 .

i 2 9.5   1.25 8.11 .485
i 2 10.5  1.25 8.06 .
i 2 13.5  .5   8.11 .
i 2 13.83 .    9.00 .
i 2 14.16 .    9.02 .

i 6 18.5  .5 8.11 .485
i 6 18.67 .  8.08 .
i 6 18.76 .  8.06 .
i 6 18.84 .  8.04 .

i 5 13 2 8.02 .485
e
</CsScore>
</CsoundSynthesizer>
