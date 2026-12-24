<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-foftoot3.csd: FOF Toot 3: The Attack of a Grain
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FOFTOOT3.ORC

          instr     104  ; LINSEG OPCODE DECREASES KRIS FROM .005 SEC TO .004 SEC, ETC...
idur      =         p3   ; EVERY 2 SECONDS WITH .1 SEC CHANGE TIME
iamp      =         .763
ifund     =         200  ; THE SHORTENING TIME FOR KRIS CAUSES THE SKIRTWIDTH TO WIDEN.
iform     =         500
koct      =         0
kband     =         .1
; kris
kdur      =         .02
kdec      =         .007
iolaps    =         4
ifna      =         1
ifnb      =         2
itotdur   =         idur
iphs      =         0
ifmode    =         0

kris      linseg    .005, 2, .005, .1, .004, 2, .004, .1, .003, 2, .003, .1, .002, 2, .002, .1, .001, 2, .001, .1, .0008, 2, .0008, .1, .0006
asig1     fof       iamp, ifund, iform, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, iphs, ifmode
          outall    asig1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 1024 19 .5 .5 270 .5

i 104 1 17
</CsScore>
</CsoundSynthesizer>
