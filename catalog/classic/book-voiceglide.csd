<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-voiceglide.csd: Voice Glide
; Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; VOICEGLIDE.ORC
; CREATED BY:PER BYRNE VILLEZ

          instr     1
idur      =         p3
ifq       =         p4

; JITTER
k50       randi     .01, 1/.05, .8135
k60       randi     .01, 1/.111, .3111
k70       randi     .01, 1/1.219, .6711

kjitter   =         (k50 + k60 + k70) * ifq

kfund     linseg    1, p3*.04, 1, p3*.3, ifq, p3*.66, ifq  ; GLIDES FROM 1Hz TO ifq
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5   ; CHANGES SIZE OF kdur
kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5   ; CHANGES SIZES OF kdec

; OVERALL LEVEL ENVELOPE
kenv      linseg    1.1, p3*.02, 1.1, p3*.02, .22, p3*.96, .0549

kf0       =         kfund+kjitter
kforms    linseg    1, p3, 2

a1        fof       kenv, kf0, kforms, 0, 0, .003, kdur, kdec, 150, 1, 19, idur, 0, 1
a2        fof       kenv, kf0, kforms, 0, 0, .003, kdur, kdec, 150, 2, 19, idur, 0, 1

          outs      a1, a2
          endin
</CsInstruments>
<CsScore>
; CREATED BY PER BYRNE VILLEZ  1997

f 1 0 32768 1 "speech1.aiff" 0.04123 0 0
f 2 0 32768 1 "speech1.aiff" 0.04 0 0
f 19 0 1024 19 .5 .5 270 .5

; SCORE
;   start idur ifq
i 1 0     10   149
e
</CsScore>
</CsoundSynthesizer>
