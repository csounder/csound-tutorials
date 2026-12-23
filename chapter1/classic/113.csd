<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 113.csd - Simple Oscil with Envelope
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     113                  ; SIMPLE OSCIL WITH ENVELOPE
k1        linen     p4, p7, p3, p8
a1        oscil     k1, p5, p6
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics

; ins  strt  dur  amp  frq    wave  atk  rel
i 113  0     2    0.3  440    1     1    1
i 113  2.5   2    0.3  220    2     .01  1.99
i 113  5     4    0.3  110    2     3.9  .1
i 113  10    10   0.3  138.6  2     9    1
i 113  10    10   0.3  329.6  1     5    5
i 113  10    10   0.3  440    1     1    9

</CsScore>
</CsoundSynthesizer>
