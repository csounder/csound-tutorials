<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-cstil12-modern.csd: Pitch Space with Glissandi
// Composers Desktop Project. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65, 7, 0, 64, 1)
Tab2@global:i = ftgen(2, 0, 129, 7, 0, 64, 1, 64, 0)
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, .5, .6, 0, .4)

// CSTIL12.orc defined pitch-space filled with glissando textures
// uses 13 score parameters as follows:
// p3 - duration
// p4 - ampiitude
// p5 - 1st PCH, upper pitch trace
// p6 - 2nd PCH, upper pitch trace
// p7 - 1st PCH, lower pitch trace
// p8 - 2nd PCH, lower pitch trace
// p9 - number of sweeps per second
// p10 - envelope rise time
// p11 - envelope decay time
// p12 - points to hatch type 1 2 or 3
// p13 - switch for 1 (single) or 2 (double) sweep

instr 1
  k1:k = line:k(cpspch(p5), p3, cpspch(p6))  // upper ghost line
  k2:k = line:k(cpspch(p7), p3, cpspch(p8))  // lower ghost line
  k3:k = oscili:k(k1 - 32, p9, p13, -1)      // p13: 1. if singlesweep is req'd
  // 2. if doublesweep is req'd: 2 if double sweep is req'd
  k4:k = (k1 - k2) - k3                      // inverse (down line)
  k5:k = linen:k(p4, p10, p3, p11)           // envelope

  if p12 == 1 goto uphatch
  if p12 == 2 goto downhatch
  if p12 == 3 goto mixhatch

uphatch:
  a1:a = oscili:a(k5, k2 + k3, 3, -1)
  goto out

downhatch:
  a1 = oscili:a(k5, k2 + k4, 3, -1)
  goto out

mixhatch:
  a1 = oscili:a(k5 / 2, k2 + k3, 3, -1)
  a2:a = oscili:a(k5 / 2, k2 + k4, 3, -1)
  a1 = a1 + a2

out:
  outall a1
endin
</CsInstruments>
<CsScore>
// PFIELDS
// 1   2         3         4         5         6         7         8         9         10        11        12        13

i 1 0   1  .305 8.03  8.03 8.00  8.00 4  .02 0   1 2
i 1 1   1  .305 8.03  9.03 8.00  9.00 4  0   0   1 2
i 1 2   2  .305 9.03  9.03 900   9.00 4  0   .02 1 2
i 1 4   1  .458 11.00 8.00 5.00  7.09 12 .02 0   3 1
i 1 5   1  .458 8.00  8.00 7.09  7.09 12 0   0   3 1
i 1 6   .5 .458 10.00 8.03 6.00  8.00 9  0   0   3 1
i 1 6.5 .5 .458 8.03  8.03 8.00  8.00 9  0   .02 3 1
i 1 7   .5 .61  9.03  8.09 7.03  8.06 6  .02 0   3 1
i 1 7.5 .5 .61  8.09  8.09 8.06  8.06 6  0   .02 3 1
i 1 0   8  .244 11.00 7.00 10.00 6.00 1  0.5 0.5 2 1
e
</CsScore>
</CsoundSynthesizer>
