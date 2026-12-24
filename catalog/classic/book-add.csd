<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-add.csd: Ten Partials
; Eduardo Reck Miranda. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; add.orc
          instr     1
; PARTIAL 1
kenv1     expon     1, p3, 0.000976
a1        oscili    kenv1*p4, p5*0.56, 1
; PARTIAL 2
kenv2     expon     0.67, p3*0.9, 0.000976
a2        oscili    kenv2*p4, p5*0.56+1, 1
; PARTIAL 3
kenv3     expon     1, p3*0.65, 0.000976
a3        oscili    kenv3*p4, p5*0.92, 1
; PARTIAL 4
kenv4     expon     1.8, p3*0.55, 0.000976
a4        oscili    kenv4*p4, p5*0.92+1.7, 1
; PARTIAL 5
kenv5     expon     2.67, p3*0.325, 0.000976
a5        oscili    kenv5*p4, p5*1.19, 1
; PARTIAL 6
kenv6     expon     1.67, p3*0.35, 0.000976
a6        oscili    kenv6*p4, p5*1.7, 1
; PARTIAL 7
kenv7     expon     1.46, p3*0.25, 0.000976
a7        oscili    kenv7*p4, p5*2, 1
; PARTIAL 8
kenv8     expon     1.33, p3*0.2, 0.000976
a8        oscili    kenv8*p4, p5*2.74, 1
; PARTIAL 9
kenv9     expon     1.33, p3*0.15, 0.000976
a9        oscili    kenv9*p4, p5*3, 1
; PARTIAL 10
kenv10    expon     1, p3*0.1, 0.000976
a10       oscili    kenv10*p4, p5*3.76, 1
; PARTIAL 11
kenv11    expon     1.33, p3*0.075, 0.000976
a11       oscili    kenv11*p4, p5*4.07, 1
asig      =         (a1+a2+a3+a4+a5+a6+a7+a8+a9+a10+a11)/11
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; add.sco
f 1 0 4096 10 1
i 1 0 3 .305 440.00
i 1 3 3 .458 697.45
i 1 6 3 .61  567.43
e
</CsScore>
</CsoundSynthesizer>
