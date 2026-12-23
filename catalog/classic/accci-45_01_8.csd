<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-45_01_8.csd: FOF Tutorial 8: the Middle of the Grains
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        45_01_8.ORC
; synthesis:    FOF (45)
; Tutorial FOF(01)
; middle decay of successive FOF granules(8)
; coded:        jpg 3/94

          instr     1            ; *********************************************************************
idur      =         p3

kband     linseg    0, idur, 10  ; kband contour

; koct                       ifna    idur
; xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
a1        fof       .458, 2, 300, 0, kband, .003, .5, .1, 2, 1, 19, idur
          outall    a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_01_8.SCO
; coded: jpg 3/94

; GEN functions
f 1 0 4096 10 1
f 19 0 1024 19 .5 .5 270 .5

; score

; istart idur

i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
