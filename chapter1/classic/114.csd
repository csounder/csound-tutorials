<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 114.csd - Sweeping FM with Envelope
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     114                  ; SWEEPING FM WITH ENVELOPE
k1        linen     p4, p7, p3, p8
k2        line      p11, p3, p12
a1        foscil    k1, p5, p9, p10, k2, p6
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur  amp  frq    wave  atk  rel  fc  fm  indx1  indx2
i 114  0     3    0.3  440    1     1    1    1   1   6      1
i 114  3.5   3    0.3  220    1     .1   2.9  1   .5  1      6
i 114  7     3    0.3  110    1     .1   .1   1   3   10     1
i 114  11    10   0.3  130.8  1     9    1    1   9   1      7
i 114  11    10   0.3  329.6  1     1    9    1   1   9      1
i 114  11    10   0.3  440    1     5    5    .5  1   3      2

</CsScore>
</CsoundSynthesizer>
