<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-copper.csd: Copper
; Richard Boulanger, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Copper
; ; by Richard Boulanger
; ;  from "Trapped in Convert - 1979"
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com
gkcenttmp init      0    ; Cents
gksemi    init      0    ; Semitones
gkvoices  init      12   ; Number of voices, 1 to 24
gkp4      init      5    ; Phasor speed, 0 to 20
gkp3      init      20   ; Sweep start, 20 to 500
gkp6      init      5000 ; Sweep end, 500 to 8000
gkp7      init      0.1  ; Bandwidth, 0.01 to 1
gkp8      init      0.5  ; Reverb: Time, 0 to 3
gkpan     init      3    ; Reverb: Pan rate, 0 to 5
gkatt     init      1.2  ; Envelope: Attack, 0.02 to 6
gkdec     init      1    ; Envelope: Decay, 0 to 1
gksus     init      1    ; Envelope: Sustain, 0 to 1
gkrel     init      1.5  ; Envelope: Release, 1.5 to 6

garvb     init      0

; ; Voice "Stealing" Instrument
          instr     2
kinstr    init      3
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin

          instr     3

; p5 = FILTERSWEEP STARTFREQ
; p6 = FILTERSWEEP ENDFREQ
; p7 = BANDWIDTH
; p8 = REVERB SEND FACTOR
; p9 = AMP

ifrq      =         cpsmidinn(p4)
iamp      =         1*p5/127

ifuncl    =         1

k1        phasor    gkp4, 0
k2        table3    k1 * ifuncl, 19, 0, 0, 1

anoise    rand      .1
k3        expsegr   ifrq*8+0.001, i(gkp3)+0.001, i(gkp6)+0.001, 1, i(gkp6)+0.001, 0.001, 0.001
a1        butterbp  anoise, k3 * k2, (k3 * gkp7)+0.0001, 1

kmgate    madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
kenv      madsr     .1, 1, 1, i(gkrel)
asig      =         a1 * kmgate *iamp *kenv
asig      =         asig* 6
asig      clip      asig, 0, .99
          outs      asig*7.2, asig*7.2
garvb     =         garvb + (asig * gkp8)
          endin

          instr     99
k1        oscil     .5, gkpan, 1
k2        =         .5 + k1
k3        =         1 - k2
asig      reverb    garvb, 2.1
asig      dcblock2  asig
          outs      (asig * k2*0.25)*7.2, ((asig * k3) * (-1) * 0.25)*7.2
          clear     garvb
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

i 2  0 9.5
i 99 0 9.5

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
