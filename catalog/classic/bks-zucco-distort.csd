<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-distort.csd: Distort a String
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.7.9_distort

gifn      ftgen     0, 0, 257, 9, .5, 1, 270, 1.5, .33, 90, 2.5, .2, 270, 3.5, .143, 90, 4.5, .111, 270

          instr     1

asig      pluck     10000, 80, 220, 0, 1
awsh      distort   asig, p4, gifn
anoise    rand      100
adeclick  linseg    0, 0.02, 1, p3-0.05, 1, 0.02, 0, 0.01, 0
aout      =         (awsh+anoise)*adeclick
          outall    aout/96376

          endin
</CsInstruments>
<CsScore>
i 1 0  1 0
i 1 2  1 0.2
i 1 4  1 0.4
i 1 6  1 0.6
i 1 8  1 0.8
i 1 10 1 1
</CsScore>
</CsoundSynthesizer>
