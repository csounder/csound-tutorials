<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot10.csd - Filtered Noise
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0

          instr 10
iattack   =         .01
irelease  =         .2
iwhite    =         .5
idur      =         p3
iamp      =         p4
iswpstart =         p5
isweepend =         p6
ibndwidth =         p7
ibalance  =         p8                       ; 1 = left, .5 = center, 0 = right
irvbgain  =         p9

kamp      linen     iamp, iattack, idur, irelease
ksweep    line      iswpstart, idur, isweepend
asig      rand      iwhite
afilt     reson     asig, ksweep, ibndwidth, 2     ; 2 = keep the level even
arampsig  =         kamp * afilt
          out       arampsig * ibalance, arampsig * (1 - ibalance)
garvbsig  =         garvbsig + arampsig * irvbgain
          endin

          instr 100
irvbtime  =         p4
asig      reverb    garvbsig, irvbtime
          out       asig, asig
garvbsig  =         0
          endin

</CsInstruments>
<CsScore>
;ins strt dur  rvbtime
i100 0    15   1.1
i100 15   10   5

;ins strt dur  amp   stsw   ndsw   bdw  bal(0-1)  rvsnd
i10  0    2    0.5   5000   500    20   0.15      0.1
i10  3    1    0.5   1500   5000   30   0.95      0.1
i10  5    2    0.5   850    1100   40   0.45      0.1
i10  8    2    0.5   1100   8000   50   0.05      0.1
i10  8    0.5  0.5   5000   1000   30   0.35      0.2
i10  9    0.5  0.5   1000   8000   40   0.75      0.1
i10  11   0.5  0.5   500    2100   50   0.14      0.2
i10  12   0.5  0.5   2100   1220   75   0.96      0.1
i10  13   0.5  0.5   1700   3500   100  0.45      0.2
i10  15   5    0.25  8000   800    60   0.85      0.1

e

</CsScore>
</CsoundSynthesizer>
