<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-risset-collection.csd: Risset Collection
; Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasig1    init      0
gasig2    init      0

gifn      ftgen     1, 0, 16384, 10, 1

; Risset collection

          opcode    RissBell, a, iki

gisine    ftgen     0, 0, 32768, -9, -2, 1, 1, 1, 1, 1, 1
; f2 0 513 5 1024 512 1
; gisine  ftgen 0 , 0 , 513 ,5, 1024, 512, 1

iamp, kfqc, ifunc xin

idur      =         iamp
; kamp  = klevel/11  ; scale iamp to the number of oscillators
ilevel    =         iamp/11
kae1      expon     ilevel, idur, ifunc
kae2      expon     (ilevel* .67), (idur*.9  ), ifunc
kae3      expon     ilevel, (idur*.65 ), ifunc
kae4      expon     (ilevel*1.8 ), (idur*.55 ), ifunc
kae5      expon     (ilevel*2.67), (idur*.325), ifunc
kae6      expon     (ilevel*1.67), (idur*.35 ), ifunc
kae7      expon     (ilevel*1.46), (idur*.25 ), ifunc
kae8      expon     (ilevel*1.33), (idur*.2  ), ifunc
kae9      expon     (ilevel*1.33), (idur*.15 ), ifunc
kae10     expon     ilevel, (idur*.1  ), ifunc
kae11     expon     (ilevel*1.33), (idur*.075), ifunc

a1        poscil    kae1, (kfqc* .56), gisine
a2        poscil    kae2, (kfqc* .56+1), gisine
a3        poscil    kae3, (kfqc* .92), gisine
a4        poscil    kae4, (kfqc* .92+1.7), gisine
a5        poscil    kae5, (kfqc*1.19), gisine
a6        poscil    kae6, (kfqc*1.7 ), gisine
a7        poscil    kae7, (kfqc*2   ), gisine
a8        poscil    kae8, (kfqc*2.74), gisine
a9        poscil    kae9, (kfqc*3   ), gisine
a10       poscil    kae10, (kfqc*3.76), gisine
a11       poscil    kae11, (kfqc*4.07), gisine

aout      =         (a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11)*.5

          xout      aout  ; write output

          endop

          opcode    RissClar, a, kk

gisine1   ftgen     0, 0, 512, 7, -1, 200, -.5, 112, .5, 200, 1
gisine3   ftgen     0, 0, 512, 9, 1, 1, 0

kveloc, knote xin

; setksmps 10
kgate     linenr    kveloc, 0, .2, .01
a1        linen     255, .085, .75, 100
a1        poscil    a1, knote, gisine3
a1        table     a1+256, gisine1
          xout      a1*kgate
          endop
          opcode    RissDrum, a, kk

gitemp1   ftgen     0, 0, 512, 9, 1, 1, 0
gitemp2   ftgen     0, 0, 512, 5, 4096, 512, 1
gitemp3   ftgen     0, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0
gitemp4   ftgen     0, 0, 512, 9, 1, 1, 0
gitemp5   ftgen     0, 0, 512, 5, 256, 512, 1

kveloc, knote xin

; setksmps 10

kgate     linenr    kveloc/2, 0, .2, .01
i1        =         6000*.3
i2        =         500*.1
i3        =         1
i4        =         6000*.8
i5        =         500
a1        randi     6000, 4000
a1        poscil    a1, i3, gitemp2
a1        poscil    a1, 3000, gitemp1
a2        poscil    i1, i3, gitemp2
a2        poscil    a2, knote*.01, gitemp3
a3        poscil    i4, i3, gitemp5
a3        poscil    a3, knote, gitemp4
aout      =         (a1+a2+a3)*.0001
          xout      aout*kgate

          endop
          opcode    RissHarmon, a, kk
gisine    ftgen     0, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7

kveloc, knote xin

; setksmps 10

kgate     linenr    kveloc, 1, 2, .01
i1        =         .03
i2        =         2*.03
i3        =         3*.03
i4        =         4*.03
ampenv    linenr    9, .01, 1, .01
a1        oscili    ampenv, knote, gisine
a2        oscili    ampenv, knote+i1, gisine
a3        oscili    ampenv, knote+i2, gisine
a4        oscili    ampenv, knote+i3, gisine
a5        oscili    ampenv, knote+i4, gisine
a6        oscili    ampenv, knote-i1, gisine
a7        oscili    ampenv, knote-i2, gisine
a8        oscili    ampenv, knote-i3, gisine
a9        oscili    ampenv, knote-i4, gisine
aout      =         ((a1+a2+a3+a4+a5+a6+a7+a8+a9)*kgate)*.05
          xout      aout
          endop
          opcode    RissFlute, a, kk

gitemp1   ftgen     0, 0, 512, 9, 1, .26, 0
gitemp2   ftgen     0, 0, 512, 10, 1, .4, .2, .1, .1, .05

kamp, kfreq xin

; setksmps 10

k1        randi     (kamp*.01), 5
k1        =         k1 + kamp
k2        poscil    k1, 1/.24, gitemp1
k2        =         k2 + .74
a1        oscili    k2, kfreq, gitemp2

          xout      a1
          endop

          instr     1

ifunc     =         1
ienv      =         2
ilevel    =         ampdb(p4)

kamp      poscil    ilevel, 1/p3, ienv

ifreq     =         p5

ktrig     =         p6
          if ktrig = 1 then
a1        RissBell  i(kamp), ifreq, ifunc
          elseif ktrig = 2 then
a1        RissClar  ilevel, ifreq
          elseif ktrig = 3 then
a1        RissDrum  ilevel, ifreq
          elseif ktrig = 4 then
a1        RissHarmon ilevel, ifreq
          elseif ktrig = 5 then
a1        RissFlute ilevel, ifreq
          endif

aout      clip      a1, 0, ampdb(90)

ipan      random    0, 1
aL, aR    pan2      aout, ipan

          outs      aL/99297, aR/99297

          vincr     gasig1, aL
          vincr     gasig2, aR

          endin

          instr     2     ; reverb

aL, aR    reverbsc  gasig1, gasig2, .8, 12000, sr, 0.5, 1

          outs      aL/99297, aR/99297

          clear     gasig1
          clear     gasig2

          endin
</CsInstruments>
<CsScore>
; score written for this library
f 2 0 4096 5 .001 40 1 4056 .001
i 1 0    4   76 220    1
i 1 1.2  1.4 70 440    5
i 1 2    1   70 220    2
i 1 2.8  0.6 70 100    3
i 1 3.6  1   70 330    5
i 1 4.4  0.5 70 150    3
i 1 5.2  4   76 330    1
i 1 6.4  1.4 70 495    5
i 1 7.2  1   70 330    2
i 1 8    0.6 70 100    3
i 1 8.8  1   70 330    5
i 1 9.6  0.5 70 150    3
i 1 10.4 4   76 440    1
i 1 11.6 1.4 70 550    5
i 1 12.4 1   70 275    2
i 1 13.2 0.6 70 100    3
i 1 14   1   70 330    5
i 1 14.8 0.5 70 150    3
i 1 15.6 4   76 550    1
i 1 16.8 1.4 70 660    5
i 1 17.6 1   70 220    2
i 1 18.4 0.6 70 100    3
i 1 19.2 1   70 330    5
i 1 20   0.5 70 150    3
i 1 20.8 4   76 660    1
i 1 22   1.4 70 586.52 5
i 1 22.8 1   70 330    2
i 1 23.6 0.6 70 100    3
i 1 24.4 1   70 330    5
i 1 25.2 0.5 70 150    3
i 2 0    31
e
</CsScore>
</CsoundSynthesizer>
