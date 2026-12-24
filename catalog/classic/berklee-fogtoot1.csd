<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-fogtoot1.csd: FOG Toot 1: One Grain a Second
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FOGTOOT1.ORC

          instr     1
idur      =         p3
iamp      =         .763
idens     =         1               ; FOG DENSITY IS GRAINS/SECOND, SET TO 1GRAIN/SEC
iptch     =         1
ispd      =         1
koct      =         0
kband     =         0
kris      =         p4/idens        ; FIRST EVENT, GRAINS ARE .8 SEC LONG
kdur      =         kris*2          ; (.4 RISE & DECAY) AND THEREFORE DON'T
kdec      =         p4/idens        ; OVERLAP. IN THE SECOND EVENT THE GRAINS
iolaps    =         3               ; ARE 2 SEC. LONG AND THEREFORE OVERLAP
ifna      =         3               ; TO RECREATE THE STORED SOUNDFILE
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
f 3 0 524288 1 "brahms.aif" 0 4 1

; instr    st   dur  (length of grain)/idens
i 1 0 10 .4
i 1 + 10 1
</CsScore>
</CsoundSynthesizer>
