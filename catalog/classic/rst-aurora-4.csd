<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-aurora-4.csd: Aurora A-tude 4: Watery Grains
; Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbL    init      0
garvbR    init      0
gacombL   init      0
gacombR   init      0

gidata    ftgen     0, 0, 8192, -23, "test1.txt"

          turnon    99
          turnon    100
          instr     1999         ; the end
          event_i   "e", 0, 49
          endin

          instr     3

kmetro    init      0.5

ktrig     metro     kmetro

kin1, kin2, kin3, kin4, kin5, kin6, kin7, kin8, kin9 init      0
kindex    init      0
          if ktrig > 0 then
kin1      table     kindex, gidata
kin2      table     kindex+1, gidata
kin3      table     kindex+2, gidata
kin4      table     kindex+3, gidata
kin5      table     kindex+4, gidata
kin6      table     kindex+5, gidata
kin7      table     kindex+6, gidata
kin8      table     kindex+7, gidata
kin9      table     kindex+8, gidata
kindex    +=        9
          endif

kj5       jitter    10, 4, 8
kj6       jitter    2, 4, 8
kdens6    =         kin1*0.01    ; sunspot number
kgdur9    =         kin8*0.0005  ; magnetic field change

a1        grain     p4, p5+kj5, p6+kdens6, p7, p8, p9+kgdur9, p10, p11, p12

          outs      (a1*0.4)*2.8, (a1*0.4)*2.8

garvbL    =         garvbL  + (a1*0.3)
garvbR    =         garvbR  + (a1*0.4)
gacombL   =         gacombL + (a1*0.3)
gacombR   =         gacombR + (a1*0.2)

          endin

          instr     99
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL*2.8, garvbR*2.8
          clear     garvbL, garvbR
          endin

          instr     100
krvt      =         3.5
gacombL   comb      gacombL, krvt, 0.2
gacombR   comb      gacombR, krvt, 0.3
          outs      gacombL*2.8, gacombR*2.8
          clear     gacombL, gacombR
          endin
</CsInstruments>
<CsScore>
i 1999 0 49  ; stops after 49 seconds
f 1 0 16384 10 1
f 3 0 4097 20 2 1

;              4.amp 5.frq  6.dns 7.amff  8.foff  9.gdrr  10.gfn  11.wfn  12.mgdur
i 3 10 36 0.1 800 8 0 10000 0.101 1 3 1  ; shimmery water like
i 3 20 20 0.1 200 5 0 10000 0.005 1 3 1  ; water like

i 3 0 5 0.25 5000 10 0 3000 0.05 1 3 1
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
i 3 + . .    <    <  0 <    .    . . .
</CsScore>
</CsoundSynthesizer>
