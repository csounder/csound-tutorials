<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 103.csd - Simple Buzz
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     103                  ; SIMPLE BUZZ
a1        buzz      0.3, 440, 10, 1  ; variable pulse train
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur
i 103  0     3

</CsScore>
</CsoundSynthesizer>
