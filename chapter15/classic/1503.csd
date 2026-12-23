<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1503.csd: A Tambura that Plays Its Pattern
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1503                      ; INSTRUMENT NUMBER
idur      =         p3                        ; NOTE DURATION
ifq       =         p4                        ; FUNDAMENTAL

; JITTER  ADDS RANDOM FLUCTUATION TO THE FUNDAMENTAL

k50       randi     .01, 1/.05, .8135         ; RANDOM JITTER
k60       randi     .01, 1/.111, .3111
k70       randi     .01, 1/1.219, .6711

kjitter   =         (k50 + k60 + k70) * ifq

ksing     linseg    ifq-2, p3*.02, ifq-3, p3*.02, ifq, p3*.96, ifq-4 ; FUND MOVEMENT
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5 ; kdur CHANGE
kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, .5 ; kdec CHANGE
kenv      linseg    .24, p3*.02, .24, p3*.02, .192, p3*.76, .0048, p3*.2, 0
kf0       =         ksing+kjitter

ktwist    linseg    1, p3*.7, 1.2, p3*.2, 1.1, p3*.1, 1 ; TWIST FORMANT FREQUENCY OF a1
ktwist2   linseg    1, p3*.7, 1.21, p3*.2, 1.12, p3*.1, 1 ; TWIST FORMANT FREQUENCY OF a2

; LEFT CHANNEL  FOF OSCILLATOR
a1        fof       kenv, ksing, ktwist, 0, 0, .003, kdur, kdec, 200, 1, 19, idur, 0, 1
; RIGHT CHANNEL  FOF OSCILLATOR
a2        fof       kenv, ksing, ktwist2, 0, 0, .003, kdur, kdec, 200, 2, 19, idur, 0, 1

          outch     1, a1, 2, a2                    ; OUTPUT SIGNALS a1 ON LEFT AND a2 ON RIGHT
          endin
</CsInstruments>
<CsScore>
f1   0  32768 1 "tambura.aif" 0 0 0   ; a short tambura loop
f2   0  32768 1 "tambura.aif" .01 0 0 ; the same sample from a different starting point
f19  0  1024  19 .5 .5 270 .5         ; the rise and decay of a grain

; ins   strt  dur   freq
i 1503  0     10    123.47
i 1503  .6    7     185
i 1503  1.2   17    183
i 1503  1.8   10    123.47
i 1503  6     7     185.47
i 1503  6.1   8.9   164.81
i 1503  6.2   8.8   162
i 1503  6.3   10.7  123.47
</CsScore>
</CsoundSynthesizer>
