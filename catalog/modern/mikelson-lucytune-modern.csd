<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-lucytune-modern.csd: Lucy Tuning
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 1, 1.040360358, 1.116641954, 1.19851669, 1.246889254, 1.338314019, 1.392328853, 1.494417582, 1.603991689, 1.668729368, 1.791084414, 1.863373223, 2)

// example of lucy tuning
instr 1

  p3 = p3 + p6
  dur:i = p3
  iamp:i = p4
  fqc:i = cps2pch(p5, -2)

  kamp:k = linseg:k(0, 0.02, 1, 0.05, 0.8, 0.1, 0.7, dur - 0.27, 0.5, 0.1, 0)

  out1:a = foscil(kamp * iamp, fqc, 1, 2, kamp * 2, 1)
  out2:a = foscil(kamp * iamp, fqc * 2, 1, 1, kamp * 2, 1)

  // aout     pluck     kamp*iamp, ifqc, ifqc, 0, 1

  outs out1 + out2 * 0.5, out1 + out2 * 0.5

endin
</CsInstruments>
<CsScore>
// LUCY TUNING EXAMPLE

// LUCY TUNING A=440
// F2 0 16 -2 1.007841 1.048488 1.125388 1.170776? 1.256645 1.348813 1.403211 1.506129 1.566872? 1.749621? 1.877945

//  Sta Dur Amp  Pitch Hold
i 1 0   .5  .153 6.00  1.5
i 1 0   .5  .153 7.00  1.5
i 1 +   .   .    7.07  1.0
i 1 .   .   .    8.00  0.5
i 1 .   .   .    8.04  0.0
//  Sta Dur Amp  Pitch Hold
i 1 2   .5  .153 6.00  1.5
i 1 2   .5  .153 7.00  1.5
i 1 +   .   .    7.05  1.0
i 1 .   .   .    7.09  0.5
i 1 .   .   .    8.00  0.0
//  Sta Dur Amp  Pitch Hold
i 1 4   .5  .153 6.00  1.5
i 1 4   .5  .153 7.00  1.5
i 1 +   .   .    7.07  1.0
i 1 .   .   .    8.00  0.5
i 1 .   .   .    8.03  0.0
//  Sta Dur Amp  Pitch Hold
i 1 6   .5  .153 6.00  1.5
i 1 6   .5  .153 7.00  1.5
i 1 +   .   .    7.05  1.0
i 1 .   .   .    7.10  0.0
i 1 .   .   .    7.09  0.0
</CsScore>
</CsoundSynthesizer>
