<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-43_01_2.csd: Buzz with expon
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        43_01_2.ORC
; synthesis:    (g)buzz(43)
; basic instrument(01)
; EXPON envelope(2)
; coded:        jpg 10/93

          instr     1  ; *****************************************************************
idur      =         p3
iamp      =         p4
ifqc      =         p5
inmh      =         int(sr/2/ifqc)

aenv      expon     iamp, idur, .0001
asrc      buzz      aenv, ifqc, inmh, 1
          outall    asrc/32768
          endin
</CsInstruments>
<CsScore>
; ACCCI: 43_01_2.SCO
; coded: jpg 10/93

; GEN functions
f 1 0 8193 10 1

; score

;        idur  iamp  ifqc
i 1 0 1 8000 55
i 1 + . .    110
i 1 . . .    440
i 1 . . .    1760
i 1 . . .    3520
i 1 . . .    7040

e
</CsScore>
</CsoundSynthesizer>
