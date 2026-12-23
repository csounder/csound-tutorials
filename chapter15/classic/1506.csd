<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1506.csd: A Bottle that Has Lost Its Pitch
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CREATED  BY PER BYRNE VILLEZ    HBYRNE@PAVILION.CO.UK
; JUICE BOTTLE HAS A FUNDAMENTAL WITH A SEVERE CASE OF MISPLACED  IDENTITY

          instr     1506

; JITTER
k50       randi     .1, 6, .8135
k60       randi     .1, 5, .3111
k70       randi     .1, 9, .6711
kjitter   =         (k50 + k60 + k70) * p4

; FROM ONE SHOT TO p4
ksing     linseg    1, p3*.02, 1, p3*.02, p4, p3*.96, p4

; kdur CHANGE (DETERMINES OVERLAPS!!!)
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5

kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5 ; kdec CHANGE
kenv      linseg    .3, p3*.02, .3, p3*.02, .06, p3*.96, .015 ; LEVEL COMPENSATOR
kf0       =         ksing+kjitter

ktwist    linseg    1, p3, 1.2                ; ADD MOVEMENT BY SLIDING THE FORMANT FREQ
ktwist2   linseg    1, p3, 1.1                ; SAME ON RIGHT CHANNEL

a1        fof       kenv, kf0, ktwist, 0, 0, .003, kdur, kdec, 150, 1, 19, p3, 0, 1
a2        fof       kenv, kf0, ktwist2, 0, 0, .003, kdur, kdec, 150, 2, 19, p3, 0, 1

          outch     1, a1, 2, a2

          endin
</CsInstruments>
<CsScore>
f1   0  65536 1 "bottle.aif" 0 0 0   ; air blown across a juice bottle
f2   0  65536 1 "bottle.aif" .01 0 0 ; the same sample from a different starting point
f19  0  1024  19 .5 .5 270 .5        ; the rise and decay of a grain

; ins   strt  dur  freq
i 1506  0     5    123.47
</CsScore>
</CsoundSynthesizer>
