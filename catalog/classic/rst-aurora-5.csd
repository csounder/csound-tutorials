<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-aurora-5.csd: Aurora A-tude 5: Grain Melody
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
          instr     1999  ; the end
          event_i   "e", 0, 39
          endin

          instr     3
kdens     line      600, p3, 100
kaoff     line      0, p3, .1
kgdur     line      .4, p3, .01
imaxgdur  =         .5

kData     readk     "kp.txt", 7, 4
kpitchclass =         8 +  ((kData % 12)/100)
kcps      =         cpspch( kpitchclass )

a1        grain     .01, kcps + 0.0, kdens*1.1, kaoff, 0, kgdur*1, 8, 9, imaxgdur, 0.0
a2        grain     .03, kcps + 2.5, kdens*0.3, kaoff, 0, kgdur*2, 8, 9, imaxgdur, 0.0
a3        grain     .03, kcps - 1.7, kdens*0.6, kaoff, 0, kgdur*4, 8, 9, imaxgdur, 0.0

aSigL     =         (a1+a2)
aSigR     =         (a1+a3)
          outs      aSigL*.13, aSigR*.13

garvbL    =         garvbL  + (aSigL*0.3)
garvbR    =         garvbR  + (aSigR*0.3)
gacombL   =         gacombL + (aSigL*0.2)
gacombR   =         gacombR + (aSigR*0.2)
          endin

          instr     6     ; Percussion Noise
asig1     pluck     0.04, 33+rnd(10), 0.1, 0, 1
asig2     pluck     0.04, 1000+rnd(99), 10, 0, 1
asig3     pluck     0.04, 55+rnd(23), 1, 0, 1

aSig      =         (asig1 + asig2 + asig3)

kpan      linseg    0, p3/2, 1, p3/2, 0
kleft     =         sqrt(1-kpan)
kright    =         sqrt(kpan)

kenv      xadsr     0.01, 0.1, 0.65, 3

kres      line      100, p3, 5000
kres1     line      5000, p3, 100

kbw       line      1000, p3, 10

asigL     reson     aSig, kres, kbw
asigR     reson     aSig, kres1, kbw

          outs      (asigL*kleft*kenv)*.13, (asigR*kright*kenv)*.13

garvbL    =         garvbL  + (asigL*0.05)
garvbR    =         garvbR  + (asigR*0.25)
gacombL   =         gacombL + (asigL*0.22)
gacombR   =         gacombR + (asigR*0.32)
          endin

          instr     99
garvbL, garvbR reverbsc  garvbL, garvbR, 0.85, 10000
          outs      garvbL*.13, garvbR*.13
          clear     garvbL, garvbR
          endin

          instr     100
krvt      =         3.5
gacombL   comb      gacombL, krvt, 0.12
gacombR   comb      gacombR, krvt, 0.13
          outs      gacombL*.13, gacombR*.13
          clear     gacombL, gacombR
          endin
</CsInstruments>
<CsScore>
i 1999 0 39  ; stops after 39 seconds
f 1 0 1024 10 1
f 2 0 1024 10 1 0.5 0.3 0.25 0.2 0.167 0.14 0.125 .111
f 8 0 1024 10 1
f 9 0 512 20 2

i 3 0 36

i 6 10 5
i 6 25 7
</CsScore>
</CsoundSynthesizer>
