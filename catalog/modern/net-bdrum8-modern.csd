<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-bdrum8-modern.csd: Techno Bass and Bass Drum
// Radu Grigorovici. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 8, 1, 256, .2, 128, 0, 256, -.2, 256, -1)

gsig@global:a init 0

instr 1  // tekno bass coded by radu grigorovici
  dur:i = p3
  iamp:i = p4
  fre:i = cpspch(p5)
  kamp:k = linseg:k(0, 0.01, p4, p3 / 3, p4, p3 / 3, p4 / 4, p3 / 3 - 0.1, 0)
  cut:k = linseg:k(10000, p3, 1000)
  res:k = linseg:k(880, p3, 440)
  res2:k = linseg:k(220, p3, 110)
  sig1:a = oscili:a(kamp, fre, 1)
  sig2:a = butterlp(sig1, cut)
  sig3:a = reson(sig2, res, 110)
  sig4:a = balance(sig3, sig2)
  sig5:a = sig4 / 2
  outs sig5, sig5
endin

instr 2  // tekno bass drum coded by radu grigorovici
  dur:i = p3
  iamp:i = p4
  kamp:k = linseg:k(0, 0.001, p4, 2 * p3 / 3, p4, p3 / 3 - 0.01, 0)
  pch:k = expseg:k(330, p3, 0.001)
  cut:k = expseg:k(440, p3, 0.001)
  res:k = expseg:k(440, p3, 0.001)
  sig0:a = oscili:a(kamp, pch + 110, 1)
  sig1:a = rand:a(kamp)
  sig2:a = sig1 + sig0
  sig3:a = butterlp(sig2, cut * 10)
  sig4:a = reson(sig3, res + 440, 220)
  sig5:a = balance(sig4, sig0)
  sig6:a = sig5 / 2
  outs sig6, sig6
endin

instr 3  // tekno highs coded by radu grigorovici
  dur:i = p3
  iamp:i = p4
  kamp:k = linseg:k(0, 0.001, p4, p3 - 0.01, 0)
  pch:k = expseg:k(12000, p3, 8000)
  cut:k = expseg:k(12000, p3, 8000)
  res:k = expseg:k(12000, p3, 8000)
  sig1:a = rand:a(kamp)
  sig2:a = sig1
  sig3:a = butterbp(sig2, cut, 880)
  sig4:a = reson(sig3, res, 880)
  sig5:a = balance(sig4, sig1)
  sig6:a = sig5 / 2
  outs sig6, sig6
endin
</CsInstruments>
<CsScore>
t 0 144

//inst start dur  amp  frec
i 1    0.00  0.25 .427 6.0
i 1    0.50  0.25 .    7.0
i 1    0.75  0.25 .    6.0
i 1    1.25  0.25 .    7.0
i 1    1.50  0.25 .    6.0
i 1    2.00  0.25 .    7.0
i 1    2.50  0.25 .    6.0
i 1    3.00  0.25 .    6.10
i 1    3.50  0.25 .    7.0

//inst start dur amp
i 2    0.00  0.5 .488
i 2    1.00  .   .
i 2    2.00  .   .
i 2    3.00  .   .

//inst start dur  amp
i 3    0.00  0.25 .488
i 3    0.50  0.5  .488
i 3    1.00  0.25 .488
i 3    1.50  0.5  .488
i 3    2.00  0.25 .488
i 3    2.25  0.25 .488
i 3    2.50  0.5  .488
i 3    3.00  0.25 .488
i 3    3.50  0.5  .488
</CsScore>
</CsoundSynthesizer>
