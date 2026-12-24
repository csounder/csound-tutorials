<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-nails.csd: Nails
; Patrick Montgomery. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb1    init      0
garvb2    init      0
garvb3    init      0
garvb4    init      0
gadist    init      0
gadistb   init      0
gadist2   init      0

; saw ping

          instr     1
iamp      =         p4
ifreq     =         p5
iffreq    =         p6
ibw       =         p7
ifdstart  =         p8
ifdend    =         p9
kpan      line      1, p3, 0
kfdepth   expon     ifdstart, p3, ifdend
kfiltmod  oscil     kfdepth, iffreq, 2
abuzz1    buzz      iamp / 4, ifreq, 100, 1
abuzz2    buzz      iamp / 4, ifreq, 10, 1
abuzz3    buzz      iamp / 4, ifreq / .99, 100, 1
abuzz4    buzz      iamp / 4, ifreq / .99, 10, 1
amix      =         abuzz1 + abuzz2 + abuzz3 +abuzz4
afilt1    butterlp  amix, kfiltmod, ibw
          outs      (afilt1 * kpan)/32768, (afilt1 * (1 - kpan))/32768
garvb     =         afilt1 * .1
          endin

; bass left

          instr     2

iamp      =         p4
ifreq     =         p5
ipndpth   =         p6
ipnmod    =         p7
istfreq   =         p8
ienfreq   =         p9
ibw       =         p10
kamp      linen     iamp, p3*.035, p3, p3*.04
kpn       oscil     ipndpth, ipnmod, 1
kfiltmod  line      istfreq, p3, ienfreq
abuzz1    buzz      kamp / 4, ifreq, 100, 1
abuzz2    buzz      kamp / 4, ifreq, 10, 1
abuzz3    buzz      kamp / 4, ifreq / .99, 100, 1
abuzz4    buzz      kamp / 4, ifreq / .99, 10, 1
amix      =         abuzz1 + abuzz2 + abuzz3 +abuzz4
afilt     butterlp  amix, kfiltmod, ibw
          outs      afilt/32768, (afilt * 0)/32768
; garvb  =  garvb+(afilt*.20)
gadist    =         gadist  + (afilt *.25)
          endin

; bass right

          instr     3

iamp      =         p4
ifreq     =         p5
ipndpth   =         p6
ipnmod    =         p7
istfreq   =         p8
ienfreq   =         p9
ibw       =         p10
kamp      linen     iamp, p3*.035, p3, p3*.04
kpn       oscil     ipndpth, ipnmod, 1
kfiltmod  line      istfreq, p3, ienfreq
abuzz1    buzz      kamp / 4, ifreq, 100, 1
abuzz2    buzz      kamp / 4, ifreq, 10, 1
abuzz3    buzz      kamp / 4, ifreq / .99, 100, 1
abuzz4    buzz      kamp / 4, ifreq / .99, 10, 1
amix      =         abuzz1 + abuzz2 + abuzz3 +abuzz4
afilt     butterlp  amix, kfiltmod, ibw
          outs      (afilt * 0)/32768, afilt/32768
; garvb  =   garvb+(afilt*.20)
          endin

; noise instr 1

          instr     4
iamp      =         p4
ifreq     =         p5
ileft     =         p6
iright    =         p7
ibw       =         p8
kamp      linen     iamp, p3*.035, p3, p3*.04
anoise    randh     iamp, ifreq
kfmod     line      1000, p3, 100
afilt     butterlp  anoise, kfmod
          outs      (afilt * ileft)/32768, (afilt * iright)/32768
          endin

; sweeper

          instr     5
iamp      =         p4
ifreq     =         p5
ifstart   =         p6
ifend     =         p7
ibw       =         p8
kpan      line      1, p3, 0
kfmod     line      ifstart, p3, ifend
abuzz1    buzz      iamp, ifreq, 10, 2
abuzz2    buzz      iamp, ifreq / .99, 10, 2
amix      =         abuzz1 + abuzz2
afilt1    butterlp  amix, kfmod, ibw
afilt2    butterlp  afilt1, kfmod, ibw
afilt3    butterlp  afilt2, kfmod, ibw
          outs      (afilt3 * (1-kpan))/32768, (afilt3 * kpan)/32768
garvb3    =         afilt3
garvb4    =         afilt3
          endin

; hi beep 2

          instr     6

iamp      =         p4
ifreq     =         p5
ipleft    =         p6
ipright   =         p7
istfreq   =         p8
ienfreq   =         p9
ibw       =         p10
kfiltmod  line      istfreq, p3, istfreq
kamp      linen     iamp, p3*.035, p3, p3*.04
abuzz1    oscil     iamp / 4, ifreq, 1
abuzz2    oscil     iamp / 4, ifreq, 1
abuzz3    oscil     iamp / 4, ifreq / .99, 1
abuzz4    oscil     iamp / 4, ifreq / .99, 1
amix      =         abuzz1 + abuzz2 + abuzz3 +abuzz4
afilt     butterlp  amix, kfiltmod, ibw
          outs      (afilt * ipleft)/32768, (afilt * ipright)/32768

; garvb  =  garvb+(afilt*.20)
          endin

; mid synth

          instr     7

iamp      =         p4
ifreq     =         p5
ipndpth   =         p6
ipnmod    =         p7
istfreq   =         p8
ienfreq   =         p9
ibw       =         p10
kamp      linen     iamp, p3*.035, p3, p3*.04
kpn       oscil     ipndpth, ipnmod, 1
kfiltmod  line      istfreq, p3, istfreq
abuzz1    buzz      iamp/4, ifreq, 100, 1
abuzz2    buzz      iamp/4, ifreq, 10, 1
abuzz3    buzz      iamp/4, ifreq/.99, 100, 1
abuzz4    buzz      iamp/4, ifreq/.99, 10, 1
amix1     =         abuzz1 + abuzz2 + abuzz3 + abuzz4

afilt1    butterlp  amix1, kfiltmod, ibw

          outs      (afilt1 * 0)/32768, afilt1/32768
; garvb  =  garvb+(afilt*.20)
          endin

; knocking noise

          instr     8
iamp      =         p4
ifreq     =         p5
ileft     =         p6
iright    =         p7
ibw       =         p8
ifstart   =         p9
ifend     =         p10
kamp      linen     iamp, p3*.035, p3, p3*.04
kosc1     oscil     ifreq, 440, 1
kosc2     oscil     ifreq, 10, 1
kfmod     line      ifstart, p3, ifend
anoise1   randh     iamp, kosc1
anoise2   randh     iamp, kosc2
afilt1    reson     anoise1, kfmod, ibw
afilt2    reson     anoise2, kfmod, ibw
amix      =         afilt1 + afilt2 * .2
          outs      (amix * ileft)/32768, (amix * iright)/32768
          endin

; snare

          instr     9
kampenv4  linseg    0, .001, 1, p3-.021, 1, .02, 0
kptchenv  linseg    50, .01, 400, .2, 100, .01, 100
kfmod     line      4000, p3, 4000
asig      pluck     p4, kptchenv, 50, 7, 4, .8, 5
anoise    randh     p4, 10000
afilt     butterlp  anoise, kfmod
afilt2    butterlp  asig, 4000, 100
aout      =         (((kampenv4*afilt2) *3) + afilt)

          outs      aout/32768, aout/32768
gadist    =         gadist + (aout *.25)
          endin

; noise kick

          instr     10
iamp      =         p4
ifreq     =         p5
ileft     =         p6
iright    =         p7
ibw       =         p8
kfmod     line      880, p3, 440
kmod1     expon     440, .05, 55
kmod2     line      iamp, p3, 10
kmod3     line      iamp, p3, 100
abuzz     oscil     kmod3, 55, 1
anoise    randh     kmod2, ifreq
aosc      oscil     kmod2, kmod1, 1
afilt     butterlp  anoise + (aosc * 2) + (abuzz * 7), kfmod
          outs      (afilt * ileft)/32768, (afilt * iright)/32768
gadist    =         gadist + (afilt *.25)
          endin

; wow bass

          instr     11
iamp      =         p4
ifreq     =         p5
ifstart   =         p6
ifend     =         p7
ibw       =         p8
kamp      linen     iamp, p3*.035, p3, p3*.04
kfiltmod  linseg    ifstart * .6, p3*.1, ifstart, p3*.9, ifend + (ifend *.2), p3*.1, ifend
asaw1     oscil     kamp, ifreq, 6
asaw2     oscil     kamp, ifreq/.99, 6
afilt1    reson     asaw1, kfiltmod, ibw
afilt2    reson     asaw2, kfiltmod, ibw
amix      =         afilt1 + afilt2

          outs      amix/32768, (amix * 0)/32768
gadist    =         gadist + (amix *.25)
          endin

; noise snare 2

          instr     12
iamp      =         p4
ifreq     =         p5
ileft     =         p6
iright    =         p7
ibw       =         p8
anoise    randh     iamp, ifreq
kfmod     line      4000, p3, 2000
afilt     butterlp  anoise, kfmod
          outs      (afilt * ileft)/32768, (afilt * iright)/32768
          endin

; grainy-type instrument

          instr     13
iamp      =         p4
ifreq     =         p5
kamp      linen     iamp, p3*.005, p3, p3*.005
ktrem1    oscil     880, 8, 1
ktrem2    oscil     880, 5, 1
aflut1    buzz      kamp, ifreq, 15, 1
aflut2    buzz      kamp, ifreq / .99, 1, 1
afilt1    butterlp  aflut1, ktrem1, 100
afilt2    butterlp  aflut1, ktrem2, 100
afilt1b   butterlp  aflut2, ktrem1, 100
afilt2b   butterlp  aflut2, ktrem2, 100
amix1     =         afilt1 + afilt1b
amix2     =         afilt2 + afilt2b
afilt3    butterhp  amix1, 300, 100
afilt4    butterhp  amix2, 300, 100
afilt5    butterhp  afilt3, 300, 100
afilt6    butterhp  afilt4, 300, 100
afilt7    butterlp  afilt5, 1000, 100
afilt8    butterlp  afilt6, 1000, 100
          outs      (afilt7 *.4)/32768, (afilt8 *.4)/32768
garvb1    =         afilt7 *.25
garvb2    =         afilt8 *.25
gadist    =         gadist + (afilt7 *.25)
          endin

; hi hat

          instr     14
ibal      =         p4
k1        expon     20000, .25, 2500
a0        expon     150, .25, 10
a1        rand      a0
a3        butterlp  a1, k1
a4        butterlp  a3, k1
a5        butterhp  a4, 3500
a6        butterhp  a5, 3500
a8        linen     (a6+a1), 0, p3, .05

          outs      a8/32768, a8/32768
gadist    =         gadist + (a8 *.25)
          endin

; sweeper

          instr     15
iamp      =         p4
ifreq     =         p5
ifstart   =         p6
ifend     =         p7
ibw       =         p8
kpan      line      1, p3, 0
kfmod     line      ifstart, p3, ifend
abuzz1    buzz      iamp, ifreq, 10, 2
abuzz2    buzz      iamp, ifreq / .99, 10, 2
amix      =         abuzz1 + abuzz2
afilt1    butterlp  amix, kfmod, ibw
afilt2    butterlp  afilt1, kfmod, ibw
afilt3    butterlp  afilt2, kfmod, ibw
          outs      afilt3/32768, afilt3/32768

          endin

; rising noise
          instr     16
iamp      =         p4
iopen     =         p5  ; .1 closed /1 open
iffreq    =         p6
ileft     =         p7
iright    =         p8
kramp     expon     iamp, p5, 10
ahihat    rand      kramp
afilt1    reson     ahihat, iffreq, 100
afilt2    butterlp  afilt1, iffreq, 100
afilt3    butterlp  afilt2, iffreq, 100
          outs      (afilt3 * ileft)/32768, (afilt3 *iright)/32768
gadist    =         gadist + (afilt3 *.25)
          endin

; end hiss

          instr     17
iamp      =         p4
iopen     =         p5  ; .1 closed /1 open
iffreq    =         p6
ileft     =         p7
iright    =         p8
kramp     expon     iamp, p5, 10
ahihat    rand      kramp
afilt1    butterlp  ahihat, iffreq, 100
          outs      (afilt1 * ileft)/32768, (afilt1 *iright)/32768
gadist    =         gadist + (afilt1 *.25)
          endin

          instr     18
iamp      =         p4
ifreq     =         p5
kamp      linseg    iamp * .01, p3 * .005, iamp, p3*.85, 0

kfiltmod  line      880, p3, 1000
apluck1   pluck     kamp, ifreq, ifreq, 0, 1
apluck2   pluck     kamp, ifreq /.99, ifreq / .99, 0, 1
afilt1    reson     apluck1, kfiltmod, 100
afilt2    reson     apluck2, kfiltmod, 100
          outs      afilt1/32768, afilt2/32768

          endin

; end noise1

          instr     19
kamp      expon     10, p3, 3000
anoise1   randh     kamp, 5000
anoise2   randh     kamp, 5000 /.99
          outs      anoise1/32768, anoise2/32768
gadist    =         gadist + (anoise1 *.25)
          endin

; end noise2

          instr     23
kamp      expon     10, p3, 1000
anoise1   randh     kamp, 5000
anoise2   randh     kamp, 5000 /.99
          outs      anoise1/32768, anoise2/32768
gadist    =         gadist + (anoise1 *.25)
          endin

; end noise3

          instr     24
kamp      expon     1000, p3, 8000
anoise1   randh     kamp, 5000
anoise2   randh     kamp, 5000 /.99
          outs      anoise1/32768, anoise2/32768
gadist    =         gadist + (anoise1 *.25)
          endin

; hi beep 2

          instr     21

iamp      =         p4
ifreq     =         cpspch(p5)
ifreqmod  =         p6
ibw       =         p7
iharm     =         p8
abuzz1    buzz      iamp, ifreq, iharm, 1
abuzz2    buzz      iamp, ifreq / .99, iharm, 1
afilt1    butterbp  abuzz1, ifreqmod, ibw
afilt2    butterbp  abuzz2, ifreqmod, ibw
          outs      (afilt1 *7)/32768, (afilt1 *0)/32768
gadist    =         gadist + (afilt1 *.25)
garvb3    =         afilt1
garvb4    =         afilt1
          endin

; kamp  linen  iamp, p3*.035, p3, p3*.6
; garvb3  = (afilt*.1)
; garvb4  = (afilt*.1)
; abuzz3  buzz iamp / 4 , ifreq / .99,iharm, 1

; hi beep 2

          instr     22

iamp      =         p4
ifreq     =         cpspch(p5)
ifreqmod  =         p6
ibw       =         p7
iharm     =         p8
abuzz1    buzz      iamp, ifreq, iharm, 1
abuzz2    buzz      iamp, ifreq / .99, iharm, 1
afilt1    butterbp  abuzz1, ifreqmod, ibw
afilt2    butterbp  abuzz2, ifreqmod, ibw
          outs      (afilt1 *0)/32768, (afilt1 *4)/32768
gadist    =         gadist + (afilt1 *.25)
; garvb3  = (afilt*.1)
; garvb4  = (afilt*.1
          endin

; kamp  linen  iamp, p3*.035, p3, p3*.6
; garvb3  = (afilt*.1)
; garvb4  = (afilt*.1)
; abuzz3  buzz iamp / 4 , ifreq / .99,iharm, 1
; reverb

          instr     98
irvbtim   =         p4
arvb1     reverb2   garvb1, irvbtim, 1
arvb2     reverb2   garvb2, irvbtim, .9
          outs      arvb1/32768, arvb2/32768
garvb     =         0
          endin

; distortion

          instr     99
iprest    =         p4
iprend    =         p5
iposta    =         p6
ipoend    =         p7
ishap1    =         p8
ishap2    =         p9
kpre      line      iprest, p3, iprend
kpost     line      iposta, p3, ipoend
aout1     distort1  gadist, kpre, kpost, ishap1, ishap2
          outs      aout1/32768, aout1/32768
gadist    =         0
gadistb   =         0
          endin

; reverb

          instr     100
irvbtim   =         p4
arvb1     reverb2   garvb3, irvbtim, 1
arvb2     reverb2   garvb4, irvbtim, .9
          outs      arvb1/32768, arvb2/32768
garvb3    =         0
garvb4    =         0

          endin

; distortion 2

          instr     101
ipre      =         p4
ipost     =         p5
ishap1    =         p6
ishap2    =         p7
aout      distort1  gadist2, ipre, ipost, ishap1, ishap2
          outs      aout/32768, aout/32768
gadist2   =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 10 1
f 2 0 4096 10 1 0 .333 0 .2 0 .142 0 .111 0 .09 0 .076 0 .066 0
f 3 0 1024 10 1
f 4 0 4096 20 2 1
f 5 0 4096 10 1 .333 .2
f 6 0 256 7 1 256 -1
f 7 0 1024 7 1 1024 1

; measure 1
t 0 90

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

; measure 2
s
t 0 90

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

i 9 3 .175 1000 10000 1 1 100

s
t 0 90
i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

; measure 3

s
t 0 90
i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    3     .175 1000 10000 1     1      100

i 2 2   .5 30000 49 0 0 110 110 110
i 3 2.5 .5 30000 49 0 0 110 110 110
i 2 3   .5 30000 49 0 0 110 110 110
i 3 3.5 .5 30000 49 0 0 110 110 110

s
t 0 90
i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

s
t 0 90
i 2 0   .5 20000 49 0 0 110  750  500
i 3 .5  .5 15000 49 0 0 750  1500 500
i 2 1   .5 12500 49 0 0 1500 2500 500
i 3 1.5 .5 10000 49 0 0 2500 5000 500

; measure 4
s

t 0 90

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

i 1 0 5 15000 440 10 100 2500 100

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    3     .175 1000 10000 1     1      100

s
t 0 90
i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

; measure 5

s
t 0 90

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

; measure 6

s
t 0 90

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

; measure 7

s
t 0 90

i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

i 2 2   .5 30000 49 0 0 110 110 110
i 3 2.5 .5 30000 49 0 0 110 110 110
i 2 3   .5 30000 49 0 0 110 110 110
i 3 3.5 .5 30000 49 0 0 110 110 110

i 2 4   .5 30000 49 0 0 110 110 110
i 3 4.5 .5 30000 49 0 0 110 110 110
i 2 5   .5 30000 49 0 0 110 110 110
i 3 5.5 .5 30000 49 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

i 4 1.75 2 1000 5000 .2 .8 1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90
i 2 0   .5 20000 49 0 0 110  750  500
i 3 .5  .5 15000 49 0 0 750  1500 500
i 2 1   .5 12500 49 0 0 1500 2500 500
i 3 1.5 .5 10000 49 0 0 2500 5000 500

; measure 8
s

t 0 90

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

; measure 9

s

t 0 90

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000
i 4    5.75  .25 3000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 110   0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     110   .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .
i 7    1.5   .   .     .     .       .      .       .       .
i 7    1.75  .   .     110   .       .      220     220     .
i 7    2.25  .   .     .     .       .      220     220     .
i 7    2.75  .   .     .     .       .      .       .       .
i 7    3     .   .     .     .       .      .       .       .
i 7    3.25  .   .     .     .       .      .       .       .
i 7    3.5   .   .     .     .       .      .       .       .
i 7    3.75  .   .     .     .       .      .       .       .
i 7    4     .25 15000 .     0       0      220     220     100
i 7    4.25  .   .     .     .       .      440     440     .
i 7    4.5   .   .     110   .       .      220     220     .
i 7    5     .   .     .     .       .      .       .       .
i 7    5.5   .   .     .     .       .      .       .       .
i 7    5.75  .   .     110   .       .      220     220     .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   3.5   .25 1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100
i 10   4     1   1000 2200  1     1      100
i 10   4.5   .25 .    .     .     .      .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5  .4  1000 2200 1  0  100
i 12 2.5 .15 1000 4400 .2 .8 100
i 12 4.5 .4  1000 2200 0  1  100

i 13 0   1.5 3000 440    3500
i .  1.5 2.5 .    466.16 7500
i .  4   1.5 3000 523.25 1000
i .  5.5 .5  3000 554.37 1500

i 98 0 6 1

s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw
i 5 0 2 7500 440 500 5000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

i 7 0    .25 15000 110 0 0 220 220 100
i 7 .25  .   .     .   . . 440 440 .
i 7 .5   .   .     110 . . 220 220 .
i 7 1    .   .     .   . . .   .   .
i 7 1.5  .   .     .   . . .   .   .
i 7 1.75 .   .     110 . . 220 220 .

i 9 .25 .175 1000
i 9 1   .175 1000 10000 1 1 100

i 12 .5 .15 1000 1100 .8 .2 100

i 13 0 2 3000 554.37

i 98 0 2 1

; measure 10

s
t 0 90

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110
i 3    1.5   .5  30000 55    0       0      110     110     110

i 2 2   .5 30000 55 0 0 110 110 110
i 3 2.5 .5 30000 55 0 0 110 110 110
i 2 3   .5 30000 55 0 0 110 110 110
i 3 3.5 .5 30000 55 0 0 110 110 110

i 2 4   .5 30000 55 0 0 110 110 110
i 3 4.5 .5 30000 55 0 0 110 110 110
i 2 5   .5 30000 55 0 0 110 110 110
i 3 5.5 .5 30000 55 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    1.75  2   1000 5000  .2    .8     1000
i 4    5.75  .25 3000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 110   0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     110   .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .
i 7    1.5   .   .     .     .       .      .       .       .
i 7    1.75  .   .     110   .       .      220     220     .
i 7    2.25  .   .     .     .       .      220     220     .
i 7    2.75  .   .     .     .       .      .       .       .
i 7    3     .   7500  .     .       .      440     440     .
i 7    3.25  .   10000 .     .       .      880     880     .
i 7    3.5   .   15000 .     .       .      440     440     .
i 7    3.75  .   .     .     .       .      220     220     .
i 7    4     .25 .     .     0       0      220     220     100
i 7    4.25  .   .     .     .       .      440     440     .
i 7    4.5   .   .     110   .       .      220     220     .
i 7    5     .   .     .     .       .      .       .       .
i 7    5.5   .   .     .     .       .      .       .       .
i 7    5.75  .   .     110   .       .      220     220     .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   3.5   .25 1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100
i 10   4     1   1000 2200  1     1      100
i 10   4.5   .25 .    .     .     .      .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5  .4  1000 2200 1  0  100
i 12 2.5 .15 1000 4400 .2 .8 100
i 12 4.5 .4  1000 2200 0  1  100

i 13 0   1.5 3000 440    1000 5000 100
i .  1.5 2.5 .    466.16
i .  4   1.5 3000 523.25
i .  5.5 .5  3000 554.37

i 98 0 6 1
s
t 0 90

i 2 0   .5 20000 55 0 0 110  750  500
i 3 .5  .5 15000 55 0 0 750  1500 500
i 2 1   .5 12500 55 0 0 1500 2500 500
i 3 1.5 .5 10000 55 0 0 2500 5000 500

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp ifreq   ipleft ipright istfreq ienfreq ibw
i 6    .5    .5  1000 1108.73 1      1       1108.73 1108.73 100
i 6    1.5   .5  1000 1108.73 1      1       1108.73 1108.73 100

i 7 0    .25 15000 110 0 0 220 220 100
i 7 .25  .   .     .   . . 440 440 .
i 7 .5   .   .     110 . . 220 220 .
i 7 1    .   .     .   . . .   .   .
i 7 1.5  .   .     .   . . .   .   .
i 7 1.75 .   .     110 . . 220 220 .

i 9 .25 .175 1000
i 9 1   .175 1000 10000 1 1 100

i 12 .5 .15 1000 1100 .8 .2 100

i 13 0 2 3000 554.37

i 98 0 2 1

; measure 11

s
t 0 90

i 2 0   .5 30000 49 0 0 110 110 110
i 3 .5  .5 30000 49 0 0 110 110 110
i 2 1   .5 30000 49 0 0 110 110 110
i 3 1.5 .5 30000 49 0 0 110 110 110

i 2 2   .5 30000 49 0 0 110 110 110
i 3 2.5 .5 30000 49 0 0 110 110 110
i 2 3   .5 30000 49 0 0 110 110 110
i 3 3.5 .5 30000 49 0 0 110 110 110

i 2 4   .5 30000 49 0 0 110 110 110
i 3 4.5 .5 30000 49 0 0 110 110 110
i 2 5   .5 30000 49 0 0 110 110 110
i 3 5.5 .5 30000 49 0 0 110 110 110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 4    5.75  .25 3000 5000  .2    .8     1000
i 4    1.75  2   1000 5000  .2    .8     1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 98    0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     .     .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .
i 7    1.5   .   .     .     .       .      .       .       .
i 7    1.75  .   .     .     .       .      220     220     .
i 7    2.25  .   .     .     .       .      220     220     .
i 7    2.75  .   .     .     .       .      .       .       .
i 7    3     .   7500  .     .       .      440     440     .
i 7    3.25  .   10000 .     .       .      880     880     .
i 7    3.5   .   15000 .     .       .      440     440     .
i 7    3.75  .   .     .     .       .      220     220     .
i 7    4     .25 .     .     0       0      220     220     100
i 7    4.25  .   .     .     .       .      440     440     .
i 7    4.5   .   .     .     .       .      220     220     .
i 7    5     .   .     .     .       .      .       .       .
i 7    5.5   .   .     .     .       .      .       .       .
i 7    5.75  .   .     .     .       .      220     220     .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

i 8 0    .1 20 10000 1 0 250 440  440
i 8 .25  .  .  .     > > .   >    >
i 8 .5   .  .  .     . . .   1760 1760
i 8 .75  .  .  .     . . .   >    >
i 8 1    .  .  .     . . .   .    .
i 8 1.25 .  .  .     . . .   .    .
i 8 1.5  .  .  .     . . .   .    .
i 8 1.75 .  .  .     . . .   1200 1200
i 8 2    .  .  .     . . .   >    >
i 8 2.25 .  .  .     . . .   .    .
i 8 2.5  .  .  .     . . .   .    .
i 8 2.75 .  .  .     . . .   .    .
i 8 3    .  .  .     . . .   .    .
i 8 3.25 .  .  .     . . .   .    .
i 8 3.5  .  .  .     . . .   .    .
i 8 3.75 .  .  .     0 1 .   880  880

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100
i 9    3     .175 1000 10000 1     1      100
i 9    5     .175 1000 10000 1     1      100

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   3.5   .25 1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100
i 10   4     1   1000 2200  1     1      100
i 10   4.5   .25 .    .     .     .      .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5  .4  1000 2200 1  0  100
i 12 2.5 .15 1000 4400 .2 .8 100
i 12 4.5 .4  1000 2200 0  1  100

i 13 0 1.5 3000 440
i .  + 2.5 .    392
i .  . 1.5 .    349.23
i .  . .5  .    329.63

i 98 0 6 1

s
t 0 90

i 2 0   .5 20000 49 0 0 110  750  500
i 3 .5  .5 15000 49 0 0 750  1500 500
i 2 1   .5 12500 49 0 0 1500 2500 500
i 3 1.5 .5 10000 49 0 0 2500 5000 500

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw
i 5 0 2 7500 392 500 5000

i 7 0    .25 15000 98     0 0 220 220 100
i 7 .25  .   .     .      . . 440 440 .
i 7 .5   .   .     .      . . 220 220 .
i 7 1    .   .     .      . . .   .   .
i 7 1.5  .   .     103.83 . . .   .   .
i 7 1.75 .   .     .      . . 220 220 .

i 9 .25 .175 1000
i 9 1   .175 1000 10000 1 1 100

i 12 .5 .15 1000 1100 .8 .2 100

i 13 0 2 3000 329.63

i 98 0 2 1

; measure 12
s

t 0 90

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp  ifreq iffreq ibw ifdstart ifdend
i 1    0     5   15000 440   10     100 2500     100

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 2    0     .5  30000 55    0       0      110     110     110
i 3    .5    .5  30000 55    0       0      110     110     110
i 2    1     .5  30000 55    0       0      110     110     110

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
; inst start dur iamp  ifreq ipndpth ipnmod istfreq ienfreq ibw
i 7    0     .25 15000 110   0       0      220     220     100
i 7    .25   .   .     .     .       .      440     440     .
i 7    .5    .   .     .     .       .      220     220     .
i 7    1     .   .     .     .       .      .       .       .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur  iamp ifreq ileft iright ibw
i 9    1     .175 1000 10000 1     1      100

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
; inst start dur iamp ifreq ileft iright ibw
i 10   0     1   1000 2200  1     1      100
i 10   .5    .25 1000 2200  1     1      100

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw
i 12 .5 .4 1000 2200 1 0 100

i 13 0 1.5 3000 440 1000 5000 100

i 98 0 6 1

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; measure 13

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

; i 5 0 1.5 10000 880   1000 5000 100
; i . 1.5 .5 .  554.37  3000 10000
; i . 2 1.0 .  523.25  2000 6000
; i . 3 1.0 .  466.16  3000 2000
; i . 4 1.5 25000 523.25  1000 1000
; i . 5.5 .5 25000 554.37  1000 1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; measure 14

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; measure 15

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw

; measure 16

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; measure 17

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

; i 99  0  6  1  25  .005  .01  0  0

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw
; i .  0  2  25000 554.37  1000 1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; i 99  0  2  25  75  .01  .02  0  0

; measure 18

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

; i 99  0  6  75  200  .02  .04  0  0

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; i 99  0  2  200  400  .04  .05  0  0

; measure 19

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

; i 99  0  6  400  750  .05  .075  0  0

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw

; i 99  0  2  750  1000  .075  .1  0  0

; measure 20

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

; i 99  0  6  75  200  .02  .04  0  0

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; i 99  0  2  200  400  .04  .05  0  0

; measure 21

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw
; i .  0  2  25000 554.37  1000 1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; i 99  0  2  25  75  .01  .02  0  0
; measure 22

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

; i 99  0  6  75  200  .02  .04  0  0

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; i 99  0  2  200  400  .04  .05  0  0
; measure 23

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

; i 99  0  6  400  750  .05  .075  0  0

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw

; i 99  0  2  750  1000  .075  .1  0  0

; measure 24

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

; i 99  0  6  75  200  .02  .04  0  0

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; i 99  0  2  200  400  .04  .05  0  0

; measure 25

; [Pan LFO] [Filter]
;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw
; i .  0  2  25000 554.37  1000 1000

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; measure 26

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur  iamp ifreq iffreq  ibw   ifdstart ifdend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

; measure 27

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipndpth   ipnmod  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ilft    irt   ibw   ifstart  ifend

;  p1  p2  p3  p4  p5  p6   p7   p8   p9
;  inst start dur     iamp   ifreq ileft    iright  ibw

;  inst start dur     iamp   ifreq istfreq  ienfreq  ibw
; i . 1.25 .25 . . . 800 .

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ipleft   ipright  istfreq  ienfreq  ibw

;  p1  p2  p3  p4  p5  p6  p7  p8

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10 p11
;  inst start dur     iamp   ifreq ifreqmod   ibw  iharm

;  p1  p2  p3  p4  p5  p6   p7   p8   p9   p10
;  inst start dur     iamp   ifreq ifstart  ifend  ibw

; measure 28
</CsScore>
</CsoundSynthesizer>
