<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-triangle.csd: Three Triangles
; Beth Leibowitz. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; OSCIL WITH A TRIANGLE WAVE AS F1

          instr     1
k1        linen     .214, .4, p3, .5
a1        oscil     k1, cpspch(p4), 1
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
; TRIANGLE WAVE AS F1
; TO BE FED TO OSCIL

f 1 0 256 7 0 64 1 128 -1 64 0
i 1 0 3 8.00
i 1 0 3 8.04
i 1 3 3 8.09
e
</CsScore>
</CsoundSynthesizer>
