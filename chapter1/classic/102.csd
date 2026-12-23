<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 102.csd - Simple FM
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     102                  ; SIMPLE FM
a1        foscil    0.3, 440, 1, 2, 3, 1  ; simple 2 operator fm opcode
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave

; ins  strt  dur
i 102  0     3

</CsScore>
</CsoundSynthesizer>
