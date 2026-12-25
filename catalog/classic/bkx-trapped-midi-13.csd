<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-trapped-midi-13.csd: Trapped for Keyboard: The Long Slide
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

; p6 = AMP
; p7 = VIBRATO RATE
; p8 = GLIS. FACTOR

ifreq     =         cpsmidinn(p4)
ifreq     =         ifreq * 2

ip3       =         18.2362  ; controller 16, 8 to 28
ip4       =         2.91685  ; controller 12, .12 to 9
ip6       =         944.882  ; controller 7, 0 to 2000
kp7       init      1.34409  ; controller 13, .1 to 8
ip8       =         6.35433  ; controller 14, 1 to 18

k1        line      0, ip3, p8
k2        oscil     k1, kp7, 1
k3        linseg    0, ip3 * .7, ip6, ip3 * .3, 1
a1        oscil     k3, ifreq + k2, 1

k4        linseg    0, ip3 * .6, ip8 * .995, ip3 * .4, 0
k5        oscil     k4, kp7 * .9, 1, .1
k6        linseg    0, ip3 * .9, ip6, ip3 * .1, 3
a2        oscil     k6, ((ifreq + 1.9) + k5), 4, .2

k7        linseg    p8 * .985, ip3 * .7, 0, ip3 * .3, 0
k8        oscil     k7, kp7 * 1.2, 1, .7
k9        linen     ip6, ip3 * .5, ip3, ip3 * .333
a3        oscil     k6, ((ifreq + 2.7) + k8), 5, .5

k10       expseg    1, ip3 * .8, ip6, ip3 * .2, 4
k11       oscil     k10, kp7 * .97, 1, .6
k12       expseg    .001, ip3 * .99, ip8 * .97, ip3 * .01, ip8 * .97
a4        oscil     k12, ((ifreq + 3.5) + k11), 6, .8

k13       expseg    .002, ip3 * .91, ip8 * .99, ip3 * .09, ip8 * .99
k14       oscil     k13, kp7 * .99, 1, .4
k15       expseg    .001, ip3 *.5, ip6, ip3 *.1, ip6 *.6, ip3 *.2, ip6 *.97, p3 *.2, .001
a5        oscil     k15, ((ifreq + 5.3) + k14), 7, .9

k16       expseg    ip8 * .98, ip3 * .81, .003, ip3 * .19, .003
k17       oscil     k16, kp7 * 1.4, 1, .2
k18       expseg    .001, ip3 *.6, ip6, ip3 *.2, ip6 *.8, ip3 *.1, ip6 *.98, ip3 *.1, .001
a6        oscil     k18, ((ifreq + 8.1) + k17), 8, .1

kmgate    linsegr   0, .01, 1, 2, 0
          outs      ((a1 + a3 + a5) * kmgate)/5201, ((a2 + a4 + a6) * kmgate)/5201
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
i 1 0.0  14 36 100
i 1 14.5 14 43 90
i 1 29.0 14 48 95
i 1 43.5 14 60 85
i 1 58.0 14 36 80
i 1 58.0 14 43 80
e
</CsScore>
</CsoundSynthesizer>
