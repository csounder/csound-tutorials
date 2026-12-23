<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-45_01_2.csd: FOF Tutorial 2: an Amplitude Envelope
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        45_01_2.ORC
; synthesis:    FOF (45)
; Tutorial FOF(01)
; LINSEG envelope(2)
; coded:        jpg 3/94

          instr     1  ; *****************************************************************
idur      =         p3
ifq       =         p4

aenv      linseg    0, idur*.3, .61, idur*.4, .458, idur*.3, 0

; koct                       ifna     idur
; xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
a1        fof       aenv, ifq, 650, 0, 40, .003, .02, .007, 5, 1, 19, idur
          outall    a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_01_2.SCO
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
