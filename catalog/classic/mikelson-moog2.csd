<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-moog2.csd: Temple
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; A SET OF BAND LIMITED INSTRUMENTS WITH RESONANT FILTER
; BY HANS MIKELSON 11/20/97
; PARTIALLY DERIVED FROM CODE BY JOSEP M COMAJUNCOSAS-CSOUND & TIM STILSON-CCRMA

          zakinit   30, 30

; LOW FREQUENCY OSCILLATOR
          instr     1

iamp      =         p4
ilfo      =         p5
iwave     =         p6
ioutch    =         p7

klfo      oscil     iamp, ilfo, iwave
          zkw       klfo, ioutch

          endin

; ENVELOPE
          instr     2

idur      =         p3
iamp      =         p4
ishape    =         p5
ioutch    =         p6

kenv      oscil     iamp, 1/idur, ishape
          zkw       kenv, ioutch

          endin

; PULSE WIDTH MODULATION (BAND LIMITED IMPULSE TRAIN)
          instr     10

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
iampenv   =         p6
ifcotab   =         p7
ireztab   =         p8
ifcoch    =         p9
irezch    =         p10
ilfoch    =         p11
ipanl     =         sqrt(p12)
ipanr     =         sqrt(1-p12)

kdclik    linseg    0, .002, iamp, idur-.004, iamp, .002, 0
kamp      oscil     kdclik, 1/idur, iampenv
kfcoe     oscil     1, 1/idur, ifcotab
kreze     oscil     1, 1/idur, ireztab
kfcoc     zkr       ifcoch
krezc     zkr       irezch
kfco      =         kfcoe*kfcoc
krez      =         kreze*krezc

klfo      zkr       ilfoch
kfqc      =         ifqc+klfo
kfco      oscil     1, 1/idur, ifcotab
krez      oscil     1, 1/idur, ireztab

apulse1   buzz      1, ifqc, sr/2/ifqc, 1  ; AVOID ALIASING
apulse3   buzz      1, kfqc, sr/2/kfqc, 1
apulse2   delay     apulse3, 1/ifqc/2      ; A BETTER IDEA?
avpw      =         apulse1 - apulse2      ; TWO INVERTED PULSES AT VARIABLE DISTANCE
apwmdc    integ     avpw
axn       =         apwmdc-.5              ; REMOVE DC OFFSET CAUSED BY INTEG

; RESONANT LOWPASS FILTER (4 POLE)
ka1       =         1000/krez/kfco-1
ka2       =         100000/kfco/kfco
kb        =         1+ka1+ka2
ayn       nlfilt    axn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1
ayn2      nlfilt    ayn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1

          outs      kamp*ayn2*ipanl, kamp*ayn2*ipanr
          endin

; RECTANGLE WAVE (BAND LIMITED IMPULSE TRAIN)
          instr     11

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
iampenv   =         p6
ifcotab   =         p7
ireztab   =         p8
ifcoch    =         p9
irezch    =         p10
ipw       =         p11

kdclik    linseg    0, .002, iamp, idur-.004, iamp, .002, 0
kamp      oscil     kdclik, 1/idur, iampenv
kfcoe     oscil     1, 1/idur, ifcotab
kreze     oscil     1, 1/idur, ireztab
kfcoc     zkr       ifcoch
krezc     zkr       irezch
kfco      =         kfcoe*kfcoc
krez      =         kreze*krezc

kfco      oscil     1, 1/idur, ifcotab
krez      oscil     1, 1/idur, ireztab

apulse1   buzz      1, ifqc, sr/2/ifqc, 1  ; AVOID ALIASING
apulse3   buzz      1, ifqc, sr/2/ifqc, 1
apulse2   delay     apulse3, 1/ifqc*ipw    ; A BETTER IDEA?
avpw      =         apulse1 - apulse2      ; TWO INVERTED PULSES AT VARIABLE DISTANCE
apwmdc    integ     avpw
axn       =         apwmdc-.5              ; REMOVE DC OFFSET CAUSED BY INTEG

; RESONANT LOWPASS FILTER (4 POLE)

ka1       =         1000/krez/kfco-1
ka2       =         100000/kfco/kfco
kb        =         1+ka1+ka2
ayn       nlfilt    axn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1
ayn2      nlfilt    ayn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1

          outs      kamp*ayn2, kamp*ayn2
          endin

; SAWTOOTH (BAND LIMITED IMPULSE TRAIN)
          instr     12

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
iampenv   =         p6
ifcotab   =         p7
ireztab   =         p8
ifcoch    =         p9
irezch    =         p10
ipanl     =         sqrt(p11)
ipanr     =         sqrt(1-p11)
ioutch1   =         p12
ioutch2   =         p13

kdclik    linseg    0, .002, iamp, idur-.004, iamp, .002, 0
kamp      oscil     kdclik, 1/idur, iampenv
kfcoe     oscil     1, 1/idur, ifcotab
kreze     oscil     1, 1/idur, ireztab
kfcoc     zkr       ifcoch
krezc     zkr       irezch
kfco      =         kfcoe*kfcoc
krez      =         kreze*krezc

apulse    buzz      1, ifqc, sr/2/ifqc, 1  ; AVOID ALIASING
asawdc    integ     apulse
axn       =         asawdc-.5

; RESONANT LOWPASS FILTER (4 POLE)

ka1       =         1000/krez/kfco-1
ka2       =         100000/kfco/kfco
kb        =         1+ka1+ka2
ayn       nlfilt    axn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1
ayn2      nlfilt    ayn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1

aoutl     =         kamp*ayn2*ipanl
aoutr     =         kamp*ayn2*ipanr
          outs      aoutl, aoutr
          zawm      aoutl, ioutch1
          zawm      aoutr, ioutch2

          endin

; TWO OSCILLATOR SAWTOOTH  (BAND LIMITED IMPULSE TRAIN)
          instr     13

idur      =         p3
iamp      =         p4
ifqcm     =         cpspch(p5)
ifqcs     =         p6*ifqcm
iamps     =         p7
iampenv   =         p8
ifcotab   =         p9
ireztab   =         p10
ifcoch    =         p11
irezch    =         p12
ipanl     =         sqrt(p13)
ipanr     =         sqrt(1-p13)
ioutchl   =         p14
ioutchr   =         p15

kdclik    linseg    0, .002, iamp, idur-.004, iamp, .002, 0
kamp      oscil     kdclik, 1/idur, iampenv
kfcoe     oscil     1, 1/idur, ifcotab
kreze     oscil     1, 1/idur, ireztab
kfcoc     zkr       ifcoch
krezc     zkr       irezch
kfco      =         kfcoe*kfcoc
krez      =         kreze*krezc

apuls1    buzz      1, ifqcm, sr/2/ifqcm, 1 ; AVOID ALIASING
apuls2    buzz      iamps, ifqcs, sr/2/ifqcs, 1
asawos    integ     apuls1+apuls2
axn       =         asawos-1

; RESONANT LOWPASS FILTER (4 POLE)

ka1       =         1000/krez/kfco-1
ka2       =         100000/kfco/kfco
kb        =         1+ka1+ka2
ayn       nlfilt    axn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1
ayn2      nlfilt    ayn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1

aoutl     =         kamp*ayn2*ipanl
aoutr     =         kamp*ayn2*ipanr
          outs      aoutl, aoutr
          zawm      aoutl, ioutchl
          zawm      aoutr, ioutchr
          endin

; RAMP/SAW MODULATION (BAND LIMITED IMPULSE TRAIN) LEVELS NEED ADJUSTING

          instr     14

idur      =         p3
iamp      =         p4
ifqc      =         cpspch(p5)
iampenv   =         p6
ifcotab   =         p7
ireztab   =         p8
ifcoch    =         p9
irezch    =         p10
ilfoch    =         p11

kdclik    linseg    0, .002, iamp, idur-.004, iamp, .002, 0
kamp      oscil     kdclik, 1/idur, iampenv
kfcoe     oscil     1, 1/idur, ifcotab
kreze     oscil     1, 1/idur, ireztab
kfcoc     zkr       ifcoch
krezc     zkr       irezch
kfco      =         kfcoe*kfcoc
krez      =         kreze*krezc

klfo      zkr       ilfoch
kfqc      =         ifqc+klfo
kfco      oscil     1, 1/idur, ifcotab
krez      oscil     1, 1/idur, ireztab

apulse1   buzz      1, ifqc, sr/2/ifqc, 1  ; AVOID ALIASING
apulse3   buzz      1, kfqc, sr/2/kfqc, 1
apulse2   delay     apulse3, 1/ifqc/2      ; A BETTER IDEA?
avpw      =         apulse1 - apulse2      ; TWO INVERTED PULSES AT VARIABLE DISTANCE
apwmdc    integ     avpw
apwm      butterhp  apwmdc, 5              ; REMOVE DC OFFSET CAUSED BY INTEG
asawrmp   integ     apwm
asrnorm   =         2*ifqc/sr/klfo/1.5/(1-klfo/1.5)/100
axn       butterhp  asrnorm, 10

; RESONANT LOWPASS FILTER (4 POLE)

ka1       =         1000/krez/kfco-1
ka2       =         100000/kfco/kfco
kb        =         1+ka1+ka2
ayn       nlfilt    axn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1
ayn2      nlfilt    ayn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1

          outs      kamp*axn, kamp*asawrmp
          endin

; DELAY

          instr     30

idur      =         p3
iamp      =         p4
idtime    =         p5
ifco      =         p6
ifeedbk   =         p7
ixfdbk    =         p8
inchl     =         p9
inchr     =         p10
afsigl    init      0
afsigr    init      0
adsigl    init      0
adsigr    init      0

kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0

asigl     zar       inchl
asigr     zar       inchr

afdbkl    =         asigl+ifeedbk*(afsigl+adsigl)/2+ixfdbk*(afsigr+adsigr)/2
afdbkr    =         asigr+ifeedbk*(afsigr+adsigr)/2+ixfdbk*(afsigl+adsigl)/2

adsigl    delay     afdbkl, idtime
adsigr    delay     afdbkr, idtime

afsigl    butterlp  adsigl, ifco
afsigr    butterlp  adsigr, ifco

          outs      afdbkl*kdclick, afdbkr*kdclick
          zacl      0, 30
          endin
</CsInstruments>
<CsScore>
; TEMPLES OF TYRIA
f 1 0 16384 10 1  ; SINE

; PART 1 DEEP DRONE
f 10 0 1024 -7 5 256 50 256 20 512 10  ; FCO DEEP DRONE
f 11 0 1024 -7 10 1024 10  ; REZ DEEP DRONE
f 12 0 1024 7 .1 512 .05 512 .1  ; ENVFCO
f 13 0 1024 7 1 1024 1  ; ENVREZ
f 14 0 1024 7 0 64 1 256 .9 640 .8 64 0  ; AMP

; LFO
;   STA DUR AMP FQC WAVE LFOCH
i 1 0.0 28  0.5 .5  1    2  ; LOW FQC

; ENVELOPE
;   STA DUR AMP SHAPE OUTKCH
i 2 0.0 28  1   12    3
i 2 0.0 28  1   13    4

; PWM
;    STA  DUR AMP  PITCH AMPENV FCOENV REZENV FCOCH REZCH LFOCH PAN
i 10 0.0  4.8 .153 6.00  14     10     11     3     4     2     .7
i 10 0.8  4.8 .183 5.00  .      .      .      3     4     2     .5
i 10 3.2  4.8 .244 6.00  .      .      .      3     4     2     .3
i 10 4.8  3.2 .275 5.00  .      .      .      3     4     2     .5
i 10 6.4  4.8 .305 6.00  .      .      .      3     4     2     .7
i 10 8.8  4.8 .366 5.00  .      .      .      3     4     2     .5
i 10 11.2 4.8 .397 6.00  .      .      .      3     4     2     .3
i 10 12.8 3.2 .427 5.00  .      .      .      3     4     2     .5
i 10 14.4 4.8 .305 6.00  .      .      .      3     4     2     .7
i 10 16.8 4.8 .366 5.00  .      .      .      3     4     2     .5
i 10 19.2 4.8 .397 6.00  .      .      .      3     4     2     .3
i 10 20.8 4.8 .427 5.00  .      .      .      3     4     2     .5

; PART 2 BLEEP BEATS
f 20 0 1024 -7 20 256 80 256 40 256 200 256 30  ; FCO BLEEP BEAT
f 21 0 1024 -7 10 1024 10  ; REZ BLEEP BEAT
f 22 0 1024 7 .1 512 1 512 .1  ; ENVFCO
f 23 0 1024 7 1 1024 1  ; ENVREZ
f 24 0 1024 7 0 128 1 256 .7 512 .4 128 0  ; AMP

; ENVELOPE
;   STA DUR AMP SHAPE OUTKCH
i 2 3.2 6.4 1   22    5
i 2 +   6.4 .   .     .
; i2 . 6.4 . . .
; i2 .   6.4 . .  .
i 2  3.2 6.4 1 23 6
i 2  +   6.4 . .  .
; i2 . 6.4 . . .
; i2 . 6.4 . . .

; SAWTOOTH
;    STA DUR AMP  PITCH AMPENV FCOENV REZENV FCOCH REZCH PAN OUTCH1 OUTCH2
i 12 3.2 0.2 .061 8.00  24     20     21     5     6     .0  1      2
i 12 +   0.2 <    8.03  .      .      .      .     .     .1  .      .
i 12 .   0.2 <    8.05  .      .      .      .     .     .2  .      .
i 12 .   0.2 <    8.07  .      .      .      .     .     .3  .      .
i 12 .   0.2 <    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 <    8.03  .      .      .      .     .     .5  .      .
i 12 .   0.2 <    8.05  .      .      .      .     .     .6  .      .
i 12 .   0.2 .153 8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .5  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .0  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .5  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .5  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .0  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .0  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .1  .      .

; PART 3 GLIMMER GLAMMER
f 30 0 1024 -7 20 256 80 256 40 256 200 256 30  ; FCO BLEEP BEAT
f 31 0 1024 -7 10 1024 10  ; REZ BLEEP BEAT
f 32 0 1024 7 .5 512 1 512 .5  ; ENVFCO
f 33 0 1024 7 1 1024 1  ; ENVREZ
f 34 0 1024 7 0 64 1 256 .9 640 .8 64 0  ; AMP

; ENVELOPE
;   STA DUR AMP SHAPE OUTKCH
i 2 9.6 4.8 1   32    7
i 2 9.6 4.8 1   33    8

; SAWTOOTH TWO OSCILLATOR
;    STA  DUR AMP  PITCH FRATIO ARATIO AMPENV FCOENV REZENV FCOCH REZCH PAN OUTCH1 OUTCH2
i 13 9.6  0.1 .153 10.00 1.5    1      34     30     31     7     8     1   1      2
i 13 +    0.1 .    9.07  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.06  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    10.03 .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.05  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 11.6 0.1 .214 10.00 1.5    .      .      .      .      .     .     1   .      .
i 13 +    0.1 .    9.07  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.06  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    10.03 .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.05  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 13.6 0.1 .305 10.00 1.5    .      .      .      .      .     .     1   .      .
i 13 +    0.1 .    9.03  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.07  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    10.03 .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.06  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.05  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.07  .      .      .      .      .      .     .     0   .      .

; PART 4 FANFARE
f 40 0 1024 7 1 1024 1  ; KNOBFCO
f 41 0 1024 7 1 1024 1  ; KNOBREZ
f 42 0 1024 -7 300 64 350 256 250 704 300  ; ENVFCO
f 43 0 1024 -7 4 1024 2.5  ; ENVREZ
f 44 0 1024 7 0 32 1 256 .8 672 .7 64 0  ; AMP

; ENVELOPE
;   STA  DUR  AMP SHAPE OUTKCH
i 2 16.0 26.4 1.0 40    9
i 2 16.0 26.4 1.0 41    10

; SAWTOOTH
;    STA  DUR AMP  PITCH FRATIO ARATIO AMPENV FCOENV REZENV FCOCH REZCH PAN OUTCH1 OUTCH2
i 13 16.0 0.4 .61  8.00  1.001  1      44     42     43     9     10    0.2 1      2
i 13 +    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
i 13 19.2 0.4 .763 8.00  .      .      44     42     43     9     10    0.8 1      2
i 13 +    0.4 .916 8.08  .      .      44     42     43     9     10    0.8 1      2
i 13 .    2.4 .763 8.07  .      .      44     42     43     9     10    0.8 1      2
i 13 .    0.4 .61  8.00  .      .      44     42     43     9     10    0.2 1      2
i 13 .    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
i 13 29.2 0.4 .61  8.00  0.999  1      44     42     43     9     10    0.2 1      2
i 13 +    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
i 13 .    0.2 .763 9.00  .      .      44     42     43     9     10    0.8 1      2
i 13 .    0.2 .916 8.10  .      .      44     42     43     9     10    0.8 1      2
i 13 .    2.4 .763 8.08  .      .      44     42     43     9     10    0.8 1      2
i 13 .    0.4 .61  8.00  .      .      44     42     43     9     10    0.2 1      2
i 13 .    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
; DELAY
;    STA DUR  AMP DTIME FCO  FEEDBK XFEEDBK INCHL INCHR
i 30 0.0 26.4 .7  .8    5000 0.2    0.6     1     2
</CsScore>
</CsoundSynthesizer>
