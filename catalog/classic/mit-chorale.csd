<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-chorale.csd: Chorale for Eighteen Instruments
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .0305, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
          outs1     a1
          endin

          instr     2
k1        linen     .0275, p3/2, p3, p3/2
k2        linen     .00305, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     3
k1        linen     .0244, p3/2, p3, p3/2
k2        linen     .0061, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     4
k1        linen     .0214, p3/2, p3, p3/2
k2        linen     .00916, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     5
k1        linen     .0183, p3/2, p3, p3/2
k2        linen     .0122, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     6
k1        linen     .0153, p3/2, p3, p3/2
k2        linen     .0153, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     7
k1        linen     .0122, p3/2, p3, p3/2
k2        linen     .0183, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     8
k1        linen     .00916, p3/2, p3, p3/2
k2        linen     .0214, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     9
k1        linen     .0061, p3/2, p3, p3/2
k2        linen     .0244, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     10
k1        linen     .00305, p3/2, p3, p3/2
k2        linen     .0275, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     11
k2        linen     .0305, p3/2, p3, p3/2
a2        oscil     k2, p5, 1
          outs2     a2
          endin

          instr     12
k1        linen     .0305, 0, p3, p3
a1        oscil     k1, p5, 1
          outs1     a1
          endin

          instr     13
k1        linen     .0153, 0, p3, p3
k2        linen     .0153, 0, p3, p3
a1        oscil     k1, p5, 1
a2        oscil     k2, p5, 1
          outs1     a1
          outs2     a2
          endin

          instr     14
k2        linen     .0305, 0, p3, p3
a2        oscil     k2, p5, 1
          outs2     a2
          endin

          instr     15
kamp      linen     .0305, p3/2, p3, p3/2
k1        linseg    .333, p3/2, 1, p3/2, 1
k2        linseg    .666, p3/2, 1, p3/2, 1
a1        oscil     kamp, 440*k1, 1
a2        oscil     kamp, 440*k2, 1
a3        oscil     kamp, 440, 1
a4        tone      a1+a2+a3, 440
          outs1     a4
          outs2     a4
          endin

          instr     16
kamp      linen     .0305, p3/2, p3, p3/2
k1        linseg    1, p3/2, .333, p3/2, .333
k2        linseg    1, p3/2, .666, p3/2, .666
a1        oscil     kamp, 440*k1, 1
a2        oscil     kamp, 440*k2, 1
a3        oscil     kamp, 440, 1
a4        tone      a1+a2+a3, 440
          outs1     a4
          outs2     a4
          endin

          instr     17
kamp      linen     .0305, p3/2, p3, p3/2
k1        linseg    40/440, p3/2, 1, p3/2, 1
k2        linseg    80/440, p3/2, 1, p3/2, 1
k3        linseg    120/440, p3/2, 1, p3/2, 1
k4        linseg    160/440, p3/2, 1, p3/2, 1
k5        linseg    200/440, p3/2, 1, p3/2, 1
k6        linseg    240/440, p3/2, 1, p3/2, 1
k7        linseg    280/440, p3/2, 1, p3/2, 1
k8        linseg    320/440, p3/2, 1, p3/2, 1
k9        linseg    360/440, p3/2, 1, p3/2, 1
k10       linseg    400/440, p3/2, 1, p3/2, 1
a1        oscil     kamp, 440*k1, 1
a2        oscil     kamp, 440*k2, 1
a3        oscil     kamp, 440*k3, 1
a4        oscil     kamp, 440*k4, 1
a5        oscil     kamp, 440*k5, 1
a6        oscil     kamp, 440*k6, 1
a7        oscil     kamp, 440*k7, 1
a8        oscil     kamp, 440*k8, 1
a9        oscil     kamp, 440*k9, 1
a10       oscil     kamp, 440*k10, 1
a11       oscil     kamp, 440, 1
a12       tone      a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11, 440
          outs1     a12
          outs2     a12
          endin

          instr     18
kamp      linen     .0305, p3/2, p3, p3/2
k1        linseg    1, p3/2, 40/440, p3/2, 40/440
k2        linseg    1, p3/2, 80/440, p3/2, 80/440
k3        linseg    1, p3/2, 120/440, p3/2, 120/440
k4        linseg    1, p3/2, 160/440, p3/2, 160/440
k5        linseg    1, p3/2, 200/440, p3/2, 200/440
k6        linseg    1, p3/2, 240/440, p3/2, 240/440
k7        linseg    1, p3/2, 280/440, p3/2, 280/440
k8        linseg    1, p3/2, 320/440, p3/2, 320/440
k9        linseg    1, p3/2, 360/440, p3/2, 360/440
k10       linseg    1, p3/2, 400/440, p3/2, 400/440
a1        oscil     kamp, 440*k1, 1
a2        oscil     kamp, 440*k2, 1
a3        oscil     kamp, 440*k3, 1
a4        oscil     kamp, 440*k4, 1
a5        oscil     kamp, 440*k5, 1
a6        oscil     kamp, 440*k6, 1
a7        oscil     kamp, 440*k7, 1
a8        oscil     kamp, 440*k8, 1
a9        oscil     kamp, 440*k9, 1
a10       oscil     kamp, 440*k10, 1
a11       oscil     kamp, 440, 1
a12       tone      a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11, 440
          outs1     a12
          outs2     a12
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
t 0 80
i 15 0     6
i 18 0     6
i 14 0     3  0   440
i 13 0     3  0   293.333
i 12 0     3  0   146.666
i 14 1     3  0   440
i 13 1     3  0   293.333
i 12 1     3  0   146.666
i 14 2     3  0   440
i 13 2     3  0   293.333
i 12 2     3  0   146.666
i 16 3     6
i 17 3     6
i 11 3     1  0   440
i 10 3.05  1  0   400
i 9  3.1   1  0   360
i 8  3.15  1  0   320
i 7  3.2   1  0   280
i 6  3.25  1  0   240
i 5  3.3   1  0   200
i 4  3.35  1  0   160
i 3  3.4   1  0   120
i 2  3.45  1  0   80
i 1  3.5   1  0   40
i 2  3.55  1  0   80
i 3  3.6   1  0   120
i 4  3.65  1  0   160
i 5  3.7   1  0   200
i 6  3.75  1  0   240
i 7  3.8   1  0   280
i 8  3.85  1  0   320
i 9  3.9   1  0   360
i 10 3.95  1  0   400
i 11 4     1  0   440
i 10 4.05  1  0   400
i 9  4.1   1  0   360
i 8  4.15  1  0   320
i 7  4.2   1  0   280
i 6  4.25  1  0   240
i 5  4.3   1  0   200
i 4  4.35  1  0   160
i 3  4.4   1  0   120
i 2  4.45  1  0   80
i 1  4.5   1  0   40
i 2  4.55  1  0   80
i 3  4.6   1  0   120
i 4  4.65  1  0   160
i 5  4.7   1  0   200
i 6  4.75  1  0   240
i 7  4.8   1  0   280
i 8  4.85  1  0   320
i 9  4.9   1  0   360
i 10 4.95  1  0   400
i 11 5     1  0   440
i 10 5.05  1  0   400
i 9  5.1   1  0   360
i 8  5.15  1  0   320
i 7  5.2   1  0   280
i 6  5.25  1  0   240
i 5  5.3   1  0   200
i 4  5.35  1  0   160
i 3  5.4   1  0   120
i 2  5.45  1  0   80
i 1  5.5   1  0   40
i 2  5.55  1  0   80
i 3  5.6   1  0   120
i 4  5.65  1  0   160
i 5  5.7   1  0   200
i 6  5.75  1  0   240
i 7  5.8   1  0   280
i 8  5.85  1  0   320
i 9  5.9   1  0   360
i 10 5.95  1  0   400
i 14 6     3  0   440
i 13 6     3  0   293.333
i 12 6     3  0   146.666
i 15 6     6
i 16 9     6
i 15 12    6  118 12      6
i 14 12    3  0   440
i 13 12    3  0   293.333
i 12 12    3  0   146.666
i 14 13    3  0   440
i 13 13    3  0   293.333
i 12 13    3  0   146.666
i 14 14    3  0   440
i 13 14    3  0   293.333
i 12 14    3  0   146.666
i 16 15    6
i 17 15    6
i 11 15    1  0   440
i 10 15.05 1  0   400
i 9  15.1  1  0   360
i 8  15.15 1  0   320
i 7  15.2  1  0   280
i 6  15.25 1  0   240
i 5  15.3  1  0   200
i 4  15.35 1  0   160
i 3  15.4  1  0   120
i 2  15.45 1  0   80
i 1  15.5  1  0   40
i 2  15.55 1  0   80
i 3  15.6  1  0   120
i 4  15.65 1  0   160
i 5  15.7  1  0   200
i 6  15.75 1  0   240
i 7  15.8  1  0   280
i 8  15.85 1  0   320
i 9  15.9  1  0   360
i 10 15.95 1  0   400
i 11 16    1  0   440
i 10 16.05 1  0   400
i 9  16.1  1  0   360
i 8  16.15 1  0   320
i 7  16.2  1  0   280
i 6  16.25 1  0   240
i 5  16.3  1  0   200
i 4  16.35 1  0   160
i 3  16.4  1  0   120
i 2  16.45 1  0   80
i 1  16.5  1  0   40
i 2  16.55 1  0   80
i 3  16.6  1  0   120
i 4  16.65 1  0   160
i 5  16.7  1  0   200
i 6  16.75 1  0   240
i 7  16.8  1  0   280
i 8  16.85 1  0   320
i 9  16.9  1  0   360
i 10 16.95 1  0   400
i 11 17    1  0   440
i 10 17.05 1  0   400
i 9  17.1  1  0   360
i 8  17.15 1  0   320
i 7  17.2  1  0   280
i 6  17.25 1  0   240
i 5  17.3  1  0   200
i 4  17.35 1  0   160
i 3  17.4  1  0   120
i 2  17.45 1  0   80
i 1  17.5  1  0   40
i 2  17.55 1  0   80
i 3  17.6  1  0   120
i 4  17.65 1  0   160
i 5  17.7  1  0   200
i 6  17.75 1  0   240
i 7  17.8  1  0   280
i 8  17.85 1  0   320
i 9  17.9  1  0   360
i 10 17.95 1  0   400
i 15 18    12
i 14 18    6  0   440
i 13 18    6  0   293.333
i 12 18    6  0   146.666
i 16 24    6
i 15 27    6
i 16 30    6
i 15 33    6
i 16 36    6
i 15 39    6
i 18 39    6
i 17 42    12
i 11 42    6  0   440
i 10 42.5  6  0   400
i 9  43    6  0   360
i 8  43.5  6  0   320
i 7  44    6  0   280
i 6  44.5  6  0   240
i 5  45    6  0   200
i 4  45.5  6  0   160
i 3  46    6  0   120
i 2  46.5  6  0   80
i 1  47    6  0   40
e
</CsScore>
</CsoundSynthesizer>
