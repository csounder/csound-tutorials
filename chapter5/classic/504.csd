<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 504.csd: A Macro with an Argument
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     504
kenv1     linen     p4, .3, p3, .3
kenv2     linseg    0, p3*.9, p4, p3*.1, 0
asig1     oscil     kenv1, cpspch(p5), 1
asig2     oscil     kenv1, cpspch(p5)*p7, 2
asig3     oscil     kenv2, cpspch(p5)*p6, 3
amix      =         asig1 + asig2 + asig3
aflt      butterlp  amix, p8*p9
          outall    aflt
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 16 15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 ; 16 harmonics
f2   0  4096  10 16 0 14 0 12 0 10 0 8 0 6 0 4 0        ; odd harmonics
f3   0  4096  10 16 0 0 13 0 0 10 0 0 7 0 0 4 0 0 1     ; every third harmonic

#define ARG(A) #6.345 1.03 $A. 234.9#

; ins  strt  dur  amp   pch   rat3  rat2 factor cutoff
i 504  0     1    0.69  8.00  $ARG(2.0)
i 504  +     4    0.72  8.04  $ARG(5.0)
</CsScore>
</CsoundSynthesizer>
