<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-trapped-midi-4.csd: Trapped for Keyboard: Noise and Tone
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     1

; p6 = AMP
; p7 = FILTERSWEEP STRTFREQ
; p8 = FILTERSWEEP ENDFREQ
; p9 = BANDWIDTH
; p10 = REVERB SEND FACTOR

ifreq     =         cpsmidinn(p4)

ip3       =         1.71339   ; controller 27, .7 to 4
ip4       =         0.88189   ; controller 26, 0 to 1
ip6       =         1480.31   ; controller 21, 0 to 2000
ip7       =         2273.23   ; controller 24, 100 to 7000
ip8       =         2273.23   ; controller 23, 100 to 7000
kp9       init      32.5984   ; controller 25, 20 to 40
kp10      init      0.740157  ; controller 22, 0 to 1

k1        expon     ip7, ip3, ip8
anoise    rand      8000
a1        reson     anoise, k1, k1 / kp9, 1
k2        oscil     .6, 11.3, 1, .1
k3        expon     ip6, ip3 * .999, .001
a2        oscil     k3, ifreq + k2, 15

kmgate    linsegr   0, .1, 1, 1, 0
          outs      (((a1 * .8) + a2) * kmgate)/5554, (((a1 * .6) + (a2 * .7)) * kmgate)/5554
garvb     =         garvb + ((a2 * kp10) * kmgate)
          endin

          instr     99        ; p4 = PANRATE
k1        oscil     .5, p4, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 2.1
          outs      (asig * k2)/5554, ((asig * k3) * (-1))/5554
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

f 15 0 8192 9 1 1 90

i 99 0 30 2

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
</CsScore>
</CsoundSynthesizer>
