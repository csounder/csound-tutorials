<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1412.csd: Shorter and Shorter Grains
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1412
k1        expon     .3, p3, .003
;                   AMP, FUND, FORM, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR
a1        fof       .45, 2, 300, 0, 0, .003, .01+k1, k1, 2, 1, 2, p3
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1            ; sine
f2   0  1024  19 .5 .5 270 .5 ; the rise and decay of a grain

; ins   strt  dur
i 1412  0     10
</CsScore>
</CsoundSynthesizer>
