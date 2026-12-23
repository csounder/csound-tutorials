<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 117.csd - Grains through an Envelope
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     117                  ; GRAINS THROUGH AN ENVELOPE
k2        linseg    p5, p3/2, p9, p3/2, p5
k3        line      p10, p3, p11
k4        line      p12, p3, p13
k5        expon     p14, p3, p15
k6        expon     p16, p3, p17
a1        grain     p4, k2, k3, k4, k5, k6, 1, p6, 1
a2        linen     a1, p7, p3, p8
          outall    a2
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f3   0  4097  20 2 1                                                           ; Hanning window

; ins  strt  dur  amp    frq   env  atk  rel  bend  dens1  dens2  ampof1  ampof2  pchof1  pchof2  gdur1  gdur2
i 117  0     5    0.028  440   3    1    .1   430   12000  4000   0.0033  0.0014  .01     .05     .1     .01
i 117  6     10   0.12   1760  3    5    .1   60    5      200    0.015   0.03    10      20000   1      .01

</CsScore>
</CsoundSynthesizer>
