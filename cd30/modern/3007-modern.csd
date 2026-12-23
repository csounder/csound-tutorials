<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3007-modern.csd: Noise-Band Glissando
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(11, 0, 2048, 10, 1)  // SINE

grvbsig@global:a init 0             // to the reverb

instr 7                             // noise-band glissando
  amp:k = linen:k(10000 / 2731, p3 * 0.08, p3, p3 * 0.02) // envelope of the noise
  arnd:a = randi:a(amp, 15)         // the noise band, 30 HZ wide
  kfr:k = linseg:k(p4, p3, p5)      // this controls the sweep of the oscil
  kpan:k = oscil:k(0.5, 0.33, 11)   // a slow pan
  kpan = kpan + 0.5
  gliss:a = oscil:a(arnd, kfr, 11)  // this is the ring modulation
  gliss = gliss * p6
  outch 1, gliss * kpan, 2, gliss * (1 - kpan)
  grvbsig = grvbsig + (gliss * 0.099)
endin

instr 99                            // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt   dur   freq1  freq2  gain
i 7    0      3     500    100    0.05
i 7    1      5.5   25     175    0.05
i 7    1.33   2     200    135    0.01
i 7    1.84   1.75  100    700    0.01
i 7    2      2.55  1000   500    0.01
i 7    2.56   3     100    200    0.05
i 7    3      0.35  2000   100    0.01
i 7    3.98   0.55  200    1500   0.01
i 7    4.25   0.85  2000   100    0.01
i 7    4.55   2     100    1600   0.06
i 7    4.6    1     550    20     0.05
i 7    5.5    0.55  50     1300   0.01
i 7    5.9    0.75  1350   100    0.01
i 7    6.33   3     300    100    0.05
i 7    6.64   0.75  75     300    0.01
i 7    7      5     350    1000   0.05
i 7    7.66   2     125    1350   0.05
i 7    7.77   0.75  200    350    0.02
i 7    7.88   0.35  125    1350   0.02
i 7    7.99   3     785    75     0.03
i 7    8.11   5     1350   125    0.05
i 7    8.33   2     850    1250   0.03
i 7    8.44   0.5   1250   600    0.02
i 7    8.55   0.5   2350   800    0.01
i 7    8.66   0.75  1350   100    0.01
i 7    8.77   0.5   1350   450    0.01
i 7    8.88   0.5   450    1250   0.01
i 7    8.99   3     1350   185    0.05
i 7    9.11   1.5   550    135    0.03
i 7    9.52   0.75  585    75     0.01
i 7    9.83   1.5   2000   100    0.03
i 7    10.24  0.5   235    3500   0.006
i 7    10.55  0.5   1200   135    0.004
i 7    10.66  0.75  330    1435   0.003
i 7    10.77  0.5   155    1250   0.002
i 7    10.88  5     1250   120    0.001
//ins  strt  dur    time  hfdiff
i 99   0     19.88  6     .2
</CsScore>
</CsoundSynthesizer>
