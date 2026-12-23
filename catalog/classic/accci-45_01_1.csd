<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-45_01_1.csd: FOF Tutorial 1: the Smallest Instrument
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        45_01_1.ORC
; synthesis:    FOF (45)
; Tutorial FOF(01)
; minimal instrument(1)
; coded:        jpg 3/94

          instr     1  ; *****************************************************************
idur      =         p3
ifq       =         p4

; koct                       ifna     idur
; xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
a1        fof       .458, ifq, 650, 0, 40, .003, .02, .007, 5, 1, 19, idur
          outall    a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_01_1.SCO
; coded: jpg 3/94

; GEN functions
f 1 0 4096 10 1
f 19 0 1024 19 .5 .5 270 .5

; score

; istart idur ifq

i 1 0 3 200

e
</CsScore>
</CsoundSynthesizer>
