<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-trumpet.csd: Chowning's Trumpet as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWTrumpet, a, kki

gitemp2   ftgen     0, 0, 129, 9, .35, 1, 0
gitemp3   ftgen     0, 0, 129, 9, .4, 1, 0
gitemp4   ftgen     0, 0, 129, 9, .25, 1, 0
gitemp5   ftgen     0, 0, 129, 9, .3875, 1.4142, 0

kamp, knote, ifunc xin

kgate     linenr    kamp/2, 0, .2, .01
irandev   =         .007
ifreqrand =         125
ivibatt   =         .6
ivibdec   =         .2
ivibwth   =         .007
ivibrate  =         7
iportdev  =         .03
iportatt  =         .06
iportdec  =         .01
iampfac   =         .833
iafrmfac  =         1-iampfac
imax      =         2.66
iratio    =         1.8/imax
ifundatt  =         .03
ifunddec  =         .15
ifrmatt   =         .03
ifrmdec   =         .3
imodatt   =         .03
imoddec   =         .01

kphs      linen     ivibwth, ivibatt, 1, ivibdec
kvfac     table     kphs, gitemp4, ifunc
kvibgate  =         kvfac*ivibwth
kport     envlpx    iportdev, iportatt, 1, iportdec, gitemp5, 1, .01
krand     randi     irandev, ifreqrand, -1
kosc      oscil     kvibgate, ivibrate, ifunc
kvib      =         (krand+1)*(kosc+1)*(kport+1)

kgatemod  envlpx    imax*knote, imodatt, 1, imoddec, gitemp3, 1.2, .01, .2
kgatefd   envlpx    iampfac, ifundatt, 1, ifunddec, gitemp2, 1, .01
kgatefrm  envlpx    iafrmfac, ifrmatt, 1, ifrmdec, gitemp2, 1, .01
amod      oscil     kgatemod, knote*kvib, ifunc
afund     oscil     kgatefd, knote*kvib+amod, ifunc
afrm      oscil     kgatefrm, (int(1500/knote+.5)*knote)*kvib+amod*iratio, ifunc
          xout      afund+afrm*kgate
          endop

          instr     1

iampmidi  =         10000*p5/127
ifreq     =         cpsmidinn(p4)

a1        CHOWTrumpet iampmidi, ifreq, 1

          outs      a1/2521, a1/2521

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
