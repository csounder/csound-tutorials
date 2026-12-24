<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-juicebottle.csd: Juice Bottle
; Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Juice Bottle.orc
; CREATED BY PER BYRNE VILLEZ 1997

          instr     1
ifq       =         p4
; JITTER
k50       randi     .01, 20, .8135
k60       randi     .01, 9, .3111
k70       randi     .01, .8, .6711

kjitter   =         (k50 + k60 + k70) * p4

; FROM ONE SHOT TO GRANULATION FUNDAMENTAL
ksing     linseg    1, p3*.02, 1, p3*.02, ifq, p3*.96, ifq

; kdur CHANGE (DETERMINES OVERLAPS!!!)
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5

kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5        ; kdec CHANGE

kenv      linseg    .305, p3*.02, .305, p3*.02, .061, p3*.96, .0153 ; LEVEL COMPENSATOR

kf0       =         ksing+kjitter
ktwist    linseg    1, p3, 1.2                                  ; ADD MOVEMENT BY SLIDING THE FORMANT FREQ SLIGHTLY
ktwist2   linseg    1, p3, 1.1                                  ; SLIGHTLY DIFFERENT ON OTHER CHANNEL

; SEE CSOUND  MANUAL FOR FOF ARGUMENT DESCRIPTIONS
a1        fof       kenv, kf0, ktwist, 0, 0, .003, kdur, kdec, 150, 1, 19, p3, 0, 1
a2        fof       kenv, kf0, ktwist2, 0, 0, .003, kdur, kdec, 150, 2, 19, p3, 0, 1
          outs      a1, a2

          endin
</CsInstruments>
<CsScore>
;  CREATED BY:PER BYRNE VILLEZ   1997
f 1 0 65536 1 "stoneflute.aif" 0 0 0
f 2 0 65536 1 "stoneflute.aif" .01 0 0
f 19 0 1024 19 .5 .5 270 .5

; SCORE
; start idur ifq

i 1 0 5 123.47
e
</CsScore>
</CsoundSynthesizer>
