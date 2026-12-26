<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-blue.csd: Blue
; Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Blue
; ; by Richard Boulanger
; ;  from ""Trapped in Convert - 1979"
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com
gkcenttmp init      0     ; Cents, -100 to 100
gksemi    init      0     ; Semitones, -12 to 12
gkvoices  init      12    ; Number of voices, 1 to 24
gkp8      init      5     ; Shaker speed, 0 to 15
gkp9      init      13    ; Range of harmonics, 5 to 15
gkp10     init      1     ; Arpeggio speed, 0 to 3
gkp3      init      1     ; Note duration, 0.001 to 5
gkp7      init      0.5   ; Reverb: Time, 0 to 3
gkpan     init      3     ; Reverb: Pan rate, 0 to 5
gkatt     init      0.001 ; Envelope: Attack, 0.001 to 1
gkdec     init      1     ; Envelope: Decay, 0 to 1
gksus     init      1     ; Envelope: Sustain, 0 to 1
gkrel     init      1     ; Envelope: Release, 0 to 3
gkspread  init      0.5   ; Spread, 0 to 1
gkdetune  init      0     ; Detune, -0.5 to 0.5

; Original Blue GUI defaults; native host reapplies current state before prime.

          seed      0

garvb     init      0
          turnon    22

; ; Voice "Stealing" Instrument
          instr     1999  ; the end
          event_i   "e", 0, 12
          endin

          instr     22
kinstr    init      1
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin

          instr     1
; Tuning Block:
gkbend    init      0     ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq      =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127
iamp      =         iamp*.5

k1        randi     1, 30
k2        linseg    0, i(gkp3) * .5, 1, i(gkp3) * .5, 0
k3        linseg    .005, i(gkp3) * .71, .015, i(gkp3) * .29, .01
k4        oscil     k2, gkp8, 1, .2
k5        =         k4 + 2

ksweep    linseg    i(gkp9), i(gkp3) * i(gkp10), 1, i(gkp3) * (i(gkp3) - (i(gkp3) * i(gkp10))), 1
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)

aout1     gbuzz     kenv*iamp, kfrq + k3, k5, ksweep, k1, 15
aout2     gbuzz     kenv*iamp, kfrq2 + k3, k5, ksweep, k1, 15

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

          outs      aoutL, aoutR
amix      =         (aoutL + aoutR)* .5
garvb     =         garvb + (amix * gkp7)
          endin

          instr     99
k1        oscil     .5, gkpan, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 2.1

asig      dcblock2  asig
          outs      asig*k2*0.25, asig*k3*(-1)*0.25
          clear     garvb
          endin

; Init-only kills: repeated k-rate kills must not destroy the restarted reverb.
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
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
i 99 0 9.5
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
