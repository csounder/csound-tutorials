<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-trapped-midi-1.csd: Trapped in Convert for Keyboard: The Opening
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ip5       =         cpsmidinn(p4)
ifreq     =         ip5 + (ip5 * .0001)

gkamp     init      0.787402  ; controller 21, 0 to 1
kp8       init      4.14961   ; controller 22, 1 to 5
kp9       init      0.911598  ; controller 23, .999 to .888

kvibfrq   init      5.96063   ; controller 24, 1 to 22

kvibdep   init      2.95276   ; controller 25, 0 to 5

kdur      init      6.31496   ; controller 26, 1 to 10

kglis     linseg    1, i(kp8), 1, 10 - i(kp8), i(kp9)

k1        line      0, 10, 5
k2        oscil     k1*kvibdep, kvibfrq, 1
k3        linseg    0, 10 * .7, .378, 10 * .3, 0
a1        oscil     k3, (ifreq + k2) * kglis, 1

k4        linseg    0, 10 * .6, 6, 10 * .4, 0
k5        oscil     k4*kvibdep, kvibfrq * .9, 1, 1.4
k6        linseg    0, 10 * .9, .378, 10 * .1, 0
a3        oscil     k6, ((ifreq + .009) + k5) * kglis, 9, .2

k10       linseg    1, 10 * .99, 3.1, 10 * .01, 3.1
k11       oscil     k10*kvibdep, kvibfrq * .97, 1, .6
k12       linseg    .001, 10 * .8, .378, 10 * .2, .001
a7        oscil     k12, ((ifreq + .005) + k11) * kglis, 11, .5

k13       linseg    1, 10 * .4, 3, 10 * .6, .02
k14       oscil     k13*kvibdep, kvibfrq * .99, 1, .4
k15       linseg    .001, 10 * .5, .378, 10 * .1, .378 *.6, 10 * .2, .378 * .97, 10 * .2, .001
a9        oscil     k15, ((ifreq + .003) + k14) * kglis, 12, .8

kmgate    madsr     .6, .6, .8, 3.3

          outs      (a1 + a3) * kmgate * gkamp, (a7 + a9) * kmgate * gkamp
          endin
</CsInstruments>
<CsScore>
; TRAPPED IN CONVERT
; Richard Boulanger
; i1: p6=amp,p7=vibrat,p8=glisdeltime (default < 1),p9=frqdrop
; i2: p6=amp,p7=rvbsnd,p8=lfofrq,p9=num of harmonics,p10=sweeprate
; i3: p6=amp,p7=rvbsnd,p8=rndfrq
; i4: p6=amp,p7=fltrswp:strtval,p8=fltrswp:endval,p9=bdwth,p10=rvbsnd
; i5: p6=amp,p7=rvbatn,p8=pan:1.0,p9=carfrq,p10=modfrq,p11=modndx,p12=rndfrq
; i6: p5=swpfrq:strt,p6=swpfrq:end,p7=bndwth,p8=rvbsnd,p9=amp
; i7: p4=amp,p5=frq,p6=strtphse,p7=endphse,p8=ctrlamp(.1-1),p9=ctrlfnc
; p10=audfnc(f2,f3,f14,p11=rvbsnd
; i8: p4=amp,p5=swpstrt,p6=swpend,p7=bndwt,p8=rnd1:cps,p9=rnd2:cps,p10=rvbsnd
; i9: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
; i10: p4=0,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
; i11: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd
; i12: p6=amp,p7=swpstrt,p8=swppeak,p9=bndwth,p10=rvbsnd
; i13: p6=amp,p7=vibrat,p8=dropfrq
; i98: p2=strt,p3=dur
; i99: p4=pancps
; FUNCTIONS
f 1 0 8192 10 1
f 2 0 512 10 10 8 0 6 0 4 0 1
f 3 0 512 10 10 0 5 5 0 4 3 0 1
f 4 0 2048 10 10 0 9 0 0 8 0 7 0 4 0 2 0 1
f 5 0 2048 10 5 3 2 1 0
f 6 0 2048 10 8 10 7 4 3 1
f 7 0 2048 10 7 9 11 4 2 0 1 1
f 8 0 2048 10 0 0 0 0 7 0 0 0 0 2 0 0 0 1 1
f 9 0 2048 10 10 9 8 7 6 5 4 3 2 1
f 10 0 2048 10 10 0 9 0 8 0 7 0 6 0 5
f 11 0 2048 10 10 10 9 0 0 0 3 2 0 0 1
f 12 0 2048 10 10 0 0 0 5 0 0 0 0 0 3
f 13 0 2048 10 10 0 0 0 0 3 1
f 14 0 512 9 1 3 0 3 1 0 9 .333 180
f 15 0 8192 9 1 1 90
f 16 0 2048 9 1 3 0 3 1 0 6 1 0
f 17 0 9 5 .1 8 1
f 18 0 17 5 .1 10 1 6 .4
f 19 0 16 2 1 7 10 7 6 5 4 2 1 1 1 1 1 1 1 1
f 20 0 16 -2 0 30 40 45 50 40 30 20 10 5 4 3 2 1 0 0 0
f 21 0 16 -2 0 20 15 10 9 8 7 6 5 4 3 2 1 0 0
f 22 0 9 -2 .001 .004 .007 .003 .002 .005 .009 .006

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  9 36 100
i 1 9.5  9 43 90
i 1 19.0 9 48 95
i 1 28.5 9 60 85
i 1 38.0 9 36 80
i 1 38.0 9 43 80
e
</CsScore>
</CsoundSynthesizer>
