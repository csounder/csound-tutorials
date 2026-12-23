<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1807.csd: Random Numbers with a Bell Curve, by Formula
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkgauss   init      0

          instr     1816
imean     =         250                         ; THE MEAN FREQUENCY
idev      =         50                          ; THE STANDARD DEVIATION
itwopi    =         6.283185
krnd1     rand      0.5, .05463
krnd2     rand      0.5, .34567
kgs1      =         sqrt(-2.0*log(0.501+krnd1))
kgs2      =         kgs1*cos(itwopi*(0.5+krnd2))
kgauss    =         kgs2*idev+imean
gkgauss   =         kgauss
          endin

          instr     1817
kgt       oscil     1, p5, 2
kfr       samphold  gkgauss, kgt
aosc      oscil     1, kfr, 1
asig      =         aosc*p4
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine
f2   0  513   2 1  ; open at the start of each cycle

; ins   strt  dur
i 1816  0     20

; TWELVE VOICES, EACH AT ITS OWN SPEED
; ins   strt  dur  amp   rate
i 1817  0     20   0.06  1.14
i 1817  0     20   0.06  0.75
i 1817  0     20   0.06  2.14
i 1817  0     20   0.06  3.47
i 1817  0     20   0.06  3.25
i 1817  0     20   0.06  6.17
i 1817  0     20   0.06  5.84
i 1817  0     20   0.06  4.67
i 1817  0     20   0.06  3.34
i 1817  0     20   0.06  2.85
i 1817  0     20   0.06  1.06
i 1817  0     20   0.06  0.95
</CsScore>
</CsoundSynthesizer>
