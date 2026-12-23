<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 105.csd - Simple Granular
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     105                  ; SIMPLE GRANULAR
a1        grain     0.15, 440, 55, 0.15, 10, .05, 1, 3, 1  ; asynchronous granular synthesis
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f3   0  4097  20 2 1                                                           ; Hanning window

; ins  strt  dur
i 105  0     3

</CsScore>
</CsoundSynthesizer>
