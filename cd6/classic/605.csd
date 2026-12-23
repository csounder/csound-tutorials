<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 605.csd: CS10ALTR: Four Functions for Four P-fields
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
; ins  strt   dur  amp   freq    rise  decay
i 1    0      0.5  0.16  261.6   0.02  0.08
i 1    0.5    0.5  0.18  293.7   0.02  0.08
i 1    1      0.5  0.2   311.1   0.02  0.08
i 1    1.5    1    0.22  392     0.02  0.08
i 1    2.5    0.5  0.2   370     0.02  0.08
i 1    3      0.5  0.18  311.1   0.02  0.08
i 1    3.5    1.5  0.16  293.7   0.02  0.08

; THE ORIGINAL AND THE ALTERED EVENTS TOGETHER
; ins  strt   dur  amp   freq    rise  decay
i 1    6      0.2  0.24  523.2   0.02  0.08
i 1    6      0.5  0.16  261.6   0.02  0.08
i 1    6.5    0.5  0.18  293.7   0.02  0.08
i 1    6.75   0.2  0.26  587.4   0.02  0.08
i 1    7      0.5  0.2   311.1   0.02  0.08
i 1    7.5    0.2  0.28  622.2   0.02  0.08
i 1    7.5    1    0.22  392     0.02  0.08
i 1    8.25   0.4  0.3   784     0.02  0.08
i 1    8.5    0.5  0.2   370     0.02  0.08
i 1    9      0.5  0.18  311.1   0.02  0.08
i 1    9.5    1.5  0.16  293.7   0.02  0.08
i 1    9.75   0.2  0.28  740     0.02  0.08
i 1    10.5   0.2  0.26  622.2   0.02  0.08
i 1    11.25  0.6  0.24  587.4   0.02  0.08

; THE SAME WITH A START FACTOR OF 0: A CHORD
; ins  strt   dur  amp   freq    rise  decay
i 1    15     0.5  0.16  261.6   0.02  0.08
i 1    15     2    0.06  130.8   0.02  0.08
i 1    15     2    0.08  146.85  0.02  0.08
i 1    15     2    0.08  155.55  0.02  0.08
i 1    15     2    0.1   155.55  0.02  0.08
i 1    15     2    0.1   185     0.02  0.08
i 1    15     4    0.12  196     0.02  0.08
i 1    15     6    0.06  146.85  0.02  0.08
i 1    15.5   0.5  0.18  293.7   0.02  0.08
i 1    16     0.5  0.2   311.1   0.02  0.08
i 1    16.5   1    0.22  392     0.02  0.08
i 1    17.5   0.5  0.2   370     0.02  0.08
i 1    18     0.5  0.18  311.1   0.02  0.08
i 1    18.5   1.5  0.16  293.7   0.02  0.08
</CsScore>
</CsoundSynthesizer>
