<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-filtex.csd: Which Filter Sweep?
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        oscil     .0256, 440, 1
; a1  rand  20000
keg       linseg    0, 1, 1100, 1, 0

a2        tone      a1, keg
a3        reson     a2, keg, 10

          outall    a3/100

          endin

          instr     2

a1        oscil     .0256, 440, 1
; a1  rand  20000
keg       linseg    0, 1, 1100, 1, 0, 1, 0

a2        butterlp  a1, keg
a3        butterbp  a2, keg, 10

          outall    a3*5

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 7 -1 24 1 1000 -1

i 1 0 3
i 2 4 3
</CsScore>
</CsoundSynthesizer>
