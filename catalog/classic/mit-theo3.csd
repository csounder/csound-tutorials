<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-theo3.csd: Three Voices with Vibrato
; Theodoso. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        oscil     1, 4, 2
k2        linen     9000, 1, p3, .2
a1        oscil     k2, cpspch(p5)+k1, 1
a2        oscil     k2, cpspch(p5), 1
          outs      a1/32768, a2/32768
          endin

          instr     2
k1        linen     10000, .1, p3, .1
k2        oscil     k1, 2, 3
a1        oscil     k2, cpspch(p5)+k1, 1
a2        oscil     k1/5, cpspch(p5), 3
          outs1     a1/32768
          outs2     a2/32768
          endin

          instr     3
k1        oscil     10000, 1, 2
k2        linen     8000, .5, p3, 1.5
a1        oscil     k2, cpspch(p5)+k1, 3
a2        oscil     k2, cpspch(p5)+(10*k1), 1
          outs1     (a1+a2)/32768
          outs2     (a1-a2)/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 13 1 1 .2 0 .8
f 2 0 256 10 7 2 1
f 3 0 1024 9 1 1 0 2 .6 5 3 50 4 .3 0
i 1 0  1 0 7.06
i 1 1  1 0 7.08
i 1 2  2 0 7.10
i 1 4  1 0 7.10
i 1 5  1 0 8.01
i 1 6  1 0 7.10
i 1 7  1 0 7.08
i 1 8  1 0 7.10
i 1 9  1 0 7.08
i 1 10 2 0 7.06
i 1 12 1 0 7.06
i 2 12 1 0 7.06
i 1 13 1 0 7.08
i 2 13 1 0 7.08
i 1 14 2 0 7.10
i 2 14 2 0 7.10
i 1 16 1 0 7.10
i 2 16 1 0 7.10
i 1 17 1 0 8.01
i 2 17 1 0 8.01
i 1 18 2 0 8.03
i 2 18 2 0 8.03
i 3 20 1 0 8.03
i 3 21 1 0 8.06
i 3 22 1 0 8.03
i 3 23 1 0 8.01
i 3 24 1 0 8.03
i 2 24 1 0 8.03
i 3 25 1 0 8.01
i 2 25 1 0 8.01
i 3 26 1 0 7.10
i 2 26 1 0 7.10
i 3 27 1 0 8.01
i 2 27 1 0 8.01
i 1 27 1 0 8.01
i 3 28 1 0 7.10
i 2 28 1 0 7.10
i 1 28 1 0 7.10
i 3 29 1 0 7.08
i 2 29 1 0 7.08
i 1 29 1 0 7.08
i 1 30 2 0 7.10
i 1 32 2 0 7.08
i 1 34 2 0 7.06
</CsScore>
</CsoundSynthesizer>
