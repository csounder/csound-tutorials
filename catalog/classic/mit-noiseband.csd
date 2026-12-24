<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-noiseband.csd: Bands of Noise
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifc       =         p5
k0        linseg    100, p3/2, 2000, p3/2, 100
k1        linen     p4, .1, p3, .2
a1        randi     k1, k0      ; k0 subs for ifr
a2        oscil     a1, ifc, 1  ; ft1 = SINE
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 1025 10 1

i 1 0    3 .854 100
i 1 3.5  . .    200
i 1 7    . .    400
i 1 10.5 . .    800
i 1 14   . .    1600
i 1 17.5 . .    3200
e
</CsScore>
</CsoundSynthesizer>
