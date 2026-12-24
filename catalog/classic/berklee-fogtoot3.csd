<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-fogtoot3.csd: FOG Toot 3: Pitch without Speed
; Berklee College of Music student. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FOGTOOT3.ORC

          instr     3
idur      =         p3       ; NOTE EVENT DURATION
iamp      =         .763     ; NOTE EVENT AMPLITUDE
idens     =         200      ; DENSITY OF FOG STREAM IN GRAINS/SECOND
iptch     =         p4       ; EXAMPLES OF DIFFERENT PITCH SETTINGS
ispd      =         1        ; POINTER SPEED*ORIGIONAL (2=TWICE AS FAST)
koct      =         0        ; OCTIVATION - REMOVES GRAINS TO LOVER PITCH
kband     =         0        ; BANDWIDTH VALUE 0 = WIDE, >0 = NARROWER
kris      =         1/idens  ; GRAIN RISE TIME
kdur      =         kris*2   ; GRAIN DURATION
kdec      =         1/idens  ; GRAIN DECAY
iolaps    =         3        ; MEMORY ALLOCATION FOR OVERLAPS. SHOULD=KDUR*IDENS
ifna      =         1        ; SOURCE FILE FUNCTION TABLE #
ifnb      =         2        ; RISE/DECAY ENVLOPE F #
itotdur   =         idur     ; TOTAL DURATION OF NOTE EVENT
iphs      =         0        ; INITAL PHASE OF FUNDAMENTAL (OPTIONAL)
ifmode    =         1        ; FOR IPITCH, SEE MANUAL.

i1        =         sr/ftlen(ifna) ; SPEED FACTOR (RELATIVE TO SR AND TABLE LENGTH)
aenv2     phasor    i1*ispd  ; PHASE INPUT FOR SPEED
a1        fog       iamp, idens, iptch, aenv2, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, iphs, ifmode
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 131072 1 "marimba.aif" 0 4 1
f 2 0 1024 19 .5 .5 270 .5
; f3  0    1048576   1    "brahms.aif"   0 4 1

; instr st dur pitch
i 3     0  3.5 1
i 3     +  5   2
i 3     +  5   .5
</CsScore>
</CsoundSynthesizer>
