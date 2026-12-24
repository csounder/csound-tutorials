<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-click-switch.csd: Which Side Is It?
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gktap     init      0
gktap2    init      0

          instr     2
kenv      expon     1, p3, 0.00001
a1        oscil     .458*kenv, 440, 1
a2        oscil     0, 2200, 1
gktap     lfo       1, 2, 3
          if gktap2=0 kgoto out1
          if gktap2=1 kgoto out2
out1:
          outs      a1, a2
out2:
          outs      a2, a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1

i 2 0 8

e
</CsScore>
</CsoundSynthesizer>
