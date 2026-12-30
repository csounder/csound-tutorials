<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-ikenberry-stone.csd: Stone
; Andrew Ikenberry. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaverb    init      0

; sine
          instr     1

idur      =         p3
iamp      =         p4
ifrq      =         p5
ifun      =         p6
iatk      =         p7
irel      =         p8
iverbsend =         p9
kenv      linen     iamp, iatk, idur, irel
asig      oscil     kenv, ifrq, ifun
          outs      asig, asig
gaverb    =         gaverb+asig*iverbsend
          endin

; saw
          instr     2

idur      =         p3
ifrq      =         p5
iamp      =         p4
ifun      =         p6
iatk      =         p7
irel      =         p8
ifc       =         p9
ifc2      =         p10
iverbsend =         p11
kenv      linen     iamp, iatk, idur, irel
kfc       linseg    ifc, idur/2, ifc2, idur/2, ifc
asig1     vco2      kenv, ifrq
afilt1    moogladder asig1, kfc, .2
          outs      afilt1, afilt1
gaverb    =         gaverb+afilt1*iverbsend
          endin

; FM
          instr     3

idur      =         p3
ifrq      =         p5
iamp      =         p4
ifun      =         p6
iatk      =         p7
irel      =         p8
icar      =         p9
imod      =         p10
index     =         p11
ifc       =         p12
ifc2      =         p13
iverbsend =         p14
kenv      linen     iamp, iatk, idur, irel
kfc       linseg    ifc, idur/2, ifc2, idur/2, ifc
asig1     foscil    kenv, ifrq, icar, imod, index, ifun
afilt1    moogladder asig1, kfc, .4
          outs      afilt1, afilt1
gaverb    =         gaverb+afilt1*iverbsend
          endin

; Granular
          instr     4

idur      =         p3
ifrq      =         p5
iamp      =         p4
ifun      =         p6
iatk      =         p7
irel      =         p8
iverbsend =         p9
idensity  =         p10
kenv      linen     iamp, iatk, idur, irel
asig      grain     kenv, ifrq, idensity, .0003, 100, .03, 1, 2, .1
          outs      asig, asig
gaverb    =         gaverb+asig*iverbsend
          endin

; Reverb
          instr     10
averbL, averbR reverbsc  gaverb, gaverb, .9, 12000
          outs      averbL, averbR
gaverb    =         0
          endin
</CsInstruments>
<CsScore>
; a 0 0 90

f 1 0 4096 10 1

f 2 0 1024 -20 1

; Reverb
i 10 0 110

; instr strt dur amp frq fun atk rel verb

i 1 0 100 .458 40 1 .3 .3 .8

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 3 30 .214 80 1 10 5 400 700 .6

i 2 15 20 .183 360 1 10 5 100 500 .6
i 2 15 20 .183 720 1 10 5 100 500 .6

i 2 25 20 .214 80 1 10 5 400 500 .7

; instr strt dur amp frq fun atk rel car mod inde fc1 fc2 verb

i 3 8 15 .214 120 1 8 3 1 3 3 400 700 .3

i 3 15 15 .214 360 1 3 3 1 3 3 400 600 .3

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 33 10 .104 360 1 1 2 400 1300 .5

i 2 33 10 .104 400 1 1 2 500 1300 .5

; instr strt dur amp   freq fun atk rel verb density
i 4     34   10  .0488 360  1   2   3   0    17

i 4 34 10 .0488 720 1 2 3 0 17

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 35 30 .214 80 1 10 5 400 700 .6

; instr strt dur amp freq fun atk rel car mod index fc1 fc2 verb

i 3 37 30 .0916 100 1 4 3 1 3 10 300 800 0

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 51 5 .0854 360 1 1 2 400 1300 .5

i 2 51 5 .0854 400 1 1 2 500 1300 .5

; instr strt dur amp   freq fun atk rel verb density
i 4     51   5   .0427 720  1   1   1   0.6  40

i 4 51 5 .0427 360 1 1 1 0.6 40

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 53 20 .061 80 1 4 5 400 1000 .6

i 2 53 20 .061 100 1 3 5 400 1000 .6

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 60 10 .061 460 1 1 2 400 1300 .5

i 2 60 10 .061 500 1 1 2 500 1300 .5

; instr strt dur amp   freq fun atk rel verb density
i 4     60   10  .0366 460  1   3   3   0.2  16

i 4 60 10 .0366 820 1 3 3 0.2 16

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 63 30 .0916 80 1 10 5 400 1500 .6

i 2 63 30 .0916 100 1 10 5 400 1500 .7

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 70 30 .214 80 1 10 5 400 700 .6

; instr strt dur amp frq fun atk rel fc1 fc2 verb

i 2 73 10 .061 360 1 3 1 400 1500 .8

i 2 73 10 .061 360 1 3 1 400 1500 .8
</CsScore>
</CsoundSynthesizer>
