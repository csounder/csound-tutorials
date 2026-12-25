<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-three-studies-1.csd: Three Studies with Delay Lines, No. 1
; Thorkell Atlason. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Three studies with delay lines#1
; by Thorkell Atlason

giv1      init      .5
giv2      init      .5
giv3      init      .5
giv4      init      .5
giv5      init      .5
giv6      init      .5
giv7      init      .5
giv8      init      .5
gkFl      init      .5
gkFr      init      .5
gkRl      init      .5
gkRr      init      .5

garvb     init      0
gadsig    init      0
gifn      init      0
gifn1     init      0

gitim     init      0

          instr     101

itim      =         p3

is1       =         p4
is2       =         p5
is3       =         p6
is4       =         p7

is5       =         p8
is6       =         p9
is7       =         p10
is8       =         p11

next:
giv1      =         giv1*is1*(1-giv1)
giv2      =         giv2*is2*(1-giv2)
giv3      =         giv3*is3*(1-giv3)
giv4      =         giv4*is4*(1-giv4)

giv5      =         giv5*is5*(1-giv5)
giv6      =         giv6*is6*(1-giv6)
giv7      =         giv7*is7*(1-giv7)
giv8      =         giv8*is8*(1-giv8)

          timout    0, itim/1000, label

          reinit    next

label:

          rireturn

          endin

          instr     102

itim      =         p3

giFl      =         i(gkFl)
giFr      =         i(gkFr)
giRl      =         i(gkRl)
giRr      =         i(gkRr)

is5       =         p4
is6       =         p5
is7       =         p6
is8       =         p7

next:

giFl      =         giFl*is5*(1-giFl)
giFr      =         giFr*is6*(1-giFr)
giRl      =         giRl*is7*(1-giRl)
giRr      =         giRr*is8*(1-giRr)

          timout    0, itim/1000, label

          reinit    next

label:

          rireturn

          endin

          instr     1
top:

iamp      =         exp(giv1)*p4

imix      =         p18

kbpf      =         1000
ioc1      =         giv2*p5
ioc2      =         giv3*p6
ioc3      =         giv4*p7

ifdbk     =         .8
idltim    =         giv5
iconst    =         p19

alp       init      0
abp       init      0
ain       init      0
adel      init      0
aosc      init      0

          if p13 == 1 goto time2
          goto time1
time2:
itim      =         p3/p14
time1:

          if p13 == 2 goto kaos
          goto nokaos
kaos:
itim      =         giv6*p14
nokaos:

gitim     =         itim

kpan      line      giFl, itim, giFr

kmpfac    linseg    0, .08, 1, itim-.08, .01

ktrem     linseg    giv1*5, itim/2, giv7*5, itim/2, giv8*5

iround    =         giv1*10

inm       =         round(iround)

          if (iround < 1) then
inm       =         1

          endif

adtm      delayr    2

          if p10 == 1 goto atm1
          goto noatm1
atm1:
atime     linseg    1.2, itim/5, 1, itim/5, .8, itim/5, .5, itim/5, .3, itim/5, .1

ampfac    =         1/atime
noatm1:

          if p10 == 2 goto atm2
          goto noatm2
atm2:
atime     linseg    giv1, itim/4, .09, itim/4, giv7, itim/4, .02, itim/4, giv8
ampfac    =         1/atime*.5
noatm2:

          if p10 == 3 goto atm3
          goto noatm3
atm3:
atime     =         .05*giv1+.03     ; *2

ampfac    =         1/atime*.3

noatm3:

          if p10 == 4 goto atm4
          goto noatm4
atm4:
atime     linseg    .1, itim/2, .1, itim/2, .1
ampfac    =         1/atime*.5
noatm4:

          if p10 == 5 goto atm5
          goto noatm5
atm5:
atime     linseg    1, itim/2, giv7, itim/2, 1
ampfac    =         1/atime          ; *.5
noatm5:

          if p10 == 6 goto atm6
          goto noatm6
atm6:
; atime  linseg .1,itim/7,.3,itim/7,.5,itim/7,.8,itim/7,1.1,itim/7,1.4,itim/7,1.6,itim/7,1.9
atime     linseg    .1, itim*.1, .3, itim*.2, .5, itim*.1, .8, itim*.2, 1.1, itim*.1, 1.4, itim*.2, 1.6, itim*.1, 1.9

ampfac    =         1/atime*.5
noatm6:

          if p10 == 7 goto atm7
          goto noatm7
atm7:
atime     linseg    .1, itim/3, giv1, itim/3, giv2, itim/3, .01
ampfac    =         1/atime*.5
noatm7:

          if p10 == 8 goto atm8
          goto noatm8
atm8:
atime     =         0.5
ampfac    =         1/atime*.8
noatm8:

          if p10 == 9 goto atm9
          goto noatm9
atm9:

atime     oscil     .5, itim/2, inm
ampfac    =         1

noatm9:

          if p9 == 1 goto bpgliss
          goto nobpgliss
bpgliss:

igl       =         exp(giv1)*1000
igl2      =         giv1*1000

kbpf      linseg    igl, itim, igl2
nobpgliss:

abuzz     init      0
adel2     init      0

arnd      rand      iamp/2
abtp      butterbp  arnd, kbpf, 100  ; kbpq
abp       rezzy     abtp, kbpf, 100

adel      deltapi   atime

alp       butterlp  adel+alp+abp, p8

adel2     delay     alp+adel2*ifdbk, idltim
aosc      oscil     adel2, ioc1, 1

abuzz     buzz      alp, ioc2, 1, 1

abl       balance   abuzz+aosc, arnd*kmpfac

          if p16 == 1 goto ringmod
          goto nringmod

ringmod:

irm       =         ioc3
aring     oscil     abl+abp, irm, 1

nringmod:

          if p16 == 2 goto vib
          goto nvib

vib:

aring     oscil     abl+abp, ktrem, 1

nvib:
          if p16 == 3 goto norm
          goto nnorm

norm:
aring     =         abl

nnorm:

          if p11 == 1 goto env1
          goto nenv1
env1:
aenv      linseg    0, itim*.01, giv1, itim*.33, 1, itim*.33, .3, itim*.33, 0
nenv1:

          if p11 == 2 goto env2
          goto nenv2
env2:
aenv      linseg    0, itim/3, giv3, itim/3, giv4, itim/3, 0
nenv2:

          if p11 == 3 goto env3
          goto nenv3
env3:
aenv      oscil     1, 1/itim, p12
nenv3:

asig      =         (aring*aenv)*imix

          delayw    asig

          if p15 == 1 goto onrvb
          goto offrvb

onrvb:
garvb     =         garvb+asig*.05

offrvb:

          if p17 == 1 goto dly_on
          goto dly_off

dly_on:

gadsig    =         gadsig+asig*.1

dly_off:

kindx1    init      0.5
kindx2    init      0.5

kindx1    line      giFl, itim/2, giFr
kindx2    line      giRl, itim/2, giRr

          timout    0, itim, contin
          reinit    top
contin:

          rireturn
asig      linen     asig, .01, p3, .02

; a1,a2,a3,a4 pan asig, kindx1, kindx2, 16, 1, 0 ; sent in a circle (f2=1st quad sin)

; outq a1, a2, a3, a4

          outs      (asig*ampfac)*(kpan), (asig*ampfac)*(1-kpan)
; outs asig*kpan,asig*(1-kpan)

          endin

          instr     20

krvrbt    =         p4

alp       butlp     garvb/2, 1000

ahp       buthp     alp, 150

ar        multitap  garvb/2, .11, 1, .17, .7, .23, .5, .31, .3
al        multitap  garvb/2, .07, 1, .11, .7, .19, .5, .27, .3

a1        comb      ahp, p4, .02971
a2        comb      ahp, p4, .03719
a3        comb      ahp, p4, .04111
a4        comb      ahp, p4, .04373
a5        comb      ahp, p4, .04583
a6        comb      ahp, p4, .04679
a7        comb      ahp, p4, .04793
a8        comb      ahp, p4, .04877
a9        comb      ahp, p4, .04933
a10       comb      ahp, p4, .05021

acombsum  =         a1+a2+a3+a4+a5+a6+a7+a8+a9+a10

ap1l      alpass    acombsum, .8971, .04003
ap2l      alpass    ap1l, .5701, .02719
ap3l      alpass    ap2l, .3511, .01709
ap4l      alpass    ap3l, .2753, .00719
ap5l      alpass    ap4l, .1997, .00617

ap1r      alpass    acombsum, .8971, .04007
ap2r      alpass    ap1r, .5701, .02803
ap3r      alpass    ap2r, .3511, .01823
ap4r      alpass    ap3r, .2753, .00821
ap5r      alpass    ap4r, .1997, .00743

garvb     =         0

          outs      ap5l, ap5r
; outq ap5l,ap5r,ap5l,ap5r
          endin

          instr     14

idur      =         p3

itiml     =         p4
ifdbkl    =         p5
itimr     =         p6
ifdbkr    =         p7

adell     init      0
adelr     init      0

aamp      linseg    0, .002, 1, idur-.004, 1, .002, 0

adell     delay     gadsig + adell*ifdbkl, itiml
adelr     delay     gadsig + adelr*ifdbkr, itimr

gadsig    =         0

          outs      adell*aamp, adelr*aamp
; outq adell*aamp, adelr*aamp ,adell*aamp, adelr*aamp
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

f 2 0 4096 8 0 2532 1 1564 0

f 3 0 4097 -5 0.00001 2532 1 1564 0.000001

f 4 0 4096 -7 0 969 .3 598 .5 967 1 968 .3 594 0

f 5 0 4097 -8 0 2048 1 2048 0

f 6 0 4097 -7 0 1257 0.2 792 1 682 0.3 683 0.1 683 0

f 7 0 4096 -7 0 41 1 4055 0

f 8 0 4096 -8 0 1365 1 1365 .3 1366 0

f 9 0 1024 10 1 0 .5 0 .25 0 .125 0

f 10 0 4096 7 1 4096 0

f 11 0 8192 7 0 1365 .5 1366 1 1365 .3 1366 0 2730 0

f 12 0 4096 7 0 41 .8 4014 .95 41 0

f 13 0 8192 7 0 41 .8 5514 .95 41 0 2596 0

f 14 0 8192 7 0 2730 0 2731 1 2731 0

f 15 0 4097 7 0 1000 0 41 .8 3000 .95 96 .0

f 16 0 8193 9 .25 1 0

f 17 0 4096 7 0 1024 0 64 .3 2048 .5 512 .0

; i  s d  amp  ioc1  ioc2  ioc3  idlt  itim  env2  env3

i 101 0  20 3.924 3.23  3.2  3.46 3.97 3.12  3.95 3.96
i 101 20 20 3.924 3.923 3.92 3.46 3.97 3.912 3.95 3.96
i 101 40 20 3.924 3.23  3.2  3.46 3.97 3.12  3.95 3.96

i 102 0 60 3.94 3.93 3.92 3.95

i 20 0 60 2.1

; i  s d  d-L fd d-R  f
i 14 0 60 .5  .2 0.55 .2

t 0 35  ; 30 60

; 1 2  3  4  5  6  7  8  9  10  11 12 13  14 15 16 17  18 19  20
; i s d  amp  bpf  bpq  os2  lp    gliss atm env ifn st/ka it rvb rm d/nd mix ic    rezQ
i 1 1 17 .385 1200 1000 2417 10000 2     3   1   2   2     3  1   3  2    .2  1.667 1300
e
i 1 6.213  12     .385 1200 1000 2531 10000 2 3 1 1 2 4   1 2 2 .3 1.5   1300
i 1 8.107  12.850 .385 1200 1000 2437 10000 2 9 3 8 2 6   1 3 2 .3 1.25  1300
i 1 10.957 8.5    .385 1200 1000 2411 10000 2 9 3 7 2 3.5 1 2 1 .3 1.8   1300
i 1 12.771 17.5   .385 1200 1000 2477 10000 2 9 3 8 2 2.5 1 3 2 .3 1.667 1300
i 1 18     15     .385 1200 1000 2309 10000 2 3 1 2 2 4   1 3 2 .3 1.778 1300
i 1 22.595 2.371  .385 1200 1000 2579 10000 2 9 3 8 2 1   1 2 2 .3 1.125 1300
i 1 23.966 4.185  .385 1200 1000 2549 10000 2 9 3 3 2 1   1 3 2 .3 1.667 1300
i 1 26     2.608  .385 1200 1000 2357 10000 2 9 3 7 2 1   1 3 2 .3 1.33  1300
i 1 28.151 3      .385 1200 1000 2297 10000 2 9 3 6 1 1   1 1 2 .3 1.875 1300
i 1 31     9      .385 1200 1000 1223 10000 2 9 3 2 1 1   1 3 2 .3 1.667 1300

e
</CsScore>
</CsoundSynthesizer>
