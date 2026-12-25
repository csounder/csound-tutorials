<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-trapped-midi-5.csd: Trapped for Keyboard: FM in Motion
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     1
; p6 = AMP
; p7 = REVERB SEND FACTOR
; p8 = PAN DIRECTION
; ... (1.0 = L -> R, 0.1 = R -> L)
; p9 = CARRIER FREQ
; p10 = MODULATOR FREQ
; p11 = MODULATION INDEX
; p12 = RAND FREQ

ip3       =         4.40157    ; controller 28, 1 to 10

ifreq     =         cpsmidinn(p4)

ip6       =         .106       ; controller 21, 0 to 2000
kp7       init      0.0787402  ; controller 22, 0 to 1
ip8       =         0.1        ; controller 23, .1 to 1
ip9       =         3.69291    ; controller 24, 1 to 10
ip9       =         int(ip9)
ip10      =         3.97638    ; controller 25, 1 to 10
ip10      =         int(ip10)
kp11      init      1.99213    ; controller 26, 1 to 10
ip12      =         6.45669    ; controller 27, 1 to 10

k1        line      ip9, ip3, 1
k2        line      1, ip3, ip10
k4        expon     2, ip3, ip12
k5        linseg    0, ip3 * .8, 8, ip3 * .2, 8
k7        randh     kp11, k4
k6        oscil     k4, k5, 1, .3

kenv1     linen     ip6, .03, ip3, .2
; xamp, xcps,       xcar, xmod, kndx, ifn [,iphs]
a1        foscil    kenv1, ifreq + k6, k1, k2, k7, 1

kpan      linseg    int(ip8), ip3 * .7, frac(ip8), p3 * .3, int(ip8)

kmgate    linsegr   0, .1, 1, 1, 0
          outs      a1 * kpan * kmgate, a1 * (1 - kpan) * kmgate
garvb     =         garvb + (a1 * kp7)
          endin

          instr     99         ; P4 = PANRATE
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

i 99 0 30 32

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
</CsScore>
</CsoundSynthesizer>
