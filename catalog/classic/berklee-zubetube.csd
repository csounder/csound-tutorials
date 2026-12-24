<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-zubetube.csd: A Recording in a Room
; Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TRAIN SOUND (USING soundin.4)

garvbsig  init      0   ; A GLOBAL "A" VARIABLE

          instr     9

idur      =         p3
iamp      =         p4
ifileno   =         p5
iskiptime =         p6
iattack   =         p7
irelease  =         p8
ibalance  =         p9  ; 1 = LEFT, .5 = CENTER, 0 = RIGHT
irvbgain  =         p10

kamp      linen     iamp, iattack, idur, irelease
asig      soundin   "drumloop.aif", iskiptime
arampsig  =         kamp * asig

          outs      arampsig * ibalance, arampsig * (1 - ibalance)

garvbsig  =         arampsig * p10

          endin

          instr     99

garvbsig  init      0

idur      =         p3
irvbtime  =         p4

asig      reverb    garvbsig, irvbtime
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; TRAIN SOUND
; ins strt dur rvbtime
i 99  0    6   2.0

; ins strt dur amp snd# skip atk rel blnce(0-1) rvbsend
i 9   0    5   .70 4    0    .02 .1  .5         .2

e
</CsScore>
</CsoundSynthesizer>
