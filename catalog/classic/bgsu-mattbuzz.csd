<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bgsu-mattbuzz.csd: Buzz
; Matthew D. Harder. From The Csound Catalog: Bowling Green State University, students of Burton Beerman. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MUSIC TECHNOLOGY STUDIO - BOWLING GREEN STATE UNIVERSITY
; ADVISOR: DR. BURTON BEERMAN
; STUDENT:  MATTHEW D. HARDER
; INSTRUMENT:  BUZZ.ORC
; BUZZ AND BUTTERLP FILTER

          instr     1
idur      =         p3
ifreq     =         p4
iamp      =         p5
irise     =         p6
iphs      =         p7
knh       =         p8
kfreq     =         p9

k1        linen     p5, p6, p3, 1

a1        buzz      k1, p4, p8, 1, p7

k2        oscil     .137, 10, 1

a2        oscil     k2, p4, 2

k3        oscil     10000, 1, 2

afil      butterlp  a1, k3

          outall    a1+a2+afil
          endin

          instr     2

idur      =         p3
ifreq     =         p4
iamp      =         p5
irise     =         p6

k1        linen     p5, p6, p3, 1
a1        oscil     p5, k1, 2
          outall    a1
          endin
</CsInstruments>
<CsScore>
; Music technology studio - bowling green state university
; ADVISOR: DR. BURTON BEERMAN
; STUDENT: MATTHEW D. HARDER
; INSTRUMENT: BUZZ.ORC
; SCORE FILE

f 1 0 8192 10 1
f 2 0 8192 10 1 .4 .5 .4 .9 .5

;   start dur freq amp   rise iphs #harm
i 1 0     80  220  .549  4    .2   120
i 1 1.5   20  50   .275  3    .    .
i 1 3     60  700  .137  10   .    .
i 1 3.1   5   900  .0687 0    .    .
i 1 +     .   800  .     0    .    .
i 1 +     .   700  .     0    .    .
i 1 +     .   600  .     0    .    .
i 1 +     .   500  .     0    .    .
i 1 +     .   600  .     0    .5   80
i 1 +     .   900  .     0    .6   .
i 1 +     6   1200 .     0    .7   .
i 2 60    20  440  .0687 5
e
</CsScore>
</CsoundSynthesizer>
