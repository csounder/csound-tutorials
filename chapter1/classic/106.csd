<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 106.csd - Simple Wavetable
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     106                  ; SIMPLE WAVETABLE
a1        loscil    0.3, 440, 4, 440  ; sample-based looping oscillator
          outall    a1
          endin

</CsInstruments>
<CsScore>
f4   0  0     1 "sing.aif" 0 0 0                                               ; male voice singing "la"

; ins  strt  dur
i 106  0     2.3

</CsScore>
</CsoundSynthesizer>
