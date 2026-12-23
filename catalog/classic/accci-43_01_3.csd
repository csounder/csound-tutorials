<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-43_01_3.csd: Buzz with expseg
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        43_01_3.ORC
; synthesis:    (g)buzz(43)
; basic instrument(01)
; EXPSEG envelope(3)
; coded:        jpg 10/93

          instr     1  ; *****************************************************************
idur      =         p3
iamp      =         p4
ifqc      =         p5
inmh      =         p6

aenv      expseg    .1, 1/10*idur, iamp, 9/10*idur, .1
asrc      buzz      aenv, ifqc, inmh, 1
          outall    asrc/32768
          endin
</CsInstruments>
<CsScore>
; ACCCI: 43_01_3.SCO
; coded: jpg 10/93

; GEN functions
f 1 0 8193 10 1

; score

;        idur   iamp   ifqc    inh
i 1 0 2 8000 125 5
i 1 + . .    .   10
i 1 . . .    .   15
i 1 . . .    .   20
i 1 . . .    .   40
e
</CsScore>
</CsoundSynthesizer>
