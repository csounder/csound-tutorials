<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 110.csd - P-Field Waveguide
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     110                  ; P-FIELD WAVEGUIDE
a1        pluck     p4, p5, p6, p7, p8
          outall    a1
          endin

</CsInstruments>
<CsScore>
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics

; ins  strt  dur  amp   frq    buf  wave  meth
i 110  0     1    0.3   440    440  2     1
i 110  1.5   1    0.6   220    220  0     1
i 110  3     3    0.3   110    55   0     1
i 110  3.5   2.5  0.3   138.6  110  2     1
i 110  4     2    0.15  329.6  220  0     3
i 110  4.5   1.5  0.18  440    55   2     3

</CsScore>
</CsoundSynthesizer>
