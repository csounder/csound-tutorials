<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 509.csd: A Repeated Section That Changes
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     509
k1        expon     p4, p3, .0000003
a1        foscil    k1, cpspch(p5), 1, 3, 11, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

r3 CNT
; ins  strt  dur               amp   pch
i 509  0     [0.3*$CNT.]       0.3   6.00
i 509  +     [($CNT./3)+0.2]   0.45  7.00
s
</CsScore>
</CsoundSynthesizer>
