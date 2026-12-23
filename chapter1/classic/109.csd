<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 109.csd - P-Field Buzz
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     109                  ; P-FIELD BUZZ
a1        buzz      p4, p5, p6, p7
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur  amp   frq    #harm  wave
i 109  0     1    0.3   440    10     1
i 109  1.5   1    0.6   220    20     1
i 109  3     3    0.3   110    30     1
i 109  3.5   2.5  0.3   130.8  5      1
i 109  4     2    0.15  311.1  9      1
i 109  4.5   1.5  0.18  440    2      1

</CsScore>
</CsoundSynthesizer>
