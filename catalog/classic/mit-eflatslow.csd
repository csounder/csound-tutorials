<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-eflatslow.csd: Harmonics That Travel
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .272, 0, p3, p3
a1        oscil     k1, p5, 1
          outs1     a1
          endin

          instr     2
k1        linen     .244, p3/10, p3, (9*p3)/10
k2        linen     .0272, p3/10, p3, (9*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     3
k1        linen     .217, (2*p3)/10, p3, (8*p3)/10
k2        linen     .0543, (2*p3)/10, p3, (8*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     4
k1        linen     .19, (3*p3)/10, p3, (7*p3)/10
k2        linen     .0815, (3*p3)/10, p3, (7*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     5
k1        linen     .163, (4*p3)/10, p3, (6*p3)/10
k2        linen     .109, (4*p3)/10, p3, (6*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     6
k1        linen     .136, (5*p3)/10, p3, (5*p3)/10
k2        linen     .136, (5*p3)/10, p3, (5*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     7
k1        linen     .109, (6*p3)/10, p3, (4*p3)/10
k2        linen     .163, (6*p3)/10, p3, (4*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     8
k1        linen     .0815, (7*p3)/10, p3, (3*p3)/10
k2        linen     .19, (7*p3)/10, p3, (3*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     9
k1        linen     .0543, (8*p3)/10, p3, (2*p3)/10
k2        linen     .217, (8*p3)/10, p3, (2*p3)/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     10
k1        linen     .0272, (9*p3)/10, p3, p3/10
k2        linen     .244, (9*p3)/10, p3, p3/10
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     11
k2        linen     .272, p3, p3, 0
a2        oscil     k2, p5, 1
          outs2     a2
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1  0  6 0 40
i 2  1  6 0 80
i 3  2  6 0 120
i 4  3  6 0 160
i 5  4  6 0 200
i 6  5  6 0 240
i 7  6  6 0 280
i 8  7  6 0 320
i 9  8  6 0 360
i 10 9  6 0 400
i 11 10 6 0 440
i 10 11 6 0 400
i 9  12 6 0 360
i 8  13 6 0 320
i 7  14 6 0 280
i 6  15 6 0 240
i 5  16 6 0 200
i 4  17 6 0 160
i 3  18 6 0 120
i 2  19 6 0 80
i 1  20 6 0 40
e
</CsScore>
</CsoundSynthesizer>
