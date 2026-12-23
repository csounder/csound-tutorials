<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1402.csd: Amplitude Envelope
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1402
a2        linseg    0, p3*.3, .6, p3*.4, .45, p3*.3, 0
;                   AMP, FUND, FORM, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR
a1        fof       a2, 200, 650, 0, 40, .003, .02, .007, 5, 1, 2, p3
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1            ; sine
f2   0  1024  19 .5 .5 270 .5 ; the rise and decay of a grain

; ins   strt  dur
i 1402  0     3
</CsScore>
</CsoundSynthesizer>
