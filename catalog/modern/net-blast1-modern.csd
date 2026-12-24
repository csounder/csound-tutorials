<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-blast1-modern.csd: Blast
// Dennis Miller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 9, 1, 1, 0)  // 3 1.3603 0 5 1.6176 0 7 1.1176 0 9 1.2058 0 11 1.0735 0 13 1.1103 0 15 1.0235 0 ; 17 .0367 0 18 .0073 0 19 .0029 0 20 .0058 0 21 .0044 0
Tab2@global:i = ftgen(2, 0, 4097, 9, 1, 1, 0)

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
i 2 0 22 .122 3.060
i 2 . .  .    3.061
i 2 . .  .    3.062
i 2 . .  .    3.063
i 2 . .  .    3.064
i 2 . .  .    3.065
i 2 . .  .    3.066
i 2 . .  .    3.067
i 2 . .  .    3.068
i 2 . 22 .    3.069
e
</CsScore>
</CsoundSynthesizer>
