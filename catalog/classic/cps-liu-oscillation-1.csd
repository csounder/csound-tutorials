<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-liu-oscillation-1.csd: Feel My Oscillation, Part 1
; Yuan Liu. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvbsig  init      0

          instr     1                           ; my oscillation

iamp      =         ampdb(p4)
iatt      =         p6
idec1     =         p7
idec2     =         p8
irel      =         p9
isus      =         p3-(iatt+idec1+idec2+irel)
irvbgain  =         p10

khz       expseg    p5*.93, .4, p5, .2, p5*3, .1, p5*.8, isus, p5*.9, 2, p5*.7
kamp      linseg    0, iatt, iamp, idec1, iamp*.9, idec2, iamp*.9, isus, iamp*.5, irel, 0
kami      line      iamp*.15, p3, iamp*0
khzi      line      iamp*0, p3, iamp*.4
anoise    rand      100
afilt3    reson     anoise, 3000, 20
a3        oscil     khzi, 5, 3
a2        oscil     kami, 111, 1
a1        oscil     a2+a3+kamp, khz+afilt3, 1
afilt1    butterlp  a1, p11, p12
afilt2    butterlp  afilt1, p11, p12
kpan      oscil     .5, p13, 5
asigl     =         a1*(kpan+.5)*.5
asigr     =         a1*kpan*.5
          outs      (afilt2+asigl*.9*p14)/39961, (afilt2+asigr*.9*p15)/39961
garvbsig  =         garvbsig+afilt2*irvbgain
          endin

          instr     2                           ; can you feel

iamp      =         ampdb(p4)
ihz       =         p5
inoise    =         10000
iatt      =         p6
idec1     =         p7
iris      =         p8
idec2     =         p9
irel      =         p10
isus      =         p3-(iatt+idec1+iris+idec2+irel)
irvbgain  =         p11
ibwidth   =         p12

asig      randh     inoise, 2000, 2
afilt1    butterlp  asig, ihz*2, 1000
kindx     expseg    .01, iatt, .6, idec1, .4, iris, .55, idec2, .5, isus, .4, irel, .8
kamod     oscil     kindx, .08, 6
afilt2    butterlp  afilt1*kamod, ihz*2, ibwidth
kpanl     =         p13
kpanr     =         p14
          outs      (afilt2*kpanl)/39961, (afilt2*kpanr)/39961
garvbsig  =         garvbsig+afilt2*irvbgain
          endin

          instr     3

iamp      =         p4
ihz       =         p5
inoise    =         p6
iatt      =         p7
idec      =         p8
irel      =         p9
isus      =         p3-(iatt+idec+irel)
ibwidth   =         p10
irvbgain  =         p11

kenv1     expseg    .01, iatt, p4, idec, p4*.7, isus, p4*.5, irel, .01
kenv2     linseg    .05, p3*.3, 3, p3*.7, 22
kenv3     line      15000, p3, 32
asig1     rand      inoise*kenv2*.5
kmod      oscil     kenv3, kenv2, 1             ; square
kbwm1     oscil     kenv3*.2, kenv2, 3
afilt1    butterbp  asig1, kmod, kbwm1*.3
abalsig   oscil     p4, 0, 3
abal      balance   afilt1, abalsig
kpanr     line      1, p3, 0
kpanl     =         (1-kpanr)
          outs      (afilt1*kpanl*.3)/39961, (afilt1*kpanr*.3)/39961
garvbsig  =         garvbsig+abal*irvbgain
          endin

          instr     4

irvbgain  =         p7
ipanl     =         p8
ipanr     =         1-ipanl
ifreq     =         cpspch(p5)
k2        linseg    p5, p3, p6
k1        expseg    .1, p3/4, p4, p3/4, 10000, p3/4, p4, p3/4, .1
a1        oscil     k1, k2+ifreq, 7
          outs      (a1*.2*ipanl)/39961, (a1*.2*ipanr)/39961
garvbsig  =         garvbsig+a1*irvbgain
          endin

          instr     5

iamp      =         ampdb(p4)
iscale    =         iamp * .17
ifreq     =         cpspch(p5)
k1        linen     iscale, p6, p3, p7
a10       oscil     k1, ifreq * .519, 7
a9        oscil     k1, ifreq * .911, 7
a8        oscil     k1, ifreq * .79, 7
a7        oscil     k1, ifreq * .857, 7
a6        oscil     k1, ifreq * 1.38, 7
a5        oscil     k1, ifreq * 1.2, 7
a4        oscil     k1, ifreq * .893, 7
a3        oscil     k1, ifreq * .996, 7
a2        oscil     k1, ifreq * 1.0599, 7
a1        oscil     k1, ifreq * .85, 7
a1        =         a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10
kpanr     oscil     .7, .3, 3
kpanl     =         1-kpanr
          outs      (a1*kpanl)/39961, (a1*kpanr*1.8)/39961
          endin

          instr     6                           ; attension

irvbgain  =         p6
ipanr     =         p7
ipanl     =         p8
kamp1     linen     p4, p3*.01, p3, p3*.99
kdx1      linseg    4, p3*.02, 0, p3*.02, 4, p3*.96, 0
kmod1     linseg    4, p3*.02, 0, p3*.02, 12, p3*.99, 0
asig1     foscil    kamp1, p5, 1, kmod1, kdx1, 4
kamp2     linen     p4, p3*.01, p3, p3*.99
kdx2      linseg    4, p3*.02, 1, p3*.02, 4, p3*.96, 0
kmod2     linseg    3, p3*.02, 0, p3*.02, 9, p3*.99, 0
asig2     foscil    kamp2, p5*.5, 1, kmod2, kdx2, 4
amix      =         asig1*asig2
abal      balance   amix, asig1
kpanr     line      p7, p3, p8
kpanl     =         (1 - kpanr)
          outs      (abal*kpanl)/39961, (abal*kpanr)/39961
garvbsig  =         garvbsig+abal*irvbgain
          endin

          instr     10                          ; don't **** with me

iamp      =         ampdb(p4)
iatt      =         p5
idec      =         p6
irel      =         p7
isus      =         p3-(iatt+idec+irel)
ibwidth   =         p8
irvbgain  =         p9

kamp      expseg    .01, iatt, iamp*.9, idec, iamp, isus, iamp*.7, irel, .01
krmhz     line      4105.6, p3, 513.2
armd1     oscil     kamp*1.5, krmhz, 1
armd2     oscil     iamp, 111.1, 1
knohz     line      2, p3, 5000
khzm1     randi     iamp, knohz
asig      oscili    armd1*armd2, khzm1, 4
khzm2     linseg    2, p3*.5, 20000, p3*.025, 20000, p3*.05, 4000, p3*.008, 85, p3*.2, 18000, p3*.001, 55, p3*.15, 45, p3*.1, 20
afilt     butterbp  asig*10, khzm2*.5, ibwidth  ; filter1
abal1     balance   afilt, armd1
abal2     balance   abal1, armd1*.1
kpanr     oscil     1, .045, 3
kpanl     =         (1-kpanr)
          outs      (abal2*(kpanl+.5))/39961, (abal2*(kpanr+.5)*1.3)/39961
garvbsig  =         garvbsig+abal2*irvbgain
          endin

          instr     100

irvbtime  =         p4
asig      reverb    garvbsig, irvbtime
          outs      asig/39961, asig/39961
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1 .5 .3 .25 .2 .14 .125 .111
f 2 0 8192 10 1 0 0 0 .25 0 0 0 0 .111
f 3 0 8192 10 1
f 4 0 8192 10 1 0 .3 0 .2 0 .14 0 .111
f 5 0 8192 10 1 0 1  ; /3 0 1/5 0 1/7
f 6 0 8192 10 1 .06 .3 .05 0 .1 .2 0 .4 1 0 1 .98
f 7 0 8192 10 1 .593 .97 .638 .291 1.4 0 .1967 .389 0 1.222
; 1  2  3  4  5  6  7  8  9  10  11  12  13  14  15

i 1 0 30 78 80 .005 .05 2 5 .05 3600 1300 5 1 1

i 1 3 15 77 80 .005 .05 2 2 .02 2800 1500 6 0 1

i 1 6.5 15 74 80 .005 .05 2 2 .02 3000 1700 3 1 0

i 1 10 20 71 80 .005 .05 2 2 .02 3200 1300 8.1 1 1

i 2 10 75 73 500 1 .03 .05 .2 2 .2 1000 1 1

i 2 31.015 15 20 250 1 .03 .05 .2 2 .2 500 1 0

i 2 31.033 15 22 1000 1 .03 .05 .2 2 .2 200 0 1

i 2 47.071 15 53 250 1 .03 .05 .2 2 .2 500 1 0

i 2 47.063 15 53 1000 1 .03 .05 .2 2 .2 200 0 1

i 2 50.071 25 60 250 1 .03 .05 .2 2 .2 500 0 1

i 2 50.063 25 60 1500 1 .03 .05 .2 2 .2 200 1 0

i 3 22.7 7 6000 500 12200 .01 4 1 150 .03

i 4 47 1 300 10 8 .007 1

i 4 51 .5 100 9.03 8 .007 .7

i 4 52 .4 300 11.05 8 .003 .9

i 4 53 .7 220 9.11 8 .007 .3

i 4 53.7 .7 300 10.055 8 .004 .4

i 4 53.98 .2 350 10.041 8 .007 .8

i 4 54 .8 380 8.11 8 .01 0

i 4 54.1 .06 100 11.03 8 .007 .7

i 4 54.2 .1 300 10.01 8 .007 .4

i 4 54.33 .05 220 9.08 8 .005 .9

i 4 54.4 .3 200 10.05 8 .007 0

i 4 54.7 .1 150 11.105 8 .008 1

i 4 54.77 .2 300 11.097 8 .007 0

i 4 54.79 .2 350 9.042 8 .008 1

i 4 54.8 .08 380 11.11 8 .007 0

i 4 56.15 .06 100 12.03 8 .007 .7

i 4 56.02 .1 300 10.01 8 .007 .4

i 4 56.33 .05 220 9.08 8 .005 .9

i 4 56.4 .3 200 10.05 8 .007 0

i 4 59.7 .1 150 11.105 8 .008 1

i 4 59.77 .2 300 12.097 8 .007 0

i 4 59.79 .2 350 11.042 8 .008 1

i 4 59.8 .08 380 12.11 8 .007 0

i 4 62.21 .06 100 11.03 8 .005 .7

i 4 62.2 .1 300 10.01 8 .007 .4

i 4 62.33 .05 220 9.08 8 .005 .9

i 4 63.4 .3 200 10.05 8 .007 0

i 4 63.7 .1 450 11.105 8 .008 1

i 4 63.77 .2 300 11.097 8 .007 0

i 4 64.79 .2 350 9.042 8 .008 1

i 4 64.8 .08 380 11.11 8 .007 0

i 4 68.21 .06 100 11.03 8 .007 .7

i 4 68.3 .1 300 10.01 8 .007 .4

i 4 68.33 .05 220 9.08 8 .005 .9

i 4 69.4 .3 200 10.05 8 .007 0

i 4 69.7 .1 250 11.105 8 .008 1

i 4 70.77 .2 300 11.097 8 .007 0

i 4 70.79 .2 350 9.042 8 .008 1

i 4 74.8 .08 380 11.11 8 .007 0

i 4 74.82 .06 100 11.03 8 .007 .7

i 4 74.85 .1 300 10.01 8 .007 .4

i 4 74.87 .05 220 9.08 8 .005 .9

i 4 74.89 .3 200 10.05 8 .007 0

i 4 76 .4 450 11.105 8 .008 1

i 4 78.3 .2 300 11.097 8 .007 0

i 4 79.79 .2 350 9.042 8 .008 1

i 4 81.8 .08 380 11.11 8 .003 .4

i 4 81.83 .2 300 11.097 8 .007 0

i 4 81.9 .2 350 9.042 8 .008 1

i 4 81.91 .08 380 11.11 8 .007 0

i 4 83.8 .08 380 11.11 8 .007 .4

i 4 83.83 .2 300 11.097 8 .007 0

i 4 83.9 .2 350 9.042 8 .008 1

i 4 83.91 .08 380 11.11 8 .007 0

i 4 84.8 .08 380 11.11 8 .007 .4

i 4 85.83 .2 300 11.097 8 .007 0

i 4 85.9 .2 350 9.042 8 .008 1

i 4 85.91 .08 380 11.11 8 .007 0

i 4 85.95 .08 380 11.11 8 .007 0

i 4 70 8 200 10 8 .01 .7

i 4 84.5 1 500 11.8 8 .01 .1

i 5 47 1 70 5.2 .001 .3

i 5 49 1 68 5.19 .02 .2

i 5 50 1 66 5.21 .01 .2

i 5 53.2 1 63 5.4 .1 .1

i 5 71 16 80 5.2 .001 3

i 5 72 14 78 5.19 2 2

i 5 74 12 76 5.21 .01 2

i 5 77.2 10 73 5.4 1 2

i 6 5 5 5000 125 0 1 0

i 6 7 5 3600 100 .003 0 1

i 6 31 10 1000 500 .05 0 1

i 6 46.5 1 700 50 .1 1 0

i 6 85 3 4000 50 .02 1 0

i 10 86 40 90 0.01 1.5 5 200 .06

i 100 0 100 5
</CsScore>
</CsoundSynthesizer>
