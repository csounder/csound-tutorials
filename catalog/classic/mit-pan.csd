<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-pan.csd: Around the Room in Four Lines
; MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kx        line      p4, p3, p5
ky        line      p6, p3, p7
asig      oscil     10000, 440, 1
a1, a2, a3, a4 pan       asig, kx, ky, 2, 1, 0
          outs      (a1+a2)/32768, (a3+a4)/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8193 9 .25 1 0
i 1 0 1 0 1 1 1
i 1 2 1 1 1 1 0
i 1 4 1 1 0 0 0
i 1 6 1 0 0 0 1
e
</CsScore>
</CsoundSynthesizer>
