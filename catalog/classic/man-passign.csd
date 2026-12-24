<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-passign.csd: All P-Fields in One Line
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     8

idur, iamp, iskiptime, iattack, irelease, irvbtime, irvbgain passign   3

kamp      linen     iamp, iattack, idur, irelease
asig      soundin   "fox.wav", iskiptime
arampsig  =         kamp * asig
aeffect   reverb    asig, irvbtime
arvbretrn =         aeffect * irvbgain
; mix dry & wet signals
          outs      (arampsig + arvbretrn)*.57, (arampsig + arvbretrn)*.57

          endin
</CsInstruments>
<CsScore>
; ins strt dur amp skip atk rel rvbt rvbgain
i 8   0    4   .3  0    .03 .1  1.5  .3
i 8   4    4   .3  1.6  .1  .1  3.1  .7
i 8   8    4   .3  0    .5  .1  2.1  .2
i 8   12   4   .4  0    .01 .1  1.1  .1
i 8   16   4   .5  0.1  .01 .1  0.1  .1

e
</CsScore>
</CsoundSynthesizer>
