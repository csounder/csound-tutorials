<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-resonx.csd: Resonator in Four Stages
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        oscili    .916, p4, 1
kenv      expseg    p4, p3/2, 11000, p3/2, p4
a1        resonx    a1, kenv, 400, 4, 1
          outall    a1*2
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 11 80 0 .9

i 1 0  5 100
i 1 5  5 80
i 1 10 5 440
</CsScore>
</CsoundSynthesizer>
