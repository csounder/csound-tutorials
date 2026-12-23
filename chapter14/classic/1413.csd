<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1413.csd: Bandwidth and Skirtwidth
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1413
k1        linseg    100, p3/4, 0, p3/4, 100, p3/2, 100      ; KBAND
k2        linseg    .003, p3/2, .003, p3/4, .01, p3/4, .003 ; KRIS
;                   AMP, FUND, FORM, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR
a1        fof       .4, 100, 440, 0, k1, k2, .02, .007, 3, 1, 2, p3
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1            ; sine
f2   0  1024  19 .5 .5 270 .5 ; the rise and decay of a grain

; ins   strt  dur
i 1413  0     10
</CsScore>
</CsoundSynthesizer>
