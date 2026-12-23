<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1406.csd: Formant Glissando, by Step and Smooth
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1406                 ; EACH GRAIN KEEPS ITS FORMANT
a2        line      400, p3, 800
;                   AMP, FUND, FORM, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR, PHS, FMODE
a1        fof       .3, 2, a2, 0, 0, .003, .5, .1, 3, 1, 2, p3, 0, 0
          outall    a1
          endin

          instr     1407                 ; THE FORMANT KEEPS MOVING INSIDE EACH GRAIN
a2        line      400, p3, 800
;                   AMP, FUND, FORM, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR, PHS, FMODE
a1        fof       .3, 2, a2, 0, 0, .003, .5, .1, 3, 1, 2, p3, 0, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1            ; sine
f2   0  1024  19 .5 .5 270 .5 ; the rise and decay of a grain

; ins   strt  dur
i 1406  0     10
; ins   strt  dur
i 1407  12    10
</CsScore>
</CsoundSynthesizer>
