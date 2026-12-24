<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-foftoot4.csd: FOF Toot 4: The Width of a Formant
; Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FOFTOOT4.ORC

          instr     105
idur      =         p3
iamp      =         .305
ifund     =         200
iform     =         600
koct      =         0
; kband         =         .1        ;LINSEG SWEEPS KBAND VALUE FROM 200 TO 1 TO 200, CAUSING A SHORT DECAY
kris      =         .003  ; CHANGING TO A LONG ONE, RETURNING TO SHORT
kdur      =         .02   ; CAUSING THE BANDWIDTH TO BE WIDE, CHANGE TO NARROW, AND WIDEN AGAIN.
kdec      =         .007
iolaps    =         4
ifna      =         1
ifnb      =         2
itotdur   =         idur
iphs      =         0
ifmode    =         0

kband     linseg    200, p3/2, 1, p3/2, 200
asig1     fof       iamp, ifund, iform, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur, iphs, ifmode
          outall    asig1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 1024 19 .5 .5 270 .5

i 105 0 10
</CsScore>
</CsoundSynthesizer>
