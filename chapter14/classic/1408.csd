<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1408.csd: Frequency Modulation of the Formant
; Michael Clarke. From The Csound Book, chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1408
acar      line      400, p3, 800
index     =         2.0
imodfr    =         400
idev      =         index*imodfr
amodsig   oscil     idev, imodfr, 1
;                   AMP, FUND, FORM, OCT, BAND, RIS, DUR, DEC, OLAPS, FNA, FNB, TOTDUR, PHS, FMODE
a1        fof       .45, 5, acar+amodsig, 0, 1, .003, .5, .1, 3, 1, 2, p3, 0, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1            ; sine
f2   0  1024  19 .5 .5 270 .5 ; the rise and decay of a grain

; ins   strt  dur
i 1408  0     10
</CsScore>
</CsoundSynthesizer>
