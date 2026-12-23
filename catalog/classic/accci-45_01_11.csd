<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-45_01_11.csd: FOF Tutorial 11: Width of the Formant
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        45_01_11.ORC
; synthesis:    FOF (45)
; Tutorial FOF(01)
; bandwidth and skirtwidth of successive FOF granules(11)
; coded:        jpg 3/94

          instr     1  ; *********************************************************************
idur      =         p3

kband     linseg    100, idur/4, 0, idur/4, 100, idur/2, 100
kris      linseg    .003, idur/2, .003, idur/4, .01, idur/4, .003

; koct                       ifna     idur
; xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
a1        fof       .427, 100, 440, 0, kband, kris, .02, .007, 3, 1, 19, idur
          outall    a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_01_11.SCO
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
