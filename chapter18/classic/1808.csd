<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1808.csd: Random Numbers with a Bell Curve, from a Table
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkgauss   init      0

          instr     1818
imean     =         250
idev      =         50
krand     rand      0.5, 0.213
ksig      table     0.5+krand, 3, 1, 0, 0
gkgauss   =         ksig*idev+imean
          endin

          instr     1819
kgt       oscil     1, p5, 2
kfr       samphold  gkgauss, kgt
aosc      oscil     1, kfr, 1
          outall    aosc*p4
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine
f2   0  513   2 1  ; open at the start of each cycle
f3   0  1024  21 6 ; 1024 values with a normal distribution

; ins   strt  dur
i 1818  0     20

; TWELVE VOICES, EACH AT ITS OWN SPEED
; ins   strt  dur  amp   rate
i 1819  0     20   0.06  1.14
i 1819  0     20   0.06  0.75
i 1819  0     20   0.06  2.14
i 1819  0     20   0.06  3.47
i 1819  0     20   0.06  3.25
i 1819  0     20   0.06  6.17
i 1819  0     20   0.06  5.84
i 1819  0     20   0.06  4.67
i 1819  0     20   0.06  3.34
i 1819  0     20   0.06  2.85
i 1819  0     20   0.06  1.06
i 1819  0     20   0.06  0.95
</CsScore>
</CsoundSynthesizer>
