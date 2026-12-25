<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-trumpet-keys.csd: Trumpet with Human Errors
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01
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
kvfac     tablei    kphs, 4, 1
kvibgate  =         kvfac*ivibwth
kport     envlpx    iportdev, iportatt, 1, iportdec, 5, 1, .01
krand     randi     irandev, ifreqrand, -1
kosc      oscil     kvibgate, ivibrate, 1
kvib      =         (krand+1)*(kosc+1)*(kport+1)

kgatemod  envlpx    imax*knote, imodatt, 1, imoddec, 3, 1.2, .01, .2
kgatefd   envlpx    iampfac, ifundatt, 1, ifunddec, 2, 1, .01
kgatefrm  envlpx    iafrmfac, ifrmatt, 1, ifrmdec, 2, 1, .01
amod      oscili    kgatemod, knote*kvib, 1
afund     oscili    kgatefd, knote*kvib+amod, 1
afrm      oscili    kgatefrm, (int(1500/knote+.5)*knote)*kvib+amod*iratio, 1
          outall    ((afund+afrm)*.458)*kgate
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 129 9 .35 1 0
f 3 0 129 9 .4 1 0
f 4 0 129 9 .25 1 0
f 5 0 129 9 .3875 1.4142 0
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
