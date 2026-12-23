<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-10_02_1.csd: Noise from randi
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        10_02_1.ORC
; timbre:       various controlled noise spectra
; synthesis:    Random Number Generation(10)
; RANDI(03)
; LINEN envelope(1)
; notes:        serves to produce input files for PLUCK
; coded:        jpg 10/93

          instr     1  ; *****************************************************************
idur      =         p3
iamp      =         p4
ifr       =         p5
irise     =         .4
idec      =         .4

k1        linen     iamp, irise, idur, idec
a1        randh     k1, ifr
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 10_02_1.SCO
; coded: jpg 10/93

; score
; RANDI
;        idur  iampr    ifr
i 1 0 1 .244 10000
i 1 + . .    5000
i 1 . . .    2500
i 1 . . .    2000
i 1 . . .    1000
i 1 . . .    500
i 1 . . .    250
i 1 . . .    125
i 1 . . .    50
i 1 . . .    25

e
</CsScore>
</CsoundSynthesizer>
