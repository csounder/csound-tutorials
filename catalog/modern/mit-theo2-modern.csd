<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-theo2-modern.csd: Left Ear, Right Ear
// Theodoso. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 13, 1, 1, .6, .3, .1)
Tab2@global:i = ftgen(2, 0, 256, 10, 4, 3, 8)
Tab3@global:i = ftgen(3, 0, 1024, 9, 2, 5, 0, 3, 10, 0)

instr 1
  k1:k = linen:k(1.22, 0.3, p3, 1)
  k2:k = oscil:k(10000, 3, 2)
  a1:a = oscil:a(k1, cpspch(p5) + k2, 3)
  k3:k = linen:k(10000, 0.1, p3, 0.2)
  a2:a = oscil:a(k1, cpspch(p5) + k3, 1)
  a3:a = pluck(0.854, 3, cpspch(p5), 0, 3)
  outs1 (p6 > 1 ? a1 : a3)
  outs2 a2
endin
</CsInstruments>
<CsScore>
i 1 0    1  0 8.07 1.1
i 1 1    .  . 9.02 1.1
i 1 2    .  . 9.02 .9
i 1 3    .5 . 9.02 1.1
i 1 3.5  .  . 9.04 1.1
i 1 4    .  . 9.05 .9
i 1 4.5  .  . 9.02 .9
i 1 5    .  . 9.04 1.1
i 1 5.5  .  . 9.05 1.1
i 1 6    .  . 9.07 1.1
i 1 6.5  1  . 8.07 .9
i 1 7.5  .  . 9.02 .9
i 1 8.5  .  . 8.07 .9
i 1 9.5  .5 . 9.02 1.1
i 1 10   .  . 9.04 1.1
i 1 10.5 .  . 9.00 1.1
i 1 11   .  . 9.02 .9
i 1 11.5 .  . 9.04 .9
i 1 12   1  . 9.05 1.1
i 1 13   .  . 9.02 1.1
i 1 14   .  . 9.02 .9
</CsScore>
</CsoundSynthesizer>
