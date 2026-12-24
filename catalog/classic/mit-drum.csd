<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-drum.csd: Two Drummers
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .854, 0, p3, p3
k2        line      0, p3, 10
a1        oscil     k1, (cpspch(p5))-k2, 1
a2        tone      a1, 110
a3        pluck     .0854, (cpspch(p5))-k2, 440, 0, 3, .5
          outs1     a2+a3
          endin

          instr     2
k1        linen     .854, 0, p3, p3
k2        line      0, p3, 10
a1        oscil     k1, (cpspch(p5))-k2, 1
a2        tone      a1, 110
a3        pluck     .0854, (cpspch(p5))-k2, 440, 0, 3, .5
          outs2     a2+a3
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
t 0 80 6 80 9 60 12 80 18 80 21 60 24 80 27 60 30 80 33 60 36 80 39 60 42 80 45 60
i 1 0       1    0 5.06
i 2 .125    1    0 5.06
i 1 1       1    0 5.09
i 2 1.125   1    0 5.09
i 1 2       1    0 5.11
i 2 2.125   1    0 5.11
i 1 3       .111 0 6
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 5       .5   0 6
i 1 5.5     .5   0 5.11
i 2 3.0555  .111 0 6
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 6       .125 0 5.09
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 9       3    0 5.09
i 2 6.0625  .125 0 5.09
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 12      1    0 5.06
i 2 12.125  1    0 5.06
i 1 13      1    0 5.09
i 2 13.125  1    0 5.09
i 1 14      1    0 5.11
i 2 14.125  1    0 5.11
i 1 15      .111 0 6
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 17      .5   0 6
i 1 17.5    .5   0 5.11
i 2 15.0555 .111 0 6
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 18      .125 0 5.09
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 2 18.0625 .125 0 5.09
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 24      .111 0 6
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 26      .5   0 6
i 1 26.5    .5   0 5.11
i 2 24.0555 .111 0 6
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 27      .125 0 5.09
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 2 27.0625 .125 0 5.09
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 30      .111 0 6
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 32      .5   0 6
i 1 32.5    .5   0 5.11
i 2 30.0555 .111 0 6
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 33      .125 0 5.09
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 2 33.0625 .125 0 5.09
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 36      .111 0 6
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 38      .5   0 6
i 1 38.5    .5   0 5.11
i 2 36.0555 .111 0 6
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 39      .125 0 5.09
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 1 +
i 2 39.0625 .125 0 5.09
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 2 +
i 1 42      6    0 5.11
e
</CsScore>
</CsoundSynthesizer>
