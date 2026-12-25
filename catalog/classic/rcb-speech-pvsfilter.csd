<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-pvsfilter.csd: Filter One Spectrum with Another
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ifftsize  =         1024
iwtype    =         1                      ; cleaner with hanning window
kfr       line      500, p3, 1000          ; oscil frequency
kdepth    linseg    1, p3/2, 0.5, p3/2, 1  ; filter depth
iamp      =         5                      ; oscil amp

asig1, asig2 soundin   "hamlet-stereo.aif"
afill     oscil     iamp, kfr, 1, 0
afilr     oscil     iamp, kfr, 1, .5

fsigl     pvsanal   asig1, ifftsize, ifftsize/4, ifftsize, iwtype
ffill     pvsanal   afill, ifftsize, ifftsize/4, ifftsize, iwtype
ftpsl     pvsfilter fsigl, ffill, kdepth
atpsl     pvsynth   ftpsl

fsigr     pvsanal   asig2, ifftsize, ifftsize/4, ifftsize, iwtype
ffilr     pvsanal   afilr, ifftsize, ifftsize/4, ifftsize, iwtype
ftpsr     pvsfilter fsigr, ffilr, kdepth
atpsr     pvsynth   ftpsr

          outs      atpsl*2.8, atpsr*2.8
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 0.5 0.7 0.1 0.8 0.2

i 1 0 7
</CsScore>
</CsoundSynthesizer>
