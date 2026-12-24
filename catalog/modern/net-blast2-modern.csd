<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-blast2-modern.csd: Blast in Cycles per Second
// Dennis Miller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 9, 1, 1, 0)  // 3 1.3603 0 5 1.6176 0 7 1.1176 0 9 1.2058 0 11 1.0735 0 13 1.1103 0 15 1.0235 0 ; 17 .0367 0 18 .0073 0 19 .0029 0 20 .0058 0 21 .0044 0
Tab2@global:i = ftgen(2, 0, 4097, 9, 1, 1, 0)

// 4-13-89 test of CPS pitch conversion

instr 1
  a1:a = pluck(p4, cpspch(p5), cpspch(p5), 0, 1, 0, 0)    // p4=amp, p5=freq
  outall a1
endin

instr 2
  k1:k = linseg:k(p5, p3 * 0.4, p5, p3 * 0.6, p5 * 0.9)
  a1:a = pluck(p4, cpspch(p5), cpspch(p5), 0, 1, 0, 0)
  outall a1
endin

instr 3
  k1:k = randi:k(3, 5)                                    // trem freq from rand
  k2:k = oscili:k(20, k1, 2)                              // trem oscili w/rand freq - #2 f unit
  k3:k = linseg:k(p4 * 0.1, p3 * 0.7, p4, p3 * 0.3, p4 * 0.90) // amp seg
  k4:k = linseg:k(p5 * 1.02, p3 * 0.05, p5 * 0.96, p3 * 0.95, p5) // freq seg
  a1:a = oscili:a(k3, k4 + k2, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// blast2.sco

i 2 0 2 .122 2.90
i 2 . . .    2.91
i 2 . . .    2.92
i 2 . . .    2.93
i 2 0 2 .    2.94
i 2 0 2 .    2.95
i 2 0 2 .    2.96
i 2 0 2 .    2.97
i 2 . . .    2.98
i 2 0 2 .    2.99

i 2 1.9  .2 .122 2.905
i 2 .    .  .    2.915
i 2 .    .  .    2.925
i 2 .    .  .    2.935
i 2 1.90 .2 .    2.945
i 2 1.90 .2 .    2.955
i 2 1.90 .2 .    2.965
i 2 .    .  .    2.975
i 2 .    .  .    2.985
i 2 1.90 .2 .    2.995

i 2 2 2 .122 2.80
i 2 . . .    2.81
i 2 . . .    2.82
i 2 . . .    2.83
i 2 2 2 .    2.84
i 2 2 2 .    2.85
i 2 2 2 .    2.86
i 2 2 2 .    2.87
i 2 . . .    2.88
i 2 2 2 .    2.89

i 2 3.9  .2 .122 2.905
i 2 .    .  .    2.915
i 2 .    .  .    2.925
i 2 .    .  .    2.935
i 2 .    .2 .    2.945
i 2 .    .2 .    2.955
i 2 .    .2 .    2.965
i 2 .    .  .    2.975
i 2 .    .  .    2.985
i 2 1.90 .2 .    2.995

i 2 4 2 .122 3.70
i 2 . . .    3.71
i 2 . . .    3.72
i 2 . . .    3.73
i 2 . 2 .    3.74
i 2 . 2 .    3.75
i 2 . 2 .    3.76
i 2 . 2 .    3.77
i 2 . . .    3.78
i 2 4 2 .    3.79

i 2 5.9  .2 .122 2.905
i 2 .    .  .    2.915
i 2 .    .  .    2.925
i 2 .    .  .    2.935
i 2 .    .2 .    2.945
i 2 .    .2 .    2.955
i 2 .    .2 .    2.965
i 2 .    .  .    2.975
i 2 .    .  .    2.985
i 2 5.90 .2 .    2.995

i 2 6 2 .122 2.90
i 2 . . .    2.91
i 2 . . .    2.92
i 2 . . .    2.93
i 2 . 2 .    2.94
i 2 . 2 .    2.95
i 2 . 2 .    2.96
i 2 . 2 .    2.97
i 2 . . .    2.98
i 2 . 2 .    2.99

i 2 7.6  5 .122 1.90
i 2 .    . .    1.91
i 2 .    . .    1.92
i 2 .    . .    1.93
i 2 .    . .    1.94
i 2 .    . .    1.95
i 2 .    . .    1.96
i 2 .    . .    1.97
i 2 .    . .    1.98
i 2 7.60 5 .    1.99
e
</CsScore>
</CsoundSynthesizer>
