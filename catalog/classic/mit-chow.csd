<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-chow.csd: Chowning's Wood Drum
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        oscil     1, 1/p4, p8       ; F1 FUNCTION IN FN(p8)
k2        oscil     1, 1/p4, p9       ; F2 FUNCTION IN FN(p9)
a1        oscil     k2*p6*p7, p6, 1   ; MODULATING OSCILATOR
a2        oscil     k1*p10, p5+a1, 1  ; CARRIER OSCILATOR
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 1025 10 1
f 2 0 1025 5 1 1025 .004
f 3 0 1025 7 .8 100 1 400 .3 525 0
f 4 0 1025 7 1 150 0 875 0
f 5 0 1025 7 0 100 1 100 .8 725 .7 100 0
;     st   segdur    totdur    fc   fm   imax F1(fc)    F2(fm)    AMP

; BELL
i 1 0 15 15 200 280 10 2 2 .854

; WOOD-DRUM
; I1  0    .25  .25  80   55   25   3    4    10000
; I1  1.5  .    .    160  110  25   3    4    10000
; I1  3    .    .    240  220  25   3    4    10000

; BRASS
; I1  0    .6   .6   440  440  5    5    5    10000
; I1  1.5  2    2    .    .    .    .    .    .

e
</CsScore>
</CsoundSynthesizer>
