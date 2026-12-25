<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-drum-pvsfilter.csd: A Sine Wave Filters a Drum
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

; asig1 soundin "5bowl1.aif"
; asig1 soundin "can2.aif"
asig1     soundin   "glissPhrase1.aif"
afill     oscil     iamp, kfr, 1, 0
afilr     oscil     iamp, kfr, 1, .5

fsigl     pvsanal   asig1, ifftsize, ifftsize/4, ifftsize, iwtype
ffill     pvsanal   afill, ifftsize, ifftsize/4, ifftsize, iwtype
ftpsl     pvsfilter fsigl, ffill, kdepth
atpsl     pvsynth   ftpsl

          outall    atpsl
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 0.5 0.7 0.1 0.8 0.2

i 1 0 27
</CsScore>
</CsoundSynthesizer>
