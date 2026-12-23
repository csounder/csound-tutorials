<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 508.csd: A Section Played Four Times
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     508
k1        expon     p4, p3, .0000003
a1        foscil    k1, cpspch(p5), 1, .5, p6, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

r4 NN
; ins  strt  dur   amp  pch   index
i 508  0     0.25  0.3  8.00  2
i 508  +     .     >    8.04  3
i 508  +     .     >    8.02  5
i 508  +     .     0.6  7.07  8
s
</CsScore>
</CsoundSynthesizer>
