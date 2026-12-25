<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-trapped-midi-12.csd: Trapped for Keyboard: Accelerating Steps
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     1
; p6 = AMP
; p7 = FILTERSWEEP STARTFREQ
; p8 = FILTERSWEEP PEAKFREQ
; p9 = BANDWDTH
; p10 = REVERB SEND FACTOR

icps      =         cpsmidinn(p4)
icps      =         icps * 4
ip3       =         2.60787    ; controller 16, .1 to 5
ip4       =         6.19606    ; controller 11, .3 to 12
ip6       =         .187       ; controller 7, 0 to 2000
ip7       =         2519.69    ; controller 12, 0 to 8000
ip8       =         1259.84    ; controller 13, 0 to 8000
kp9       init      0.0716535  ; controller 14, .1 to .01
kp10      init      0.944882   ; controller 15, 0 to 1

ifuncl    =         8

k1        linseg    0, ip3 * .8, 9, ip3 * .2, 1
k2        phasor    k1
k3        table     k2 * ifuncl, 22
k4        expseg    ip7, ip3 * .7, ip8, ip3 * .3, ip7 * .9

anoise    rand      .595
aflt      reson     anoise, icps+k4, k4 * kp9, 1

kenv1     expon     ip6, ip3*.5, .001
a3        oscil     kenv1, icps + k3, 1
kmgate    linsegr   0, .1, 1, 1, 0

a3gate    =         a3*kmgate

          outs      a3gate, aflt * kmgate
garvb     =         garvb + (a3gate * kp10)
          endin

          instr     99
k1        oscil     .5, p4, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 2.1
          outs      asig * k2, (asig * k3) * (-1)
garvb     =         0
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

i 99 0 24 12

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 48 100
i 1 5.5  5 55 90
i 1 11.0 5 60 95
i 1 16.5 5 48 80
i 1 16.5 5 55 80
</CsScore>
</CsoundSynthesizer>
