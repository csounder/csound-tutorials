<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 108.csd - P-Field FM
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     108                  ; P-FIELD FM
a1        foscil    p4, p5, p6, p7, p8, p9
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur  amp   frq    c  m      index  wave
i 108  0     1    0.3   440    1  2      3      1
i 108  1.5   1    0.6   220    1  13     8      1
i 108  3     3    0.3   110    1  1      13     1
i 108  3.5   2.5  0.3   130.8  1  2.001  8      1
i 108  4     2    0.15  329.6  1  3.003  5      1
i 108  4.5   1.5  0.18  440    1  5.005  3      1

</CsScore>
</CsoundSynthesizer>
