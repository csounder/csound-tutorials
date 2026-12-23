<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3907.csd: Phase Quadrature
; Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     19                ; PHASE QUADRATURE
i1        =         cpspch(p4)
i2        =         p6+1              ; THE GEN14 PARTNER OF THE TABLE
k1        line      0, p3, .5         ; THE DISTORTION INDEX
a1        oscili    k1, i1, 2         ; COSINE
a2        tablei    a1, p6, 1, .5     ; GEN13 SPECTRUM
a3        tablei    a1, i2, 1, .5     ; GEN14 SPECTRUM
a4        oscili    k1, i1, 1         ; SINE
a5        =         a3*a4
a6        =         a5+a2
k10       expseg    .0001, p3/20, p5, .85*p3, p5*.8, p3/10, .0001 ; AMP ENV
afinal    =         a6*k10
          outall    afinal
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                                      ; SINE
f2   0  8193  9 1 1 90                                                                  ; COSINE
f30  0  8193  15 1 1 1 0 1 0 1 180 1 180 1 0 1 0 1 180 1 180 1 0 1 0 1 180 1 180        ; GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
f32  0  8193  15 1 1 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180 1 0    ; GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
f34  0  8193  15 1 1 1 0 1 0 .9 180 .5 270 .75 90 .4 45 .2 225 .1 0                     ; GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
f36  0  8193  15 1 1 1 0 1 0 .5 0 .9 0 .3 0 .75 0 .2 180 .6 180 .15 180 .5 180 .1 180   ; GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
f38  0  8193  15 1 1 1 180 1 180 .5 180 .9 180 .3 180 .75 180 .2 0 .6 0 .15 0 .5 0 .1 0 ; GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES

; ins  strt  dur  pch   amp  func
i 19   0     5    8.00  0.5  30
i 19   5     5    8.00  0.5  32
i 19   10    5    8.00  0.5  34
i 19   15    5    8.00  0.5  36
i 19   20    5    8.00  0.5  38
</CsScore>
</CsoundSynthesizer>
