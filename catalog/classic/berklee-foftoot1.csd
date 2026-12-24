<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-foftoot1.csd: FOF Toot 1: From Grain to Pitch
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     101                                    ; foftoot1.orc
idur      =         p3
iamp      =         .763
; ifund
iform     =         400
koct      =         0
kband     =         .75
kris      =         .003
; kdur
kdec      =         .007
iolaps    =         4
ifna      =         1
ifnb      =         2
itotdur   =         p3
iphs      =         0
ifmode    =         0

kfund     linseg    2, 13, 2, 10, 40, 10, 200              ; ENVELOPE TO SPEED UP THE PITCH RATE
kdur      linseg    .5, 10, .01, 3, .01, 10, .01, 10, .01  ; ENVELOPE TO SHORTEN THE GRAIN DURATION
asig1     fof       iamp, kfund, iform, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, iphs, ifmode
          outall    asig1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 1024 19 .5 .5 270 .5

i 101 1 38
</CsScore>
</CsoundSynthesizer>
