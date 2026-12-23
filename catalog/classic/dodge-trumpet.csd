<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-trumpet.csd: FM Trumpet with All the Details
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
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
ifund     =         cpspch(p4)
iafrmfac  =         1-iampfac
imax      =         2.66
iratio    =         1.8/imax
ifreqfrm  =         int(1500/ifund+.5)*ifund
ifreqmod  =         ifund
ifundatt  =         .03
ifunddec  =         .15
ifrmatt   =         .03
ifrmdec   =         .3
imodatt   =         .03
imoddec   =         .01

kphs      linen     ivibwth, ivibatt, p3, ivibdec
kvfac     tablei    kphs, 4, 1
kvibgate  =         kvfac*ivibwth
kport     envlpx    iportdev, iportatt, p3, iportdec, 5, 1, .01
krand     randi     irandev, ifreqrand, -1
kosc      oscil     kvibgate, ivibrate, 1
kvib      =         (krand+1)*(kosc+1)*(kport+1)

kgatemod  envlpx    imax*ifreqmod, imodatt, p3, imoddec, 3, 1.2, .01, .2
kgatefd   envlpx    iampfac, ifundatt, p3, ifunddec, 2, 1, .01
kgatefrm  envlpx    iafrmfac, ifrmatt, p3, ifrmdec, 2, 1, .01
amod      oscili    kgatemod, ifreqmod*kvib, 1
afund     oscili    kgatefd, ifund*kvib+amod, 1
afrm      oscili    kgatefrm, ifreqfrm*kvib+amod*iratio, 1
          outall    (afund+afrm)*p5
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 129 9 .35 1 0
f 3 0 129 9 .4 1 0
f 4 0 129 9 .25 1 0
f 5 0 129 9 .3875 1.4142 0

i 1 1    4   8.00  .61
i 1 6    .25 8.00  .153
i 1 6.25 .   8.02  .183
i 1 6.50 .   8.04  .214
i 1 6.75 .   8.05  .244
i 1 7    .   8.07  .275
i 1 7.25 .   8.09  .305
i 1 7.50 .   8.10  .336
i 1 7.75 .   9.00  .366
i 1 8    .   9.02  .397
i 1 8.25 .   9.03  .427
i 1 8.5  .   9.05  .458
i 1 8.75 .   9.07  .488
i 1 9    .   9.08  .519
i 1 9.25 .   9.10  .549
i 1 9.5  4.5 10.00 .58

e
</CsScore>
</CsoundSynthesizer>
