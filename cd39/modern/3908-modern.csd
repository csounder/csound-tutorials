<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3908-modern.csd: An Etude
// Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 513, 10, 1)  // SINE
Altered@global:i  = ftgen(3, 0, 513, 10, 3, 1, 0, .25, .3, .76)  // SIX PARTIALS
Cosine@global:i   = ftgen(4, 0, 513, 9, 1, 1, 90)  // COSINE
Partials@global:i = ftgen(5, 0, 513, 10, 1, .2, 0, .06, 0, .4)  // ALTERED SINE
Square@global:i   = ftgen(8, 0, 256, 7, 0, 0, 1, 128, 1, 0, -1, 128, -1)  // SQUARE
Cheby1@global:i   = ftgen(31, 0, 513, 13, 1, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)  // GEN13 FOR WAVESHAPING
Cheby2@global:i   = ftgen(32, 0, 513, 13, 1, 1, .9, .8, .7, .6, .7, .8, .9, 1)  // GEN13 FOR WAVESHAPING

instr 1                                                   // chebyshev bass
  i1:i = cpspch(p4)
  // long or short cheby variant
  if p3 > 0.7 goto long
  k1:k = linen:k(0.5, 0.03, p3, 0.07)                     // driving oscil env
  k2:k = expon:k(1, p3, 0.2)
  k1 = k2 * k1
  k10:k = expseg:k(3e-9, 0.03, p5, p3 - 0.1, p5 * 0.5, 0.07, 3e-9) // amp env
  goto final
long:
  k1 = linen:k(0.5, p3 * 0.4, p3, p3 * 0.2)               // driving oscil env
  k2 = line:k(1, p3, 0.5)
  k1 = k2 * k1
  k10 = expseg:k(3e-9, p3 / 20, p5, 0.85 * p3, p5 * 0.8, p3 / 10, 3e-9) // amp env
final:
  a1:a = oscili:a(k1, i1, 3)
  a2:a = tablei:a(a1, p6, 1, 0.5)                         // tables A1 to FN13, others normalize
  a3:a = balance(a2, a1)
  a4:a = comb(a3, 1, 1 / i1)
  a5:a = ((a3 * 0.15) + (a4 * 0.25)) * k10
  ga1@global:a = a5 * p7
  ga2@global:a = a5 * (1 - p7)
  outch 1, ga1, 2, ga2
endin

instr 3                                                   // short attack
  // p4=PCH p5=amp p6=CHNL1AMP p7=function
  i1:i = cpspch(p4)
  k1:k = expseg:k(0.001, 0.01, 1.3, p3 - 0.01, 0.001)
  k2:k = expseg:k(0.001, 0.03, 1.3, p3 - 0.03, 0.001)
  k1 = k1 * k2
  k3:k = randi:k(3, 3.7)
  k4:k = randi:k(3, 4, 0.1)
  k5:k = line:k(5, p3, 2)
  k6:k = line:k(8, p3, 4)
  k7:k = line:k(3, p3, 5.5)
  k8:k = oscil:k(6, k5, 1)
  k9:k = oscil:k(4, k6, 1)
  k10:k = oscil:k(9, k7, 1)
  a1:a = oscili:a(1, i1 + k8, p7)
  a2:a = oscili:a(1, i1 + k3 + k9, p7)
  a3:a = oscili:a(1, i1 + k4 + k10, p7)
  a1 = (a1 + a2 + a3) * (k1 * p5)
  ga1 = a1 * p6
  ga2 = a1 * (1 - p6)
  outch 1, ga1, 2, ga2
endin

instr 6                                                   // shimmering
  // variable #partials, power to partials, starting partial, etc
  // p4=PCH p5=amp p6=power p7=CHNL1AMP
  i1:i = cpspch(p4 - 2)
  k1:k = linseg:k(0, p3 / 2, p5, p3 / 2, 0)               // env
  k2:k = randi:k(2, 25)
  k3:k = oscil:k(0.03, 4 + k2, 1)                         // rand trem
  a1:a = gbuzz(0.33 + k3, i1, p6, 1, 50, 4)
  k4:k = randi:k(1.2, 15)
  k5:k = oscil:k(0.03, 4 + k2, 1)                         // rand trem
  a2:a = gbuzz(0.33 + k5, i1 + (i1 * 0.02), p6, 1, 50, 4)
  k6:k = randi:k(1.5, 20)
  k7:k = oscil:k(0.03, 4 + k2, 1)                         // rand trem
  a3:a = gbuzz(0.33 + k7, i1 - (i1 * 0.021), p6, 1, 50, 4)
  a4:a = (a1 + a2 + a3) * k1
  ga1 = a4 * p7
  ga2 = a4 * (1 - p7)
  outch 1, ga1, 2, ga2
endin

instr 7                                                   // finger cymbals
  // p4=PCH p5=amp p6=CHNL1AMP
  i1:i = cpspch(p4)
  k1:k = expseg:k(3e-9, 0.05, p5, p3 - 0.05, 3e-9)        // env
  k2:k = linseg:k(1.69, 0.1, 1.75, p3 - 0.1, 1.69)        // power to partials
  a1:a = foscil(k1, i1, 1, 2.01, k2, 1)
  ga1 = a1 * p6
  ga2 = a1 * (1 - p6)
  outch 1, ga1, 2, ga2
endin

instr 8                                                   // melody
  // cheby/fm additive synthesis
  i1:i = cpspch(p4)
  k100:k = randi:k(1, 10)
  k101:k = oscili:k(i1 / 65, 5 + k100, 1)
  k102:k = linseg:k(0, 0.5, 1, p3 - 0.5, 1)
  k100 = i1 + (k101 * k102)
  k1:k = linen:k(0.5, p3 * 0.4, p3, p3 * 0.2)             // driving oscil env
  k2:k = line:k(1, p3, 0.5)
  k1 = k2 * k1
  if p7 == 2 goto cresc
  if p7 == 3 goto dim
  if p7 == 4 goto sfz
  if p7 == 5 goto slow
  k10:k = expseg:k(3e-9, 0.05, p5, p3 - 0.15, p5 * 0.8, 0.1, 3e-9) // amp env
  k20:k = linseg:k(1.485, 0.05, 1.5, p3 - 0.05, 1.485)    // power to partials
  goto next
cresc:
  k8:k = expseg:k(3e-9, 0.05, p5 * 0.25, p3 - 0.15, p5, 0.1, 3e-9) // amp env
  k9:k = linseg:k(1, p3 - 0.15, 1.5, 0.1, 0)
  k10 = (k8 * k9) / 2
  k20 = line:k(1.475, p3, 1.5)                            // power to partials
  goto next
dim:
  k10 = linseg:k(0, 0.05, p5, 0.05, p5 * 0.8, p3 * 0.33, p5 * 0.7, (p3 * 0.66) - 0.1, 0) // amp env
  k20 = line:k(1.5, p3, 1.475)                            // power to partials
  goto next
sfz:
  k10 = linseg:k(0, 0.03, p5, 0.04, p5, 0.03, p5 * 0.3, p3 - 0.15, p5 * 0.3, 0.05, 0) // amp env
  k20 = linseg:k(1.4, 0.03, 1.7, 0.04, 1.7, 0.03, 1.4, p3 - 0.1, 1.385) // power to partials
  goto next
slow:
  k10 = linseg:k(0, 0.06, p5 * 0.45, 0.04, p5 * 0.2, (p3 / 3) - 0.1, p5, p3 / 3, p5 * 0.9, p3 / 3, 0) // amp env
  k20 = linseg:k(1.475, p3 / 3, 1.5, p3 / 3, 1.499, p3 / 3, 1.475) // power to partials
next:                                                     // A1-3 are for cheby with p6=1-4
  a1:a = oscili:a(k1, k100 - 0.025, 3)
  a2:a = tablei:a(a1, p6, 1, 0.5)                         // tables A1 to FN13, others normalize
  a3:a = balance(a2, a1)
  a4:a = foscil(1, k100 + 0.04, 1, 2.005, k20, 1)         // try other fn as well
  a5:a = oscili:a(1, k100, 1)
  a6:a = ((a3 * 0.1) + (a4 * 0.1) + (a5 * 0.8)) * k10
  a7:a = comb(a6, 0.5, 1 / i1)
  a6 = (a6 * 0.9) + (a7 * 0.1)
  outch 1, a6 * p8, 2, a6 * (1 - p8)
endin

instr 11                                                  // simple marimba
  // p4=PCH p5=amp p6=CHNL1AMP
  i1:i = cpspch(p4)
  k1:k = expseg:k(3e-9, 0.03, p5, p3 - 0.03, 3e-8)        // env
  k25:k = linseg:k(1, 0.03, 1, p3 - 0.03, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, p3 - 0.03, 2)           // power to partials
  a1:a = gbuzz(k1, i1, k10, 0, 35, 4)
  a2:a = reson(a1, 500, 50, 1)                            // filt
  a3:a = reson(a2, 1500, 100, 1)                          // filt
  a4:a = reson(a3, 2500, 150, 1)                          // filt
  a5:a = reson(a4, 3500, 150, 1)                          // filt
  a6:a = balance(a5, a1)
  ga1 = a6 * p6
  ga2 = a6 * (1 - p6)
  outch 1, ga1, 2, ga2
endin

instr 12                                                  // octave harmonics
  i1:i = cpspch(p4 - 1)
  k1:k = linseg:k(0, p3 / 2, p5, p3 / 2, 0)
  k9:k = rand:k(0.75, 0.5)
  k10:k = oscil:k(p5 / 10, 1.5 + k9, 1)                   // tremelo
  a1:a = gbuzz(k1 + k10, i1, 2, 2, 0, 4)
  ga1 = a1 * p6
  ga2 = a1 * (1 - p6)
  outch 1, ga1, 2, ga2
endin

instr 15                                                  // ring modulation
  i1:i = cpspch(p4)
  k1:k = linseg:k(0, p3 / 4, p5, p3 / 2, p5 * 0.9, p3 / 4, 0) // env
  a1:a = oscili:a(1, i1 * 0.9983, 3)
  a2:a = oscili:a(1, i1, 3)
  a3:a = a1 * a2
  a1 = a3 * k1
  ga1 = a1 * p6
  ga2 = a1 * (1 - p6)
  outch 1, ga1, 2, ga2
endin

instr 16                                                  // sharp attack with gliss
  // quick gliss
  i1:i = cpspch(p4)
  k1:k = expseg:k(1, 0.05, 1, p3 - 0.05, 1.35)            // gliss up
  if p7 == 0 goto next
  k1 = 2 - k1
next:
  a1:a = oscili:a(1, i1 * k1, 8)
  k5:k = expseg:k(3e-10, 0.03, p5, 0.02, p5, p3 - 0.05, 3e-10) // env amp
  k6:k = linseg:k(1, 0.05, 1, p3 - 0.05, 2.5)
  k5 = k5 * k6
  a1 = a1 * k5
  ga1 = a1 * p6
  ga2 = a1 * (1 - p6)
  outch 1, ga1, 2, ga2
endin

instr 18                                                  // noise
  i1:i = cpspch(p4)
  k1:k = randi:k(i1 / 3.5, 500)
  k2:k = linseg:k(0, p3 / 3, p5, p3 / 3, p5, p3 / 3, 0)
  a1:a = oscili:a(k2, i1 + k1, 1)
  outch 1, a1 * p6, 2, a1 * (1 - p6)
endin

instr 20                                                  // reverb
  a1:a = reverb(ga1, p4)
  a2:a = reverb(ga2, p4)
  outch 1, (a1 * 0.1), 2, (a2 * 0.1)
endin
</CsInstruments>
<CsScore>
//ins  strt   dur  pch    amp       p6    p7  p8
i 6    0      15   11.03  0.087193  2.5   .5
i 6    1      15   11.04  0.087193  2.4   .5
//ins  strt  dur  pch   amp       p6   p7  p8
i 18   3.9   9.1  5.08  0.061035  .25
i 18   8.65  2.1  5.08  0.061035  .25
//ins  strt  dur  pch   amp      func  pan
i 1    10    8.3  5.08  0.13079  32    .25
i 1    10    8.3  5.08  0.13079  31    .25
//ins  strt   dur  pch   amp      p6  p7  p8
i 7    11.25  .75  8.07  0.17439  1
i 7    11.98  .5   8.07  0.21798  .9
i 7    12.35  2.5  8.07  0.26158  .8
//ins  strt   dur   time
i 20   12.35  5.95  1
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   12.35  5    8.07   0.043597  .8
//ins  strt   dur  pch    amp      p6  p7  p8
i 3    13     .2   8.10   0.12207  0   3
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   13     6.3  8.10   0.043597  0
//ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.11  .2   9.06   0.13951  .2  3
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.11  6.3  9.06   0.043597  .2
//ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.22  .2   9.11   0.15695  .4  5
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.22  6.3  9.11   0.043597  .4
//ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.33  .2   9.03   0.17439  .6  1
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.33  6.3  9.03   0.043597  .6
//ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.44  .2   10.04  0.19182  .8  3
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.44  6.3  10.04  0.043597  .8
//ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.55  .2   11.02  0.23542  1   5
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.55  6.3  11.02  0.040109  1
//ins  strt  dur  pch   amp      p6   p7  p8
i 16   18.3  .75  5.08  0.24414  .25  0
//ins  strt   dur  pch    amp       p6   p7  p8
i 12   18.3   6    5.08   0.052316  .25
//ins  strt   dur   pch    amp       p6  p7  p8
i 8    18.8   .18   8.01   0.10986   31  1   .75
//ins  strt   dur  pch   amp       p6   p7  p8
i 15   18.8   4    8.01  0.026158  .75
//ins  strt   dur  pch   amp       p6   p7  p8
i 11   18.8   .1   8.01  0.069754  .75
//ins  strt   dur   pch    amp       p6  p7  p8
i 8    18.95  .18   8.09   0.092425  31  1   .85
//ins  strt   dur  pch   amp       p6   p7  p8
i 15   18.95  4    8.09  0.02267   .85
//ins  strt   dur  pch   amp       p6   p7  p8
i 11   18.95  .1   8.09  0.057547  .85
//ins  strt   dur   pch    amp       p6  p7  p8
i 8    19.15  6.33  9.05   0.12207   31  3   .9
i 8    19.15  6.2   10.00  0.12207   32  3   1
//ins  strt   dur  pch    amp       p6    p7  p8
i 6    19.15  9    12.04  0.017439  1.76  1
</CsScore>
</CsoundSynthesizer>
