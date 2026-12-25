<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-aurora-2.csd: Aurora A-tude 2: Echo Bells and a Pedal
; Joy Lee and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine1   ftgen     11, 0, 2068, 10, 1
gisaw     ftgen     10, 0, 4096, 7, -1, 4096, 1

garvbL    init      0
garvbR    init      0
gacombL   init      0
gacombR   init      0

          turnon    99
          turnon    100
          instr     1999  ; the end
          event_i   "e", 0, 43
          endin

          instr     2     ; melody - data controls pitch
kData     readk     "kp.txt", 7, 0.2
kpitchclass =         8 + ((kData % 12)/100)
kcps      =         cpspch( kpitchclass )

kenv      xadsr     .001, .01, .45, .41

a0        oscil     0.7, kcps+1.01, 1
a1        oscil     0.7, kcps+3.03, 1
a2        oscil     0.7, kcps+5.05, 1
a3        oscil     0.7, kcps+8.08, 1
a4        oscil     0.2, kcps*2.03, 1
a5        oscil     0.3, kcps*4.04, 1
a6        oscil     0.6, kcps*0.55, 1
a7        oscil     0.5, kcps*8.08, 1

asigL     =         (a1+a3+a4+a6)*p4
asigR     =         (a0+a2+a5+a7)*p4

          outs      (asigL*kenv)*.73, (asigR*kenv)*.73

garvbL    =         garvbL  + (asigL*0.5)
garvbR    =         garvbR  + (asigR*0.15)
gacombL   =         gacombL + (asigL*0.11)
gacombR   =         gacombR + (asigR*0.5)
          endin

          instr     5     ; Bass
ifrq      =         cpspch(p4)
idetune   =         1.01
ilpfq     =         450

kenv      adsr      3, 0.1, 0.8, 5
kampenv   adsr      8, 0, 0.6, 8
klfo      oscil     0.8, .1, 9
kamp      =         kampenv*(klfo+1)*0.3
klpev     adsr      1.5, .5, .7, 1

asig1     oscil     kamp, ifrq/idetune, 10
asig2     oscil     kamp, ifrq*idetune, 10
asig3     oscil     kamp, ifrq/2, 9
asig4     oscil     kamp, ifrq/2.005, 9
aMixL     =         (asig1 + asig3)*p5
aMixR     =         (asig2 + asig4)*p5

asigL     butlp     aMixL, ilpfq*klpev
asigR     butlp     aMixR, ilpfq*klpev

          outs      (asigL*kenv)*.73, (asigR*kenv)*.73

garvbL    =         garvbL  + (asigL*0.23)
garvbR    =         garvbR  + (asigR*0.23)
gacombL   =         gacombL + (asigL*0.23)
gacombR   =         gacombR + (asigR*0.23)
          endin

          instr     99
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL*.73, garvbR*.73
          clear     garvbL, garvbR
          endin

          instr     100
krvt      =         3.5
gacombL   comb      gacombL, krvt, 0.20
gacombR   comb      gacombR, krvt, 0.21
          outs      gacombL*.73, gacombR*.73
gacombL   =         0
gacombR   =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 43  ; stops after 43 seconds
f 1 0 1024 10 1
f 2 0 1024 10 1 0.5 0.3 0.25 0.2 0.167 0.14 0.125 .111
f 8 0 128 10 1
f 9 0 512 20 2  ; grain window function
;  Bass  intro
i 5 0  33 6.00 .45
i 5 10 30 8.08 .15
i 5 10 30 8.05 .16
i 5 10 30 8.02 .17
; Melody
i 2 12 28 .16
</CsScore>
</CsoundSynthesizer>
