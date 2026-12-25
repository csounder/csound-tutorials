<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-hunkins-et-vitam-modern.csd: Et Vitam Venturi III
// Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 8, 0, 256, .3, 256, 1, 256, 2)
Tab3@global:i = ftgen(3, 0, 8, -2, .44, .42, .39, .37, .31, .29, .24, .22)
Tab4@global:i = ftgen(4, 0, 8193, -9, .25, 1, 0)

// et vitam venturi III arthur b. hunkins 1995
// programmed in csound, with SCORE11 preprocessing of scorefile

// And I look for the resurrection of the dead.
// And the life of the world to come.
// Apostles' Creed

// And Jesus said to him, "Verily I say to you,
// today you will be with me in paradise."
// Luke 23:43

gfreq@global:i = 400  // select between 350-500

// if      0, random selection

gcar@global:i = 1

// 1       =         little mod
// 2       =         var, little
// 3       =         a lot
// 4       =         var, a lot

gcar1@global:i = (gcar == 1 ? 0.38 : 1.1)
gfreq1@global:i = (gfreq > 0 ? gfreq : p4)

instr 1

  tigoto skip
  freq:i = gfreq1
  if p4 == 2 igoto over
  iamp:i = 8500
  ipan:i = 1
  camp:i = (gcar > 2 ? 0.3 : 0)
  igoto skip
over:
  iamp = 13500
  ipan = 2
  camp = (gcar > 2 ? 0.7 : 0.2)
skip:
  kamp:k = linen:k(1, p6, p3, p7)
  kamp = table:k(kamp * 511, 2)
  amp2:k = linseg:k(0, p6, 1, p3 - p6 - p7, 1, p7, camp * 0.5)
  amp2 = table:k(amp2 * 511, 2)
  krand:k = randi:k(kamp * freq * 0.0086, 500, -0.5)
  a1:a = foscil(iamp * kamp, freq + krand, 1, 1, amp2 * camp, 1, -1)
  kpan:k = (ipan=1 ? amp2 * 0.5 : 1 - (amp2 * 0.5))
  a2:a, a3:a, a4:a, a5:a pan a1, kpan, 1, 4, 1
  outs a2 / 32768, a3 / 32768
  if p3 < 99 goto fin
  ihold
fin:
endin

instr 2, 3

  tigoto skip
  freq:i = gfreq1
  ipan:i = (p4 < 20 ? 1 : 2)
  camp:i = (int(gcar * 0.5) == (gcar * 0.5) ? p8 : gcar1)
  camp = (gcar == 2 ? camp * 0.4 : camp)
  div:i = int(p4 / 8)
  fac:i = p4 - (div * 8)
  cfreq:i = table:i(fac, 3)
  cfreq2:i = (p4 > 23 ? -cfreq : cfreq)
  freq2:i = gfreq1 * cfreq2
  freq3:i = gfreq1 + freq2
  freq3 = (freq3 > 1050 ? gfreq1 - freq2 : freq3)
  gfreq1 = (freq3 < 260 ? gfreq1 - freq2 : freq3)
skip:
  amp:k = linen:k(1, p6, p3, p7)
  amp = table:k(amp * 511, 2)
  amp2:k = linseg:k(0, p6, 1, p3 - p6 - p7, 1, p7, 0.5)
  amp2 = table:k(amp2 * 511, 2)
  krand:k = randi:k(amp * freq * 0.0028, 500, -0.5)
  a1:a = foscil(15000 * amp, freq + krand, 1, cfreq, amp2 * camp, 1, -1)
  kpan:k = (ipan=1 ? 0.5 - (amp2 * 0.5) : (amp2 * 0.5) + 0.5)
  a2:a, a3:a, a4:a, a5:a pan a1, kpan, 1, 4, 1
  outs a2 / 32768, a3 / 32768
  if p3 < 99 goto fin
  ihold
fin:
endin
</CsInstruments>
<CsScore>
// Et vitam venturi iii arthur b. hunkins 1995
// PROGRAMMED IN CSOUND
// Representative score preprocessed with score11
// (OUTPUT OF vitam.s11)

// F3 0 8 -2 .435 .39 .355 .348 .312 .284 .26 .2367
i 0 0.000   1.000  381
i 1 0.000   14.573 1   0 5 3
i 1 14.573  99.000 2   0 6 0
i 1 33      3      0   0 0 3
i 2 36.000  99.000 0   0 7 0   0.845
i 3 57.365  99.000 6   0 7 0   0.832
i 2 70.000  6.000  0   0 0 6   0
i 2 85.190  99.000 23  0 7 6   0.948
i 3 103.000 6.000  0   0 0 6   0
i 3 114.525 99.000 18  0 7 6   0.903
i 2 136.000 6.000  0   0 0 6   0
i 2 152.736 99.000 22  0 7 6   1.165
i 3 169.000 6.000  0   0 0 6   0
i 3 181.962 99.000 39  0 7 6   1.022
i 2 202.000 6.000  0   0 0 6   0
i 2 219.473 99.000 0   0 7 6   1.191
i 3 235.000 6.000  0   0 0 6   0
i 3 254.420 99.000 34  0 7 6   1.084
i 2 268.000 6.000  0   0 0 6   0
i 2 286.632 99.000 17  0 7 6   0.891
i 3 301.000 6.000  0   0 0 6   0
i 3 315.553 99.000 19  0 7 6   0.777
i 2 334.000 6.000  0   0 0 6   0
i 2 349.975 99.000 15  0 7 6   1.072
i 3 367.000 6.000  0   0 0 6   0
i 3 381.669 99.000 10  0 7 6   1.013
i 2 400     6      0   0 0 6   0
i 1 412.694 99.000 2   0 6 0
i 3 432     6      0   0 0 6   0
i 1 432.000 18.120 0   0 0 3
i 1 450.120 99.000 1   0 5 0
i 1 461     4.5    0   0 0 4.5
</CsScore>
</CsoundSynthesizer>
