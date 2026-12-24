<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-bll.csd: Risset's Bell with Eleven Phasors
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ilev1     =         p4
ilev2     =         p4*.67
ilev3     =         p4
ilev4     =         p4*1.8
ilev5     =         p4*2.67
ilev6     =         p4*1.67
ilev7     =         p4*1.46
ilev8     =         p4*1.33
ilev9     =         p4*1.33
ilev10    =         p4
ilev11    =         p4*1.33

id        =         120
id1       =         id
id2       =         id*.9
id3       =         id*.65
id4       =         id*.55
id5       =         id*.325
id6       =         id*.35
id7       =         id*.25
id8       =         id*.2
id9       =         id*.15
id10      =         id*.1
id11      =         id*.075

ir1       =         p5*.56
ir2       =         p5*.56+1
ir3       =         p5*.92
ir4       =         p5*.92+1.7
ir5       =         p5*1.19
ir6       =         p5*1.7
ir7       =         p5*2.0
ir8       =         p5*2.74
ir9       =         p5*3.0
ir10      =         p5*3.76
ir11      =         p5*4.07

asum      =         0
osc1:
          timout    id1, 999, osc2
k1        phasor    1/id1
kenv      table     k1, 3, 1
kamp1     table     k1, 2, 1
a1        oscil     kamp1*ilev1*kenv, ir1, 1
asum      =         a1
osc2:
          timout    id2, 999, osc3
k2        phasor    1/id2
kenv      table     k2, 3, 1
kamp2     table     k2, 2, 1
a2        oscil     kamp2*ilev2*kenv, ir2, 1
asum      =         asum+a2
osc3:
          timout    id3, 999, osc4
k3        phasor    1/id3
kenv      table     k3, 3, 1
kamp3     table     k3, 2, 1
a3        oscil     kamp3*ilev3*kenv, ir3, 1
asum      =         asum+a3
osc4:
          timout    id4, 999, osc5
k4        phasor    1/id4
kenv      table     k4, 3, 1
kamp4     table     k4, 2, 1
a4        oscil     kamp4*ilev4*kenv, ir4, 1
asum      =         asum+a4
osc5:
          timout    id5, 999, osc6
k5        phasor    1/id5
kenv      table     k5, 3, 1
kamp5     table     k5, 2, 1
a5        oscil     kamp5*ilev5*kenv, ir5, 1
asum      =         asum+a5
osc6:
          timout    id6, 999, osc7
k6        phasor    1/id6
kenv      table     k6, 3, 1
kamp6     table     k6, 2, 1
a6        oscil     kamp6*ilev6*kenv, ir6, 1
asum      =         asum+a6
osc7:
          timout    id7, 999, osc8
k7        phasor    1/id7
kenv      table     k7, 3, 1
kamp7     table     k7, 2, 1
a7        oscil     kamp7*ilev7*kenv, ir7, 1
asum      =         asum+a7
osc8:
          timout    id8, 999, osc9
k8        phasor    1/id8
kenv      table     k8, 3, 1
kamp8     table     k8, 2, 1
a8        oscil     kamp8*ilev8*kenv, ir8, 1
asum      =         asum+a8
osc9:
          timout    id9, 999, osc10
k9        phasor    1/id9
kenv      table     k9, 3, 1
kamp9     table     k9, 2, 1
a9        oscil     kamp9*ilev9*kenv, ir9, 1
asum      =         asum+a9
osc10:
          timout    id10, 999, osc11
k10       phasor    1/id10
kenv      table     k10, 3, 1
kamp10    table     k10, 2, 1
a10       oscil     kamp10*ilev10*kenv, ir10, 1
asum      =         asum+a10
osc11:
          timout    id11, 999, end
k11       phasor    1/id11
kenv      table     k11, 3, 1
kamp11    table     k11, 2, 1
a11       oscil     kamp11*ilev11*kenv, ir11, 1
asum      =         asum+a11
end:
          outall    asum/11

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1
f 2 0 1025 5 1 1025 .0001
f 3 0 1025 7 1 700 1 200 .6 100 .2 25 0
i 1 0 20 .854 220
e
</CsScore>
</CsoundSynthesizer>
