<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mathews-bank.csd: Tune Pink Noise to Two Chords
; Topher Saunders. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Six resonant filters morph between two chords
; www.tophersaunders.com/wp
gipitchtable ftgen     44, 0, -6, -2, 60, 65, 70, 75, 80, 85
gimorph1  ftgen     4, 0, -6, -2, 60, 65, 70, 75, 80, 85
gimorph2  ftgen     5, 0, -6, -2, 60, 64, 67, 71, 74, 79
giftfn    ftgen     9, 0, 2, -2, gimorph1, gimorph2
          instr     1
ain       pinkish   .8
kftndx    line      0, p3, 1
          ftmorf    kftndx, giftfn, gipitchtable

kcf1      table     0, gipitchtable
a1        reson     ain, cpsmidinn(kcf1), 15
kcf2      table     1, gipitchtable
a2        reson     ain, cpsmidinn(kcf2), 15
kcf3      table     2, gipitchtable
a3        reson     ain, cpsmidinn(kcf3), 15
kcf4      table     3, gipitchtable
a4        reson     ain, cpsmidinn(kcf4), 15
kcf5      table     4, gipitchtable
a5        reson     ain, cpsmidinn(kcf5), 15
kcf6      table     5, gipitchtable
a6        reson     ain, cpsmidinn(kcf6), 15
ares      =         a1+a2+a3+a4+a5+a6
asig      balance   ares, ain
asig      dcblock2  asig
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
