<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-train.csd: Train
; Pride. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1                   ; RANDOM SECTION

ibalance  =         p7
ireverb   =         p8
arandamp  randh     p5, p6              ; p5amp p6cps
apatch    oscil     p4, arandamp, 1     ; p5amp
anoise    =         arandamp+apatch
asig      =         anoise
          outs      (asig*ibalance)/131072, (asig*(1-ibalance))/131072
garvbsig  =         asig*p8

          endin

          instr     2                   ; AM MODULATING WAVE

ibalance  =         p6
ireverb   =         p7

apitch    oscil     p4, p5, 3
kfc       oscil     p4*.5, p6, 4        ; P4AMP P6CPS
amodulation oscil     p4*.5, p9, 2
asig      =         (apitch*amodulation)*kfc

          outs      (asig*ibalance)/131072, (asig*(1-ibalance))/131072
garvbsig  =         asig*p7

          endin

          instr     3                   ; FM BUZZ/ALARM

ibalance  =         p7
ireverb   =         p8

apitch1   oscil     p4, p5, 5
kfc1      oscil     p4, p5, 6           ; p4amp p6cps
asound1   =         apitch1*kfc1

asig      =         asound1
          outs      (asig*ibalance)/131072, (asig*(1-ibalance))/131072
garvbsig  =         asig*p8

          endin

          instr     99
irvbtime  =         p4
asig      reverb    garvbsig, irvbtime  ; put global sig into reverb
          outs      asig/131072, asig/131072
garvbsig  =         0                   ; THEN CLEAR IT
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 10 1

; instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 1 9  3  3000 440  25 1  .4
i 1 11 5  4000 880  50 .7 .5
i 1 25 5  1000 1200 60 0  .5
i 1 20 10 6000 60   5  .3 .5

f 2 0 2048 10 1 .8 .6 .4 .2 1.2 1.4 1.8

; instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 1 12   5 500 550 25 .3 .4
i 1 11.7 2 700 990 50 .7 .4

f 3 0 2048 10 1 1 1 .5 .3 .1
f 4 0 2048 10 1 1 1 1 .7 .5 .3 .1
; instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 2 20 4  80 440  .2 .3
i 2 1  10 80 2200 .4 .3
i 2 20 4  80 4400 .6 .3
i 2 1  10 80 8800 .8 .3

f 5 0 2048 10 1 .5 1
f 6 0 2048 10 1 1 1 1 .7 .5 .3 .1
; instr  start  dur  amp  freq (p6)  (p7)  (p8)  (p9)  (p10)  (p11)  (p12)  (p13)  (p14)
i 3 0  5  100 440  .2 .5
i 3 2  15 70  30   .8 .6
i 3 10 1  300 4400 .0 .7
i 3 12 1  300 4400 .1 .8
i 3 14 1  300 4400 .2 .9
i 3 16 1  300 4400 .3 1
i 3 18 1  300 4400 .4 1.2
i 3 20 1  300 4400 .5 1.4

i 3 22 .5 300 4400 .6 .3
i 3 23 .5 300 4400 .7 .2
i 3 24 .5 350 4400 .8 .3
i 3 25 .5 300 4400 .9 .2

i 99 0 30 2.6
e
</CsScore>
</CsoundSynthesizer>
