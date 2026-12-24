<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// glasgow-bwoar-modern.csd: Bwoar
// Susanne Hein. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, 0, .1, .3, .05, .1, .3, .4, .05)

// centre for music technology - glasgow university
// software synthesis and composition systems
// tutor: dr miranda
// student name: susanne hein
// instrument: bwoar.orc

instr 1
  a1:a = linseg:a(1, p3 - 0.01, 1, 0.01, 0)
  env:a = linseg:a(0, p8, p5, p3 - (p8 + p9), cpspch(p5), p9, 0)
  raw:a = oscili:a(env, p4, 1)
  krnd:k = linseg:k(1, 0.4, 0.3, p3 - 0.4, 0.02)
  del1:k = randi:k(0.01, 1, p6)
  del1 = (del1 * krnd) + 0.02
  del2:k = randi:k(0.01, 3, p7)
  del2 = (del2 * krnd) + 0.02
  del:a delayr 1
  tap1:a = deltapi(del1)
  tap2:a = deltapi(del2)
  raw = raw + 0.25 * (tap1 + tap2)
  delayw raw
  asum:a = (tap1 + tap2 + raw)
  outall (asum * a1) / 13653
endin
</CsInstruments>
<CsScore>
// Centre for music technology - glasgow university
// Software synthesis and composition systems
// TUTOR: DR MIRANDA
// STUDENT NAME: SUSANNE HEIN
// SCORE FOR: BWOAR.ORC
i 1 2  19  41.203400   1000 0.807441 0.877656 0.036934 0.055588
i 1 2  19  41.203400   1000 0.670770 0.634890 0.039069 0.050828
i 1 21 9   41.203400   1000 0.807441 0.877656 0.036934 0.055588
i 1 21 9   41.203400   1000 0.670770 0.634890 0.039069 0.050828
i 1 4  10  58.270500   1000 0.747450 0.627392 0.032818 0.074625
i 1 4  10  103.826202  1000 0.418691 0.544781 0.046627 0.056784
i 1 4  10  123.470802  1000 0.422436 0.178051 0.038248 0.052796
i 1 6  10  58.270500   1000 0.022554 0.885804 0.032840 0.052835
i 1 8  1.2 123.470802  1000 0.812941 0.865829 0.032416 0.067286
i 1 8  1.2 58.270500   1000 0.097224 0.763742 0.044609 0.056684
i 1 10 1.2 103.826202  1000 0.162192 0.469832 0.042457 0.077289
i 1 23 8   3322.438232 1000 0.065179 0.702694 0.031017 0.064628
i 1 33 11  3322.438232 1000 0.406023 0.520398 0.047427 0.074741
e
</CsScore>
</CsoundSynthesizer>
