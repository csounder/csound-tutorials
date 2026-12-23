<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 107.csd - P-Field Oscil
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     107                  ; P-FIELD OSCIL
a1        oscil     p4, p5, p6
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics

; ins  strt  dur  amp   frq    wave
i 107  0     1    0.3   440    1
i 107  1.5   1    0.6   220    2
i 107  3     3    0.3   110    2
i 107  3.5   2.5  0.3   138.6  2
i 107  4     2    0.15  329.6  2
i 107  4.5   1.5  0.18  440    2

</CsScore>
</CsoundSynthesizer>
