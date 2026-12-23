<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-45_01_4.csd: FOF Tutorial 4: from Grains to Timbre
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        45_01_4.ORC
; synthesis:    FOF (45)
; Tutorial FOF(01)
; granular to timbre(4)
; coded:        jpg 3/94

          instr     1                              ; *****************************************************************
idur      =         p3

afq       expseg    5, idur*.8, 200, idur*.2, 150  ; fund. frequency contour

; koct                        ifna    idur
; xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
a1        fof       .458, afq, 650, 0, 40, .003, .02, .007, 5, 1, 19, idur
          outs      a1, a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_01_4.SCO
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
