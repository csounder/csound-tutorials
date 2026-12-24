<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-testa1-modern.csd: Composite Orchestra, Second Test
// White. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 7, 0, 1025, 1)
Tab2@global:i = ftgen(2, 0, 2049, 9, 1, 1, 90)
Tab3@global:i = ftgen(3, 0, 1025, 09, 1, 1, 1, 1, -2, 1)
Tab6@global:i = ftgen(6, 0, 1025, 7, 0, 250, .4, 100, .3, 875, 1)
Tab7@global:i = ftgen(7, 0, 1025, 10, 1)

instr 1                                                   // buzzo orig. generic
  k1:k = envlpx:k(p5, p6, p3, p7, 1, p8, p9)              // amp envlp
  k2:k = linseg:k(0, p3 / 3, 0.11, p3 / 3, 0.22, p3 / 3, 0.33) // srength to partials
  k3:k = linseg:k(4, p3 / 4, 5, p3 / 4, 6, p3 / 4, 7, p3 / 4, 8) // knh
  a1:a = gbuzz(k1, cpspch(p4), k2, 1, k3, 2)              // F2 0 2049 9 1 1 90
  a2:a = reson(a1, 440, 600, 1)
  outs a2, a2
endin

instr 2                                                   // bass
  k1:k = linen:k(p5, p3 / 10, p3, p3 / 2)
  k2:k = linseg:k(0, p3 * 0.2, 4, p3 * 0.8, 2)
  a1:a = foscili(k1, cpspch(p4), 0.5, 1, k2, 3)           // fn 3 0 1025 09 1 1 1 1 -2 1
  outs a1, a1
endin

instr 3                                                   // earlier perc instr
  k1:k = envlpx:k(0.0305, 0.05, p3, 0.15, 4, 0.5, 0.01)   // FN 4
  k2:k = linen:k(25, 0.001, p3, 0.025)
  a1:a = foscili(k1, cpspch(p4), 1.456, 8, k2, 3)
  outs a1, a1
endin

instr 5                                                   // filter for perc
  ga1@global:a init 0
  a2:a = comb(ga1, 5, p4)
  a3:a = reson(a2, 25000, 5000, 1)
  outs a3, a3
  ga1 = 0
endin

instr 4                                                   // newer perc

  k1:k = envlpx:k(p6, 0.05, p3, 0.15, 6, 0.5, 0.01)
  k2:k = envlpx:k(2, 0.05, p3, 0.15, 6, 0.5, 0.01)
  k3:k = line:k(p4, p3, p5)
  a1:a = foscili(k1, cpspch(k3), 1, 1.4, k2, 7)
  ga1 = ga1 + a1
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// TESTING COMPOSITE ORCH

t 0 380
// i2 0 2 7.01 12000
// i2 3 2 8.00 .
// i2 3 2 7.10 .
// i2 5 1 6.05 .
// i2 5 1 7.05 .
// i2 6 2 6.08 .
// i2 9 1 7.02 .
// i2 9 1 7.03 .
// i2 10 1 6.04 .
// i2 11 1 7.02 .
// i2 11 1 8.03 .
// i2 12 .8 7.07 .
// i2 13 .8 6.07 .
// i2 13 .8 6.09 .
// i2 14 .8 7.05 .
// i2 15 .8 7.10 .
// i2 15 .8 7.11 .
// i2 16 .8 7.06 .
s
t 0 380
i 2 0 2  6.05 .366
i 2 2 1  7.03 .
i 2 6 .8 6.05 .
i 2 7 .  7.03 .
i 2 8 .  6.08 .
s
t 0 60
i 2 16    .3  7.05 .366
i 2 16.3  .3  6.04 .
i 2 16.6  .4  7.05 .
i 2 17    .16 6.04 .
i 2 17.16 .16 7.05 .
i 2 17.32 .16 6.04 .
i 2 17.48 .16 7.05 .
i 2 17.64 .16 6.04 .
i 2 17.80 .16 7.05 .
i 2 17.80 .15 6.04 .
i 2 17.95 .1  7.05 .
i 2 18.1  .1  6.04 .
i 2 18.2  .1  7.05 .
i 2 18.3  .1  6.04 .
i 2 18.4  .1  7.05 .
e
</CsScore>
</CsoundSynthesizer>
