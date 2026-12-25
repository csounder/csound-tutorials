<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-english-horn-3.csd: English Horn 3: Running Notes
; Magda Klapper. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; orkiestra3

; mmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm

giseed    =         .5
giwtsin   =         1

gaout1    init      0
gaout2    init      0
gaout3    init      0
gaout4    init      0
gapiccolo init      0
gaflute   init      0
gaoboe    init      0
gaenglhorn init      0
gaclarinet init      0
gabassclar init      0
gabassoon init      0
gacontbass init      0
gasaxophone init      0

; mmmmmmmmmmmmmmmmmmmmmmmmmmmmmm

          instr     13  ; E N G L I S H H O R N

; INITIAL VARIABLES

idur      =         p3
iampscale =         p4
ifreq     =         p5
ivibdepth =         abs(ifreq*p6/100)
iattack   =         p7*(1.1-.2*giseed)
giseed    =         frac(giseed*105.947)
idecay    =         p8*(1.1-.2*giseed)
giseed    =         frac(giseed*105.947)
ifiltcut  tablei    p9, 2

iattack   =         (iattack < 6/kr ? 6/kr : iattack)
idecay    =         (idecay < 6/kr ? 6/kr : idecay)
isustain  =         p3-(iattack+idecay)
p3        =         (isustain < 5/kr ? iattack+idecay+5/kr : p3)
isustain  =         (isustain < 5/kr ? 5/kr : isustain)
iatt      =         iattack/6
isus      =         isustain/4
idec      =         idecay/6
iphase    =         giseed
giseed    =         frac(giseed*105.947)
iglisamp1 =         p10
iglisfn1  =         p11
iglisamp2 =         p12
iglisfn2  =         p13
ifactor   =         p14
iilosc    =         p15
ibezglob  =         p16
ipan      =         p17

; VIBRATO BLOCK

kvibdepth linseg    .1, .8*p3, 1, .2*p3, .7
kvibdepth =         kvibdepth+ivibdepth
kvibdepthr randi     .1*kvibdepth, 5, giseed
giseed    =         frac(giseed*105.947)
kvibdepth =         kvibdepth+kvibdepthr
ivibr1    =         giseed
giseed    =         frac(giseed*105.947)
ivibr2    =         giseed
giseed    =         frac(giseed*105.947)

          if p6 < 0 goto vibrato1
kvibrate  linseg    2.5+ivibr1, p3, 4.5+ivibr2
          goto vibrato2
vibrato1:
ivibr3    =         giseed
giseed    =         frac(giseed*105.947)
kvibrate  linseg    3.5+ivibr1, .1, 4.5+ivibr2, p3-.1, 2.5+ivibr3
vibrato2:
kvibrater randi     .1*kvibrate, 5, giseed
giseed    =         frac(giseed*105.947)
kvibrate  =         kvibrate+kvibrater
kvib      oscil     kvibdepth, kvibrate, giwtsin

ifdev1    =         -.005*giseed
giseed    =         frac(giseed*105.947)
ifdev2    =         .005*giseed
giseed    =         frac(giseed*105.947)
ifdev3    =         -.005*giseed
giseed    =         frac(giseed*105.947)
ifdev4    =         .007*giseed
giseed    =         frac(giseed*105.947)
kfreqr    linseg    ifdev1, iattack, ifdev2, isustain, ifdev3, idecay, ifdev4
kglis1    oscil     iglisamp1, 1/p3, iglisfn1
kglis2    oscil     iglisamp2, 1/p3, iglisfn2

kfreq     =         ifreq*(1+kfreqr)+kvib+ kglis1*kglis2

          if ifreq < 240.145 goto range1
          if ifreq < 337.9 goto range2
          if ifreq < 480.29 goto range3
          if ifreq < 675.8 goto range4
          goto range5

range1:
; kamp1 linseg 0 , iatt/6, 0.004, iatt/6, 0.013, iatt/6, 0, iatt/6, -0.032, iatt/6, 0, iatt/6, 0.163, isus/4, 1.107, isus/4, 1.111, isus/4, 1.128, isus/4, 1.086, idec/6, 1.001, idec/6, 0.911, idec/6, 0.694, idec/6, 0.116, idec/6, 0.029, idec/6, 0
; kamp2 linseg 0 , iatt/6, 0.082, iatt/6, 0.389, iatt/6, 1, iatt/6, 0.916, iatt/6, 0, iatt/6, -1.2, isus/4, -2.168, isus/4, -2.412, isus/4, -1.834, isus/4, -2.083, idec/6, -1.743, idec/6, -0.952, idec/6, -0.048, idec/6, -0.02, idec/6, -0.005, idec/6, 0
; kamp3 linseg 0 , iatt/6, -0.011, iatt/6, -0.017, iatt/6, 0, iatt/6, 0.392, iatt/6, 1, iatt/6, 1.407, isus/4, 0.432, isus/4, 0.611, isus/4, 0.47, isus/4, 0.415, idec/6, 0.306, idec/6, 0.316, idec/6, 0.244, idec/6, 0.35, idec/6, 0.107, idec/6, 0
iwt1      =         50
iwt2      =         51
iwt3      =         52
inorm     =         19538.9

range2:
kamp1     linseg    0, iatt/6, 0, iatt/6, 0.013, iatt/6, 0.004, iatt/6, 0, iatt/6, 0.018, iatt/6, 0.255, isus/4, \
                      0.933, isus/4, 0.991, isus/4, 1.007, isus/4, 1.017, idec/6, 1.013, idec/6, 1.01, idec/6, 0.851, \
                      idec/6, 0.574, idec/6, 0.233, idec/6, 0
kamp2     linseg    0, iatt/6, 0, iatt/6, 0.06, iatt/6, 0.553, iatt/6, 1.5, iatt/6, 2.427, iatt/6, 2.389, isus/4, \
                      0.214, isus/4, 0.072, isus/4, 0.078, isus/4, 0.066, idec/6, -0.066, idec/6, -0.084, idec/6, \
                      -0.125, idec/6, -0.224, idec/6, -0.31, idec/6, 0
kamp3     linseg    0, iatt/6, 1, iatt/6, 2.38, iatt/6, 0.107, iatt/6, 0, iatt/6, -2.187, iatt/6, -0.8, isus/4, 0.261, \
                      isus/4, 1.59, isus/4, 0.294, isus/4, -1.268, idec/6, 0.485, idec/6, 0.764, idec/6, 0.666, \
                      idec/6, 2.08, idec/6, 2.4, idec/6, 0
iwt1      =         53
iwt2      =         54
iwt3      =         55
inorm     =         8397.55
          goto end

range3:
kamp1     linseg    0, iatt/6, 0.038, iatt/6, 0.049, iatt/6, 0.443, iatt/6, 0.786, iatt/6, 1.089, iatt/6, 1.004, \
                      isus/4, 1.408, isus/4, 1.537, isus/4, 1.727, isus/4, 1.304, idec/6, 1.048, idec/6, 0.534, \
                      idec/6, 0, idec/6, -0.074, idec/6, 0.013, idec/6, 0
kamp2     linseg    0, iatt/6, -0.571, iatt/6, 4.673, iatt/6, 18.341, iatt/6, 14.954, iatt/6, 11.111, iatt/6, 4.215, \
                      isus/4, -25.506, isus/4, -23.944, isus/4, -21.342, isus/4, -16.457, idec/6, -13.365, idec/6, \
                      -7.754, idec/6, 0, idec/6, 7.672, idec/6, 5.533, idec/6, 0
kamp3     linseg    0, iatt/6, 0.006, iatt/6, 0.058, iatt/6, -0.602, iatt/6, -0.375, iatt/6, -0.619, iatt/6, -0.178, \
                      isus/4, 0.698, isus/4, 0.336, isus/4, -0.206, isus/4, 0.193, idec/6, 0.36, idec/6, 0.757, \
                      idec/6, 1, idec/6, 0.489, idec/6, 0.007, idec/6, 0
iwt1      =         56
iwt2      =         57
iwt3      =         58
inorm     =         30031.7
          goto end

range4:
kamp1     linseg    0, iatt/6, 0.014, iatt/6, 0, iatt/6, 0, iatt/6, -0.082, iatt/6, 0, iatt/6, 0.288, isus/4, 1.031, \
                      isus/4, 1.215, isus/4, 1.309, isus/4, 1.065, idec/6, 0.734, idec/6, 0.302, idec/6, 0.079, \
                      idec/6, 0.024, idec/6, 0.003, idec/6, 0
kamp2     linseg    0, iatt/6, 0.081, iatt/6, 0.306, iatt/6, 1, iatt/6, 0.916, iatt/6, 0, iatt/6, -1.764, isus/4, \
                      -1.004, isus/4, -0.441, isus/4, -0.727, isus/4, -0.248, idec/6, -0.15, idec/6, 0.006, idec/6, \
                      0.027, idec/6, 0.008, idec/6, 0.001, idec/6, 0
kamp3     linseg    0, iatt/6, -0.019, iatt/6, 0.014, iatt/6, 0, iatt/6, 0.452, iatt/6, 1, iatt/6, 1.243, isus/4, \
                      0.284, isus/4, -0.013, isus/4, -0.051, isus/4, -0.146, idec/6, -0.102, idec/6, -0.061, idec/6, \
                      -0.022, idec/6, -0.002, idec/6, 0.001, idec/6, 0
iwt1      =         59
iwt2      =         60
iwt3      =         61
inorm     =         18974
          goto end

range5:
kamp1     linseg    0, iatt/6, 0, iatt/6, 0.007, iatt/6, 0.015, iatt/6, 0, iatt/6, 0.217, iatt/6, 0.521, isus/4, \
                      1.228, isus/4, 1.168, isus/4, 0.956, isus/4, 1.142, idec/6, 1.083, idec/6, 1.073, idec/6, 0.796, \
                      idec/6, 0.323, idec/6, 0.039, idec/6, 0
kamp2     linseg    0, iatt/6, 0, iatt/6, 0.166, iatt/6, 0.384, iatt/6, 1, iatt/6, 1.337, iatt/6, 1.132, isus/4, \
                      -0.663, isus/4, -0.606, isus/4, 0.093, isus/4, -0.563, idec/6, -0.533, idec/6, -0.922, idec/6, \
                      -0.723, idec/6, -0.036, idec/6, 0.253, idec/6, 0
kamp3     linseg    0, iatt/6, 1, iatt/6, 0.172, iatt/6, -0.461, iatt/6, 0, iatt/6, -1.502, iatt/6, -0.767, isus/4, \
                      0.814, isus/4, 3.545, isus/4, 7.278, isus/4, 3.399, idec/6, 1.418, idec/6, 1.083, idec/6, 0.435, \
                      idec/6, -1.13, idec/6, -0.64, idec/6, 0
iwt1      =         62
iwt2      =         63
iwt3      =         64
inorm     =         15836
          goto end

end:
kampr1    randi     .02*kamp3, 10, giseed
giseed    =         frac(giseed*105.947)
kamp1     =         kamp1+kampr1
kampr2    randi     .02*kamp2, 10, giseed
giseed    =         frac(giseed*105.947)
kamp2     =         kamp2+kampr2
kampr3    randi     .02*kamp3, 10, giseed
giseed    =         frac(giseed*105.947)
kamp3     =         kamp3+kampr3

awt1      oscil     kamp1, kfreq, iwt1, iphase
awt2      oscil     kamp2, kfreq, iwt2, iphase
awt3      oscil     kamp3, kfreq, iwt3, iphase
asig      =         awt1+awt2+awt3
asig      =         asig*(iampscale/inorm)
kcut      linseg    0, iattack, ifiltcut, isustain, ifiltcut, idecay, 0
afilt     tone      asig, kcut
asig      balance   afilt, asig

ka        linseg    1, idur-ifactor, 1, ifactor/2, 0, ifactor/2, 0
asig      =         asig*ka

          if (iilosc<0) goto koniec
          outs      (ipan*asig)/1311, ((1-ipan)*asig)/1311
          if (ibezglob == 0) goto kon
koniec:
iilosc    =         (iilosc < 0 ? (-1)*iilosc : iilosc)
gaenglhorn =         iilosc*asig
kon:

          endin         ; E N G L I S H H O R N

; mmmmmmmmmmmmmmmmmmmmmmmmmmmmmm

          instr     27  ; REVERB I , instr 28 - REVERB II

idur      =         p3
irevtime  =         p4
ichngtime =         p5
ireverb   =         p6
ireverb   =         (ireverb > .5 ? .5 : ireverb)
iring     =         0
iring     =         (irevtime >= ichngtime ? irevtime : iring)
iring     =         (ichngtime > irevtime ? ichngtime : iring)
p3        =         p3 + iring
ipan      =         p7
iglobal   =         p8

          if (iglobal == 1) goto out1
          if (iglobal == 2) goto out2
          if (iglobal == 3) goto out3
          if (iglobal == 4) goto out4
          if (iglobal == 10) goto piccolo
          if (iglobal == 11) goto flute
          if (iglobal == 12) goto oboe
          if (iglobal == 13) goto englhorn
          if (iglobal == 14) goto clarinet
          if (iglobal==15) goto bassclar
          if (iglobal == 16) goto bassoon
          if (iglobal == 17) goto contbass
          if (iglobal == 18) goto saxophone
out1:
agout     =         gaout1
          goto cont
out2:
agout     =         gaout2
          goto cont
out3:
agout     =         gaout3
          goto cont
out4:
agout     =         gaout4
          goto cont
piccolo:
agout     =         gapiccolo
          goto cont
flute:
agout     =         gaflute
          goto cont
oboe:
agout     =         gaoboe
          goto cont
englhorn:
agout     =         gaenglhorn
          goto cont
clarinet:
agout     =         gaclarinet
          goto cont
bassclar:
agout     =         gabassclar
          goto cont
bassoon:
agout     =         gabassoon
          goto cont
contbass:
agout     =         gacontbass
          goto cont
saxophone:
agout     =         gasaxophone
          goto cont

cont:
krevtime  linseg    irevtime, idur, irevtime, iring, ichngtime
arev      reverb    agout, krevtime
kamp      linseg    1, idur, 1, iring-0.1, 0
arev      =         kamp*arev
          outs      (ipan*ireverb*arev)/1311, ((1-ipan)*ireverb*arev)/1311

          endin
</CsInstruments>
<CsScore>
; wavetables for all instruments
f 1 0 256 10 1
f 2 0 16 -2 20480 40 80 160 320 640 1280 2560 5120 10240 15360

f 4 0 256 7 1 256 1
f 5 0 256 7 1 230 1 2 0 24 0

; wavetables for the english horn
f 50 0 4097 -10 1235 3537 490 3837 5678 3127 689 259 540 246 250 206 93 22 59 55 197 15 192 135 71
    27 31 135 73 83 10 53 66 32
f 51 0 4097 -10 243 607 145 66 94 25 28 62 29 18 13 22 35 18
f 52 0 4097 -10 349 2098 725 425 2909 685 145 190 84 46 24 51 53 23 3 87 121 31 48 53 39
f 53 0 4097 -10 1235 3537 490 1937 2578 427 289 259 240 236 20 32
f 54 0 4097 -10 246 700 322 597 34
f 55 0 4097 -10 99 56 11 6
f 56 0 4097 -10 5888 11257 5672 804 540 122 133 345 339 207 40 52
f 57 0 4097 -10 99 56 11 6
f 58 0 4097 -10 2420 3244 517 428 222 45 38
f 59 0 4097 -10 3376 9148 4514 386 87
f 60 0 4097 -10 1064 272 113 92 71
f 61 0 4097 -10 3263 5744 1181 96 30
f 62 0 4097 -10 6042 8404 1272 130
f 63 0 4097 -10 2759 137 219 48
f 64 0 4097 -10 324 46 57 11
f 3 0 256 7 0 46 0 2 1 26 1 2 0 18 0 2 1 34 1 2 0 22 0 2 1 42 1 2 0 38 0 2 1 14 1 2 0

; P1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15 p16 p17
; ENGLISH HORN

i 13 11.475 .12  1200 369.799 .45 .05 .05 9 0 1 0 1 .1 .9 1 .5
i 13 11.77  .12  1000 369.799 .   .   .   . . . . . .  .  . .35
i 13 11.895 .12  .    415.04  .   .   .   . . . . . .  .  . .55
i 13 12.09  .12  1200 369.799 .   .   .   . . . . . .  .  . .7
i 13 12.185 .12  1000 465.816 .   .   .   . . . . . .  .  . .35
i 13 12.31  .12  .    369.799 .   .   .   . . . . . .  .  . .5
i 13 12.525 .12  1200 369.799 .   .   .   . . . . . .  .  . .35
i 13 12.605 .12  1000 415.04  .   .   .   . . . . . .  .  . .25
i 13 12.8   .12  .    522.785 .   .   .   . . . . . .  .  . .3
i 13 12.995 .12  1200 586.722 .   .   .   . . . . . .  .  . .4
i 13 13.11  .12  1000 522.785 .   .   .   . . . . . .  .  . .75
i 13 13.255 .12  .    465.816 .   .   .   . . . . . .  .  . .6
i 13 13.39  .12  1200 415.04  .   .   .   . . . . . .  .  . .45
i 13 13.515 .12  1000 522.785 .   .   .   . . . . . .  .  . .65
i 13 13.73  .12  .    465.816 .   .   .   . . . . . .  .  . .5
i 13 13.9   .12  1200 415.04  .   .   .   . . . . . .  .  . .3
i 13 13.98  .12  1000 465.816 .   .   .   . . . . . .  .  . .75
i 13 14.165 .12  .    369.799 .   .   .   . . . . . .  .  . .55
i 13 14.25  .12  1200 465.816 .   .   .   . . . . . .  .  . .4
i 13 14.42  .12  1000 522.785 .   .   .   . . . . . .  .  . .25
i 13 14.635 .12  .    415.04  .   .   .   . . . . . .  .  . .3
i 13 14.725 .12  1200 369.799 .   .   .   . . . . . .  .  . .65
i 13 14.92  .12  1000 369.799 .   .   .   . . . . . .  .  . .45
i 13 15.045 .12  .    369.799 .   .   .   . . . . . .  .  . .4
i 13 15.24  .12  1200 369.799 .   .   .   . . . . . .  .  . .7
i 13 15.335 .12  1500 415.04  .   .   .   . . . . . .  .  . .45
i 13 15.46  .12  .    415.04  .   .   .   . . . . . .  .  . .25
i 13 15.675 .12  .    415.04  .   .   .   . . . . . .  .  . .6
i 27 11.0   7    2    4       .6  .5  13
i 13 15.755 .105 1000 369.799 .45 .05 .05 9 0 1 0 1 .1 .9 1 .5
i 13 15.95  .13  .    415.04  .   .   .   . . . . . .  .  . .35
i 13 16.145 .12  1200 465.816 .   .   .   . . . . . .  .  . .25
i 13 16.26  .115 1000 415.04  .   .   .   . . . . . .  .  . .55
i 13 16.405 .11  .    522.785 .   .   .   . . . . . .  .  . .75
i 13 16.54  .115 1200 415.04  .   .   .   . . . . . .  .  . .45
i 13 16.665 .125 1000 369.799 .   .   .   . . . . . .  .  . .25
i 13 16.88  .13  .    522.785 .   .   .   . . . . . .  .  . .65
i 13 17.05  .125 1200 586.722 .   .   .   . . . . . .  .  . .35
i 13 17.13  .11  1000 658.5   .   .   .   . . . . . .  .  . .6
i 13 17.315 .12  .    586.722 .   .   .   . . . . . .  .  . .5
i 13 17.4   .115 1200 522.785 .   .   .   . . . . . .  .  . .7
i 13 17.57  .11  1000 465.816 .   .   .   . . . . . .  .  . .4
i 13 17.785 .13  .    586.722 .   .   .   . . . . . .  .  . .3
i 13 17.875 .125 1200 522.785 .   .   .   . . . . . .  .  . .5
i 13 18.07  .1   1000 465.816 .   .   .   . . . . . .  .  . .7
i 13 18.195 .12  .    522.785 .   .   .   . . . . . .  .  . .45
i 13 18.39  .13  1200 415.04  .   .   .   . . . . . .  .  . .3
i 13 18.485 .105 1000 522.785 .   .   .   . . . . . .  .  . .55
i 13 18.61  .12  .    586.722 .   .   .   . . . . . .  .  . .4
i 13 18.825 .11  1200 465.816 .   .   .   . . . . . .  .  . .65
i 13 18.905 .115 1000 369.799 .   .   .   . . . . . .  .  . .65
i 13 19.1   .1   .    369.799 .   .   .   . . . . . .  .  . .75
i 13 19.295 .125 1200 369.799 .   .   .   . . . . . .  .  . .25
i 13 19.41  .105 1000 415.04  .   .   .   . . . . . .  .  . .5
i 13 19.555 .105 .    465.816 .   .   .   . . . . . .  .  . .6
i 13 19.99  .2   800  465.816 .   .   .   . . . . . .  .  . .75
i 13 20.165 .2   800  465.816 .   .   .   . . . . . .  .  . .55
i 13 20.45  .2   800  465.816 .   .   .   . . . . . .  .  . .6

i 27 0      7    2    4       .6  .5  13
i 13 .755   .105 1000 522.785 .45 .05 .05 9 0 1 0 1 .1 .9 1 .5
i 13 .95    .13  .    522.785 .   .   .   . . . . . .  .  . .4
i 13 1.145  .12  1200 522.785 .   .   .   . . . . . .  .  . .6
i 13 1.26   .115 1000 522.785 .   .   .   . . . . . .  .  . .45
i 13 1.405  .11  .    415.04  .   .   .   . . . . . .  .  . .75
i 13 1.54   .115 1200 369.799 .   .   .   . . . . . .  .  . .35
i 13 1.665  .125 1000 369.799 .   .   .   . . . . . .  .  . .65
i 13 1.88   .13  .    369.799 .   .   .   . . . . . .  .  . .55
i 13 2.05   .125 1200 522.785 .   .   .   . . . . . .  .  . .4
i 13 2.13   .11  1000 658.5   .   .   .   . . . . . .  .  . .5
i 13 2.315  .12  .    586.722 .   .   .   . . . . . .  .  . .45
i 13 2.4    .115 1200 415.04  .   .   .   . . . . . .  .  . .6
i 13 2.57   .11  1000 586.722 .   .   .   . . . . . .  .  . .7
i 13 2.785  .13  .    522.785 .   .   .   . . . . . .  .  . .35
i 13 2.875  .125 1200 586.722 .   .   .   . . . . . .  .  . .5
i 13 3.07   .1   1000 658.5   .   .   .   . . . . . .  .  . .3
i 13 3.195  .12  .    522.785 .   .   .   . . . . . .  .  . .25
i 13 3.39   .13  1200 586.722 .   .   .   . . . . . .  .  . .75
i 13 3.485  .105 1000 658.5   .   .   .   . . . . . .  .  . .3
i 13 3.61   .12  .    739.06  .   .   .   . . . . . .  .  . .4
i 13 3.825  .11  1200 658.5   .   .   .   . . . . . .  .  . .65
i 13 3.905  .115 1000 522.785 .   .   .   . . . . . .  .  . .5
i 13 4.1    .1   .    369.799 .   .   .   . . . . . .  .  . .25
i 13 4.295  .125 1200 415.04  .   .   .   . . . . . .  .  . .55
i 13 4.41   .105 1000 586.722 .   .   .   . . . . . .  .  . .45
i 13 4.555  .105 .    415.04  .   .   .   . . . . . .  .  . .55
i 13 4.99   .2   800  522.785 .   .   .   . . . . . .  .  . .35
i 13 5.165  .2   800  415.04  .   .   .   . . . . . .  .  . .7
i 13 5.45   .2   800  369.799 .   .   .   . . . . . .  .  . .3
i 13 6.475  .12  1200 415.04  .45 .05 .05 9 0 1 0 1 .1 .9 1 .5
i 13 6.77   .12  1000 415.04  .   .   .   . . . . . .  .  . .7
i 13 6.895  .12  .    415.04  .   .   .   . . . . . .  .  . .25
i 13 7.09   .12  1200 369.799 .   .   .   . . . . . .  .  . .35
i 13 7.185  .12  1000 369.799 .   .   .   . . . . . .  .  . .45
i 13 7.31   .12  .    369.799 .   .   .   . . . . . .  .  . .75
i 13 7.525  .12  1200 369.799 .   .   .   . . . . . .  .  . .65
i 13 7.605  .12  1000 415.04  .   .   .   . . . . . .  .  . .7
i 13 7.8    .12  .    586.722 .   .   .   . . . . . .  .  . .7
i 13 7.995  .12  1200 522.785 .   .   .   . . . . . .  .  . .55
i 13 8.11   .12  1000 369.799 .   .   .   . . . . . .  .  . .3
i 13 8.255  .12  .    522.785 .   .   .   . . . . . .  .  . .4
i 13 8.39   .12  1200 415.04  .   .   .   . . . . . .  .  . .6
i 13 8.515  .12  1000 522.785 .   .   .   . . . . . .  .  . .75
i 13 8.73   .12  .    586.722 .   .   .   . . . . . .  .  . .3
i 13 8.9    .12  1200 415.04  .   .   .   . . . . . .  .  . .5
i 13 8.98   .12  1000 522.785 .   .   .   . . . . . .  .  . .6
i 13 9.165  .12  .    586.722 .   .   .   . . . . . .  .  . .65
i 13 9.25   .12  1200 658.5   .   .   .   . . . . . .  .  . .75
i 13 9.42   .12  1000 586.722 .   .   .   . . . . . .  .  . .45
i 13 9.635  .12  .    415.04  .   .   .   . . . . . .  .  . .35
i 13 9.725  .12  1200 369.799 .   .   .   . . . . . .  .  . .6
i 13 9.92   .12  1000 369.799 .   .   .   . . . . . .  .  . .5
i 13 10.045 .12  .    522.785 .   .   .   . . . . . .  .  . .4
i 13 10.24  .12  1200 369.799 .   .   .   . . . . . .  .  . .25
i 13 10.335 .12  1200 415.04  .   .   .   . . . . . .  .  . .5
i 13 10.46  .12  .    369.799 .   .   .   . . . . . .  .  . .65
i 13 10.675 .12  .    369.799 .   .   .   . . . . . .  .  . .55

e
</CsScore>
</CsoundSynthesizer>
