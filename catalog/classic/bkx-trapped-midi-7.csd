<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-trapped-midi-7.csd: Trapped for Keyboard: Phase Distortion
; Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     1

; p4 = AMP
; p5 = FREQ
; p6 = BEGIN PHASE POINT
; p7 = END PHASE POINT
; p8 = CTRL OSC AMP (.1 -> 1)
; p9 = CTRL OSC FUNC
; p10 = MAIN OSC FUNC (F2 OR F3)
; ...(FUNCTION LENGTH MUST BE 512!)
; p11 = REVERB SEND FACTOR

ifreq     =         cpsmidinn(p4)

ip3       =         3.83465   ; controller 16, 1 to 4
ip4       =         .2        ; controller 7, 0 to 1000
ip6       =         0.148898  ; controller 10, .01 to .99
ip7       =         0.170079  ; controller 11, .1 to .99
kp8       init      0.322047  ; controller 12, .3 to 1
ip9       =         2.14961   ; controller 13, 2 to 3.9
ip9       =         int(ip9)
ip10      =         2.22441   ; controller 14, 2 to 3.9
ip10      =         int(ip10)
kp11      init      0.158268  ; controller 15, .1 to .3

ifuncl    =         512

k1        linseg    ip6, ip3 * .5, ip7, ip3 * .5, ip6
a3        oscili    kp8, ifreq + k1, ip9
a4        phasor    ifreq
a5        table     (a4 + a3) * ifuncl, ip10
kenv      linen     ip4, ip3 * .4, ip3, ip3 * .5
a1        oscil     1, ifreq+.9, ip10
kmgate    linsegr   0, .1, 1, 1, 0
amix      =         kmgate*(kenv * (a1 + a5))
          outs      amix, amix
garvb     =         garvb + (amix * kp11)
          endin

          instr     99        ; p4 = PANRATE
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
