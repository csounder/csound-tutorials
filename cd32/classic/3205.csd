<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3205.csd: Random Cycles
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; THE LARGEST RANDOM VALUE
k2        expseg    1, p3*.2, .4, p3*.3, .7, p3*.3, .5, p3*.2, 1
k1        randh     k2, p4            ; A RANDOM FREQUENCY, IN STEPS
a1        oscili    p5, k1, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "cym.flac" 0 0 1 ; ONE OF THE TWO CYMBALS

; ins  strt  dur  rate  amp
i 1    0     10   1     .3
i 1    2     10   1     .3
i 1    5     10   1     .3
</CsScore>
</CsoundSynthesizer>
