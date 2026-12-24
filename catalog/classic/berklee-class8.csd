<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-class8.csd: Class 8: Noise, Pan and Reverb
; Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0

          instr     10

iattack   =         .01
irelease  =         .2
iwhite    =         .0824

idur      =         p3
iamp      =         p4
isweepstart =         p5
isweepend =         p6
ibandwidth =         p7
ibalance  =         p8  ; 1 = LEFT, .5 = CENTER, 0 = RIGHT
irvbgain  =         p9

kamp      linen     iamp, iattack, idur, irelease
ksweep    line      isweepstart, idur, isweepend
asig      rand      iwhite
afilt     reson     asig, ksweep, ibandwidth

arampsig  =         kamp * afilt

          outs      arampsig * ibalance, arampsig * (1 - ibalance)

garvbsig  =         arampsig * p9

          endin

          instr     100
garvbsig  init      0
idur      =         p3
irvbtime  =         p4

asig      reverb    garvbsig, irvbtime
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; toot10.sco
; ins strt dur rvbtime
i 100 0    12  1.1
; ins strt dur amp stsw ndsw bdw bal(0-1) rvsnd
i 10  0    2   .05 5000 500  20  .5       .1
i 10  3    1   .05 1500 5000 30  .5       .1
i 10  5    2   .05 850  1100 40  .5       .1
i 10  8    2   .05 1100 8000 50  .5       .1
; ins strt dur rvbtime
i 100 8    7   1.1
; ins strt dur amp stsw ndsw bdw bln(0-1) rvsnd
i 10  8    .5  .05 5000 1000 30  .5       .2
i 10  9    .5  .05 1000 8000 40  .5       .1
i 10  11   .5  .05 500  2100 50  .4       .2
i 10  12   .5  .05 2100 1220 75  .6       .1
i 10  13   .5  .05 1700 3500 100 .5       .2
; ins strt dur rvbtime
i 100 15   10  5
; ins strt dur amp stsw ndsw bdw bln(0-1) rvsnd
i 10  15   5   .01 8000 800  60  .5       .15
e
</CsScore>
</CsoundSynthesizer>
