<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-cpsfifths.csd: Pure Fifths
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .443, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1 0  16 0 64
i 1 1  1  0 96
i 1 2  1  0 144
i 1 3  1  0 216
i 1 4  1  0 324
i 1 5  1  0 486
i 1 6  1  0 729
i 1 7  1  0 1093.5
i 1 8  1  0 1640.75
i 1 9  1  0 2460.375
i 1 10 1  0 3690.5625
i 1 11 1  0 5535.84375
i 1 12 4  0 8303.765625
e
</CsScore>
</CsoundSynthesizer>
