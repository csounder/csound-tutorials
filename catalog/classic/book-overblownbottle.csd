<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-overblownbottle.csd: Overblown Bottle
; Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CREATED BY:PER BYRNE VILLEZ  1997
; OVERBLOWN  JUICE BOTTLE

          instr     1

; JITTER
k50       randi     .6, 200, .8135
k60       randi     .6, 190, .3111
k70       randi     .6, 210, .6711

kjitter   =         (k50 + k60 + k70) * p4

; FROM ONE SHOT TO FUNDAMENTAL
ksing     linseg    1, p3*.02, 1, p3*.02, p4, p3*.96, p4

; kdur CHANGE (DETERMINES OVERLAPS!!!)
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5

kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5        ; kdec CHANGE
kenv      linseg    .305, p3*.02, .305, p3*.02, .061, p3*.96, .0153 ; LEVEL COMPENSATOR

kf0       =         ksing+kjitter

ktwist    linseg    2.1, p3, 1.0

ktwist2   linseg    2.2, p3, 1.1                                ; ADD SLIDE ON RIGHT CHANNEL

a1        fof       kenv, kf0, ktwist, 0, 0, .003, kdur, kdec, 170, 1, 19, p3, 0, 1
a2        fof       kenv, kf0, ktwist2, 0, 0, .003, kdur, kdec, 170, 2, 19, p3, 0, 1

          outs      a1, a2

          endin
</CsInstruments>
<CsScore>
;  OVERBLOWN  BOTTLE.SCO
;  CREATED BY:PER BYRNE VILLEZ  1997

f 1 0 65536 1 "stoneflute.aif" 0 0 0
f 2 0 65536 1 "stoneflute.aif" .01 0 0
f 19 0 1024 19 .5 .5 270 .5

; score
; start idur ifq

i 1 0 5 123.47
e
</CsScore>
</CsoundSynthesizer>
