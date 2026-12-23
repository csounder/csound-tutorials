<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 603.csd: CS7DELAY: a Score and Its Delayed Copy
; Archer Endrich. From The Csound Book, CD-ROM chapter 6. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kenv      linen     p4, p6, p3, p7
a1        oscili    kenv, p5, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 .5 .3 ; three partials

; THE INPUT SCORE
; ins  strt  dur  amp   freq   rise  decay
i 1    0     0.5  0.16  261.6  0.02  0.08
i 1    0.5   0.5  0.18  293.7  0.02  0.08
i 1    1     0.5  0.2   311.1  0.02  0.08
i 1    1.5   1    0.22  392    0.02  0.08
i 1    2.5   0.5  0.2   370    0.02  0.08
i 1    3     0.5  0.18  311.1  0.02  0.08
i 1    3.5   1.5  0.16  293.7  0.02  0.08

; THE INPUT SCORE AND A COPY, 2 SECONDS LATER
; ins  strt  dur  amp   freq   rise  decay
i 1    6     0.5  0.16  261.6  0.02  0.08
i 1    6.5   0.5  0.18  293.7  0.02  0.08
i 1    7     0.5  0.2   311.1  0.02  0.08
i 1    7.5   1    0.22  392    0.02  0.08
i 1    8     0.5  0.16  261.6  0.02  0.08
i 1    8.5   0.5  0.18  293.7  0.02  0.08
i 1    8.5   0.5  0.2   370    0.02  0.08
i 1    9     0.5  0.18  311.1  0.02  0.08
i 1    9     0.5  0.2   311.1  0.02  0.08
i 1    9.5   1    0.22  392    0.02  0.08
i 1    9.5   1.5  0.16  293.7  0.02  0.08
i 1    10.5  0.5  0.2   370    0.02  0.08
i 1    11    0.5  0.18  311.1  0.02  0.08
i 1    11.5  1.5  0.16  293.7  0.02  0.08
</CsScore>
</CsoundSynthesizer>
