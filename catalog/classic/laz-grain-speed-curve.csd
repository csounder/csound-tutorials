<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-grain-speed-curve.csd: Speech That Hesitates
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSoundfile ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 0
giSigmoWin ftgen     0, 0, 8193, 19, 1, 0.5, 270, 0.5

          instr     1
kprate    linseg    1, 2.3, 1, 0, -0.5, 2, -0.5, 0, 1, 1, 1
kGrainRate =         25.0
kGrainDur =         2.0
kgdur     =         kGrainDur/kGrainRate
kPitch    =         1
a1        syncgrain ampdbfs(-8), kGrainRate, kPitch, kgdur, kprate/kGrainDur, giSoundfile, giSigmoWin, 100
          outall    a1*2.1
          endin
</CsInstruments>
<CsScore>
i 1 0 5.75
e
</CsScore>
</CsoundSynthesizer>
