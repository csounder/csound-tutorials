<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-turnon.csd: An Instrument That Turns Itself On
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0

          turnon    99

          instr     1
a1        oscil     p4, p5, p6
          outall    a1
ga1       =         ga1 + (a1 * .2)
          endin

          instr     99
a1        reverb    ga1, 5
          outall    a1
ga1       =         0
          endin
</CsInstruments>
<CsScore>
f 0 30
f 1 0 4096 10 1 1 1 1 1 1 1

i 1 0 .2 .488  100  1
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  <     >    .
i . + .  .0977 1000 .
</CsScore>
</CsoundSynthesizer>
