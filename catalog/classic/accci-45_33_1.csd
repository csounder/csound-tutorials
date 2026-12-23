<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-45_33_1.csd: FOF Male Voice Singing A
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        45_33_1.ORC
; synthesis:    FOF(45)
; Summed FOF generators(33)
; aaaah.. (1)
; coded:        jpg 3/94

          instr     1                        ; *****************************************************************
idur      =         p3
ifq       =         p4

k1        oscil     2, 4, 1                  ; vibrato
k2        linseg    0, idur/2, 0, idur/2, 1  ; octaviation coefficient

; koct                      iolaps  ifnb
; xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur

a1        fof       .305, ifq+k1, 500, k2, 120, .003, .017, .005, 2, 1, 19, idur
a2        fof       .244, ifq+k1, 850, k2, 120, .003, .017, .005, 10, 1, 19, idur
a3        fof       .183, ifq+k1, 2500, k2, 120, .003, .017, .005, 10, 1, 19, idur
a4        fof       .122, ifq+k1, 3500, k2, 120, .003, .017, .005, 10, 1, 19, idur
a5        =         a1 + a2 + a3 + a4

          display   a5, .1
          outs      a5, a5
          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_33_1.SCO
; coded: jpg 3/94

; GEN functions
f 1 0 4096 10 1
f 19 0 1024 19 .5 .5 270 .5

; score

;   istart idur ifq
i 1 0      2    100
i 1 +      .    110
e
</CsScore>
</CsoundSynthesizer>
