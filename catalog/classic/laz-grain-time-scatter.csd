<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-grain-time-scatter.csd: Grains from Around the Moment
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSoundfile ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 0
giSine    ftgen     0, 0, 65536, 10, 1
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giSigmoRise ftgen     0, 0, 8193, 19, 0.5, 1, 270, 1
giSigmoFall ftgen     0, 0, 8193, 19, 0.5, 1, 90, 1

          instr     1
asamplepos1 linseg    0, 1.2, 0.46, 1, 0.46
adeviation rnd31     linseg(0, 1.3, 0, 2, 0.001, 2, 0.03, 1, 0.2, 1, 0.2), 1
asamplepos1 =         asamplepos1 + adeviation
kGrainRate =         30.0
async     =         0.0  ; (disable external sync)
kGrainDur =         3.0
kgdur     =         (kGrainDur*1000)/kGrainRate
kwavfreq  =         1
kwavekey1 =         1/(tableng(giSoundfile)/sr)
awavfm    =         0    ; (FM disabled)
a1        partikkel kGrainRate, 0, -1, async, 0, -1, giSigmoRise, giSigmoFall, 0, 0.5, kgdur, ampdbfs(-13), -1, \
                      kwavfreq, 0.5, -1, -1, awavfm, -1, -1, giCosine, 1, 1, 1, -1, 0, giSoundfile, giSoundfile, \
                      giSoundfile, giSoundfile, -1, asamplepos1, asamplepos1, asamplepos1, asamplepos1, kwavekey1, \
                      kwavekey1, kwavekey1, kwavekey1, 100
          outall    a1
          endin
</CsInstruments>
<CsScore>
i 1 0 8
e
</CsScore>
</CsoundSynthesizer>
