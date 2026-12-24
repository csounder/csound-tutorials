<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-testa1.csd: Composite Orchestra, Second Test
; White. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                   ; BUZZO ORIG. GENERIC
k1        envlpx    p5, p6, p3, p7, 1, p8, p9           ; AMP ENVLP
k2        linseg    0, p3/3, .11, p3/3, .22, p3/3, .33  ; SRENGTH TO PARTIALS
k3        linseg    4, p3/4, 5, p3/4, 6, p3/4, 7, p3/4, 8 ; KNH
a1        gbuzz     k1, cpspch(p4), k2, 1, k3, 2        ; F2 0 2049 9 1 1 90
a2        reson     a1, 440, 600, 1
          outs      a2, a2
          endin

          instr     2                                   ; BASS
k1        linen     p5, p3/10, p3, p3/2
k2        linseg    0, p3*.2, 4, p3*.8, 2
a1        foscili   k1, cpspch(p4), .5, 1, k2, 3        ; fn 3 0 1025 09 1 1 1 1 -2 1
          outs      a1, a1
          endin

          instr     3                                   ; EARLIER PERC INSTR
k1        envlpx    .0305, .05, p3, .15, 4, .5, .01     ; FN 4
k2        linen     25, .001, p3, .025
a1        foscili   k1, cpspch(p4), 1.456, 8, k2, 3
          outs      a1, a1
          endin

          instr     5                                   ; FILTER FOR PERC
ga1       init      0
a2        comb      ga1, 5, p4
a3        reson     a2, 25000, 5000, 1
          outs      a3, a3
ga1       =         0
          endin

          instr     4                                   ; NEWER PERC

k1        envlpx    p6, .05, p3, .15, 6, .5, .01
k2        envlpx    2, .05, p3, .15, 6, .5, .01
k3        line      p4, p3, p5
a1        foscili   k1, cpspch(k3), 1, 1.4, k2, 7
ga1       =         ga1 + a1
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
; TESTING COMPOSITE ORCH
f 1 0 1025 7 0 1025 1
f 2 0 2049 9 1 1 90
f 3 0 1025 09 1 1 1 1 -2 1
f 6 0 1025 7 0 250 .4 100 .3 875 1
f 7 0 1025 10 1

t 0 380
; i2 0 2 7.01 12000
; i2 3 2 8.00 .
; i2 3 2 7.10 .
; i2 5 1 6.05 .
; i2 5 1 7.05 .
; i2 6 2 6.08 .
; i2 9 1 7.02 .
; i2 9 1 7.03 .
; i2 10 1 6.04 .
; i2 11 1 7.02 .
; i2 11 1 8.03 .
; i2 12 .8 7.07 .
; i2 13 .8 6.07 .
; i2 13 .8 6.09 .
; i2 14 .8 7.05 .
; i2 15 .8 7.10 .
; i2 15 .8 7.11 .
; i2 16 .8 7.06 .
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
