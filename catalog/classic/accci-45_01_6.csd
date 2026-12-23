<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-45_01_6.csd: FOF Tutorial 6: Formant Moving in Steps
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        45_01_6.ORC
; synthesis:    FOF (45)
; Tutorial FOF(01)
; striated variation of formant(6)
; ifmode = 0.
; coded:        jpg 3/94

          instr     1  ; **********************************************************************
idur      =         p3

aform     line      400, idur, 800

; koct                       ifna  idur ifmode
; xamp  xfund  xform  kband kris kdur kdec iolaps ifnb  iphs
a1        fof       .458, 5, aform, 0, 1, .003, .5, .1, 3, 1, 19, idur, 0, 0
          outall    a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_01_6.SCO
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
