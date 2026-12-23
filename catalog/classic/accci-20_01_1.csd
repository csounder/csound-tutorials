<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-20_01_1.csd: Bare FM
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     20_01_1.ORC
; synthesis: FM(20),
; simple FM (01), basic design(1)
; source:    Chowning (1973)
; coded:     jpg 8/92

          instr     1                     ; *****************************************************************
idur      =         p3
iamp      =         p4
ifq1      =         p5
if1       =         1
imax      =         p6
ifq2      =         p7
if2       =         1
amod      oscili    imax*ifq2, ifq2, if2  ; modulator
aenv      linen     iamp, .1, idur, .1    ; prevent clicks
a1        oscili    aenv, ifq1+amod, if1  ; carrier
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 20_01_1.SCO
; coded: jpg 8/92

; GEN functions
; carrier
f 1 0 512 10 1

; score
;       idur iamp   ifq1  imax  ifq2                             c:m = 1:1
i 1 1 1 .244 200 1 200
i 1 + . .    .   2 .
i 1 . . .    .   3 .
i 1 . . .    .   4 .
i 1 . . .    .   5 .

s
; section 2
;       idur iamp   ifq1  imax  ifq2                             c:m = 1:2
i 1 1 1 .244 200 1 400
i 1 + . .    .   2 .
i 1 . . .    .   3 .
i 1 . . .    .   4 .
i 1 . . .    .   5 .
s
; section 3
;       idur iamp   ifq1  imax  ifq2                             c:m = 1:3
i 1 1 1 .244 200 1 600
i 1 + . .    .   2 .
i 1 . . .    .   3 .
i 1 . . .    .   4 .
i 1 . . .    .   5 .
s
; section 4
;       idur iamp   ifq1  imax  ifq2          c:m = 1:1, 1:2, 1:3, 1:4, 1:5
i 1 1 1 .244 200 1 200
i 1 + . .    .   . 400
i 1 . . .    .   . 600
i 1 . . .    .   . 800
i 1 . . .    .   . 1000
e
</CsScore>
</CsoundSynthesizer>
