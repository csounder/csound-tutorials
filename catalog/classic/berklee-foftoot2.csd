<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-foftoot2.csd: FOF Toot 2: Shaking the Pitch
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FOFTOOT2.ORC

          instr     103
idur      =         p3
iamp      =         .305
ifund     =         200            ; 200 HZ PITCH RATE
kform     =         400
koct      =         0
kband     =         .75
kris      =         .003
kdur      =         .02            ; 20 MS GRAINS
kdec      =         .007
iolaps    =         4
ifna      =         1
ifnb      =         2
itotdur   =         idur
iphs      =         0
ifmode    =         1

kenv1     oscil     150, .25, 1    ; LFO FOR PITCH RATE
kenv2     linseg    0, 1, 0, 3, 1  ; ENVLELOPE FOR LFO
kenv3     =         kenv1*kenv2
asig1     fof       iamp, ifund, kform+kenv3, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, iphs, ifmode
          outall    asig1
          endin

          instr     102
idur      =         p3
iamp      =         .305
ifund     =         2              ; 2 HZ PITCH RATE
kform     =         400
koct      =         0
kband     =         .75
kris      =         .003
kdur      =         .25            ; LONG GRAINS (.25 SEC)
kdec      =         .007
iolaps    =         4
ifna      =         1
ifnb      =         2
itotdur   =         idur
iphs      =         0
ifmode    =         1

kenv1     oscil     150, .25, 1    ; oscilates pitch rate up and down by 150 Hz, at 1/4 cycle per second
kenv2     linseg    0, 1, 0, 3, 1  ; envelopes lfo on pitch rate
kenv3     =         kenv1*kenv2
asig1     fof       iamp, ifund, kform+kenv3, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, iphs, ifmode
          outall    asig1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 1024 19 .5 .5 270 .5

i 102 1  15
i 103 17 20
</CsScore>
</CsoundSynthesizer>
