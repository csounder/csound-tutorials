<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-aurora-3.csd: Aurora A-tude 3: Windy Grains
; Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbL    init      0
garvbR    init      0
gacombL   init      0
gacombR   init      0

gisine1   ftgen     11, 0, 2068, 10, 1
gisaw     ftgen     10, 0, 4096, 7, -1, 4096, 1

          turnon    99
          turnon    100
          instr     1999          ; the end
          event_i   "e", 0, 49
          endin

          instr     3
imaxgdur  =         .5
kdens     line      60, p3, 1000  ; 600 - 100
kaoff     line      0, p3, .51    ; 0 - 0.1
kgdur     line      .4, p3, .01   ; 0.4 - 0.01

kData     readk     "kp.txt", 7, 0.5
kpitchclass =         8 +  ((kData % 12)/100)
kcps      =         cpspch( kpitchclass )

ksw       jitter    20, 4, 100

a1        grain     0.71, kcps, kdens    + ksw, kaoff, 10 + ksw, kgdur, 8, 9, imaxgdur, 0.0
a2        grain     0.68, kcps, kdens*4  + ksw, kaoff, 51 + ksw, 0.93, 8, 9, imaxgdur, 0.0
a3        grain     0.25, kcps, kdens*5  + ksw, kaoff, 1500 + ksw, 1.82, 8, 9, imaxgdur, 0.0
a4        grain     0.21, kcps, kdens*9  + ksw, kaoff, 1700 + ksw, 2.72, 8, 9, imaxgdur, 0.0
a5        grain     0.05, kcps, kdens*32 + ksw, kaoff, 4000 + ksw, 200.01, 8, 9, imaxgdur, 0.0

asigL     =         (a1 + a3 + a5)*0.12
asigR     =         (a2 + a4 + a5)*0.12

kenv      adsr      1.5, 0.1, 0.6, 1.5
          outs      (asigL*kenv)*.095, (asigR*kenv)*.095

garvbL    =         garvbL +(asigL*0.2)
garvbR    =         garvbR +(asigR*0.2)
gacombL   =         gacombL +(asigL*0.3)
gacombR   =         gacombR +(asigR*0.3)
          endin

          instr     5
ifrq      =         cpspch(p4)
idetune   =         1.03
kampenv   adsr      8, .1, 0.6, 8
klfo      oscil     0.8, .1, 9
kamp      =         kampenv*(klfo+1)*0.3
asig1     oscil     kamp, ifrq/idetune, 10
asig2     oscil     kamp, ifrq*idetune, 10
asig3     oscil     kamp, ifrq/2, 9
asig4     oscil     kamp*0.2, ifrq/2.005, 9
asigL     =         (asig1 + asig3)*0.63
asigR     =         (asig2 + asig4)*0.63
ilpfq     =         1250
klpev     adsr      2, .05, .7, 1
asigL     butlp     asigL, ilpfq*klpev
asigR     butlp     asigR, ilpfq*klpev
kenv      xadsr     3, 0.1, 0.8, 5
          outs      (asigL*kenv)*.095, (asigR*kenv)*.095
garvbL    =         garvbL  + (asigL*0.43)
garvbR    =         garvbR  + (asigR*0.73)
gacombL   =         gacombL + (asigL*0.63)
gacombR   =         gacombR + (asigR*0.33)
          endin

          instr     99
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL*.095, garvbR*.095
          clear     garvbL, garvbR
          endin

          instr     100
krvt      =         6.25
gacombL   comb      gacombL, krvt*2.3, 1.2
gacombR   comb      gacombR, krvt*1.0, 4.3
          outs      gacombL*.095, gacombR*.095
          clear     gacombL, gacombR
          endin
</CsInstruments>
<CsScore>
i 1999 0 49  ; stops after 49 seconds
f 1 0 1024 10 1
f 2 0 1024 10 1 0.5 0.3 0.25 0.2 0.167 0.14 0.125 .111
f 8 0 128 10 1
f 9 0 512 20 2  ; grain window
================Bass intro
i 5 0  36 5.06
i 5 10 36 5.09  ; 1st data value
; Granular choral melody
i 3 0 36
</CsScore>
</CsoundSynthesizer>
