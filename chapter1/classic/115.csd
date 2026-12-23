<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 115.csd - Sweeping Buzz with Envelope
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     115                  ; SWEEPING BUZZ WITH ENVELOPE
k1        linen     p4, p7, p3, p8
k2        expon     p9, p3, p10
a1        buzz      1, p5, k2+1, p6
          outall    k1*a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur  amp  frq    wave  atk  rel  #harm1  #harm2
i 115  0     3    0.3  440    1     1    1    30      2
i 115  4.5   3    0.3  220    1     2    .1   2       30
i 115  8     3    0.3  110    1     .01  .01  20      6
i 115  12    10   0.3  130.8  1     .01  .01  1       15
i 115  12    10   0.3  311.1  1     8    1    33      2
i 115  12    10   0.3  440    1     5    .5   3       11

</CsScore>
</CsoundSynthesizer>
