<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-harmandsub.csd: Over and Under
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gihar     =         1
gisub     =         1

          instr     1
ihar      =         gihar
gihar     =         ihar+1
a1        oscil     .854, p5*ihar, 1
          outall    a1
          endin

          instr     2
isub      =         gisub
gisub     =         isub+1
a1        oscil     .854, p5*(1/isub), 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1 0 .125 0 40
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 2 2 .125 0 840
i 2 +
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
i 2
e
</CsScore>
</CsoundSynthesizer>
