<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1510.csd: A Voice that Glides from 1 Hz
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1510
idur      =         p3
ifq       =         p4

; JITTER
k50       randi     .01, 1/.05, .8135
k60       randi     .01, 1/.111, .3111
k70       randi     .01, 1/1.219, .6711

kjitter   =         (k50 + k60 + k70) * ifq

kfund     linseg    1, p3*.04, 1, p3*.3, ifq, p3*.66, ifq ; GLIDES FROM 1Hz TO ifq
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5 ; CHANGES SIZE OF kdur
kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5 ; CHANGES SIZES OF kdec

; OVERALL LEVEL ENVELOPE
kenv      linseg    .3, p3*.02, .3, p3*.02, .06, p3*.96, .015

kf0       =         kfund+kjitter
kforms    linseg    1, p3, 2

a1        fof       kenv, kf0, kforms, 0, 0, .003, kdur, kdec, 150, 1, 19, idur, 0, 1
a2        fof       kenv, kf0, kforms, 0, 0, .003, kdur, kdec, 150, 2, 19, idur, 0, 1

          outch     1, a1, 2, a2
          endin
</CsInstruments>
<CsScore>
f1   0  32768 1 "orword2.aif" 0.04123 0 0 ; the same word, for a shorter table
f2   0  32768 1 "orword2.aif" 0.04 0 0    ; the same sample from a different starting point
f19  0  1024  19 .5 .5 270 .5             ; the rise and decay of a grain

; ins   strt  dur  freq
i 1510  0     10   149
</CsScore>
</CsoundSynthesizer>
