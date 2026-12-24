<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-phaseq.csd: Phase Quadrature
; Jon Christopher Nelson. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     19                                          ; PHASE QUADRATURE INSTRUMENT p4=PCH p5=AMP p6=CHEBYFn#

i1        =         cpspch(p4)
i2        =         p6+1
k1        line      0, p3, .5
a1        oscili    k1, i1, 2                                   ; f2=COSINE WAVE
a2        tablei    a1, p6, 1, .5                               ; TABLES a1 TO GEN 13, OTHERS NORMALIZE
a3        tablei    a1, i2, 1, .5                               ; TABLES a1 TO GEN 14, OTHERS NORMALIZE
a4        oscili    k1, i1, 1                                   ; f1=SINE WAVE
a5        =         a3*a4
a6        =         a5+a2
k10       expseg    .0001, p3/20, p5, .85*p3, p5*.8, p3/10, .0001 ; AMP ENV
afinal    =         a6*k10
          outall    afinal
          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1  ; 8192 point sine for use with
f 2 0 8193 9 1 1 90  ; 8192 point cosine for use with

; f10-19=GEN 13 with only partials 0 in f10, 1 in f11, etc.
; f10 0 8193 13 1 1  1
; f11 0 8193 13 1 1  0 1
; f12 0 8193 13 1 1  0 0 1
; f13 0 8193 13 1 1  0 0 0 1
; f14 0 8193 13 1 1  0 0 0 0 1
; f15 0 8193 13 1 1  0 0 0 0 0 1
; f16 0 8193 13 1 1  0 0 0 0 0 0 1
; f17 0 8193 13 1 1  0 0 0 0 0 0 0 1
; f18 0 8193 13 1 1  0 0 0 0 0 0 0 0 1
; f19 0 8193 13 1 1  0 0 0 0 0 0 0 0 0 1

; f20-21=alternating + and - strengths for the even harmonics
; F20 0 8193 13 1 1  1 0 -1 0 1 0 -1 0 1 0 -1 0 1 0 -1
; F21 0 8193 13 1 1  1 1 -1 1 1 1 -1 1 1 1 -1 1 1 1 -1

; f22-23=alternating + and - strengths for the odd harmonics
; F22 0 8193 13 1 1  0 1 0 -1 0 1 0 -1 0 1 0 -1 0 1 0 -1
; F23 0 8193 13 1 1  1 1 1 -1 1 1 1 -1 1 1 1 -1 1 1 1 -1

; f25=signification, which is alternating + and - strengths in both the even and
; odd harmonics
; F25 0 8193 13 1 1  1 1 -1 -1 1 1 -1 -1 1 1 -1 -1 1 1 -1 -1

; f30, 32, 34, 36, 38, and 40 use GEN 15 to create GEN 13 and 14 pairs for use in
; the phase quadrature instrument

; f30=even harmonics with no phase shift, odd harmonics with phase shift
f 30 0 8193 15 1 1 1 0 1 0 1 180 1 180 1 0 1 0 1 180 1 180 1 0 1 0 1 180 1 180
; f32=even harmonics no phase shift, odd harmonics with phase shift
f 32 0 8193 15 1 1 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180 1 0 1 180 1 0
; f34=different harmonic strengths and phases
f 34 0 8193 15 1 1 1 0 1 0 .9 180 .5 270 .75 90 .4 45 .2 225 .1 0
; f36=lower harmonics no phase shift, upper harmonics with phase shift
f 36 0 8193 15 1 1 1 0 1 0 .5 0 .9 0 .3 0 .75 0 .2 180 .6 180 .15 180 .5 180 .1 180
; f38=lower harmonics with phase shift, upper harmonics no phase shift
f 38 0 8193 15 1 1 1 180 1 180 .5 180 .9 180 .3 180 .75 180 .2 0 .6 0 .15 0 .5 0 .1 0

i 19 0  5 8.00 .458 30
i 19 5  5 8.00 .458 32
i 19 10 5 8.00 .458 34
i 19 15 5 8.00 .458 36
i 19 20 5 8.00 .458 38
e
</CsScore>
</CsoundSynthesizer>
