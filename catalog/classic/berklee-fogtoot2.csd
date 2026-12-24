<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-fogtoot2.csd: FOG Toot 2: The Speed of the Pointer
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FOGTOOT2.ORC

          instr     2
idur      =         p3
iamp      =         .763
idens     =         200
iptch     =         1
ispd      =         p4              ; EXAMPLES OF DIFFENT POINTER SPEED SETTINGS
koct      =         0
kband     =         0
kris      =         1/idens
kdur      =         kris*2
kdec      =         1/idens
iolaps    =         3
ifna      =         1
ifnb      =         2
itotdur   =         idur
iphs      =         0
ifmode    =         1

i1        =         sr/ftlen(ifna)  ; SPEED FACTOR (RELATIVE TO SR AND TABLE LENGTH)
aenv2     phasor    i1*ispd         ; PHASE INPUT FOR SPEED
a1        fog       iamp, idens, iptch, aenv2, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, iphs, ifmode
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 131072 1 "marimba.aif" 0 4 1
f 2 0 1024 19 .5 .5 270 .5
; f3  0    1048576   1    "brahms.aif" 0 4 1

; instr st dur speed
i 2     0  3.5 1
i 2     +  5   2
i 2     +  5   .5
</CsScore>
</CsoundSynthesizer>
