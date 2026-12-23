<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 104.csd - Simple Waveguide
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     104                  ; SIMPLE WAVEGUIDE
a1        pluck     0.3, 440, 440, 2, 1  ; karplus-strong plucked string
          outall    a1
          endin

</CsInstruments>
<CsScore>
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics

; ins  strt  dur
i 104  0     3

</CsScore>
</CsoundSynthesizer>
