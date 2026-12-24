<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-lowresx.csd: Resonant Low-Pass in Stages
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        oscili    .153, p4, 1
kenv      expseg    10, p3/2, 500, p3/2, 10
a1        lowresx   a1, kenv, p5, 4
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 11 80 0 .9

i 1 0  5 100 .5
i 1 5  5 30  .8
i 1 10 5 200 .4
</CsScore>
</CsoundSynthesizer>
