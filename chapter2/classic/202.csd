<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 202.csd: A Table-Lookup Oscillator: phasor and tablei
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     202                      ; TABLE-LOOKUP OSCILLATOR - PHASOR/TABLEI
kenv      linseg    0, .05, p4, p3-.1, p4*.8, .05, 0
aphase    phasor    p5                       ; PHASES 0-1 P5 TIMES-PER-SECOND
ilength   =         ftlen(p6)                ; DETERMINE LENGTH OF F-TABLE
aphase    =         aphase*ilength           ; STEP THROUGH ENTIRE TABLE
asig      tablei    aphase, p6               ; READ TABLE NUMBER FROM P6
          outall    asig*kenv                ; IMPOSE ENVELOPE
          endin
</CsInstruments>
<CsScore>
f2   0  8192  10 1                                                          ; sine
f3   0  513   10 1 .5 .333 .25 .2 .166 .143 .125 .111 .1 .0909 .0833 .077   ; sawtooth, 13 harmonics at 1/harmonic number
f4   0  513   10 1 0 .333 0 .2 0 .143 0 .111 0 .0909 0 .077 0 .0666 0 .0588 ; square, odd harmonics to the 17th
f5   0  513   10 .8 .9 .95 .96 1 .91 .8 .75 .6 .42 .5 .4 .33 .28 .2 .15     ; pulse (trumpet?)
f6   0  8192  9 1 1 90                                                      ; cosine: a sine that starts at 90 degrees
f7   0  513   9 1 1 0 3 .333 180 5 .2 0 7 .143 180 9 .111 0                 ; triangle
f8   0  513   9 .5 1 0                                                      ; half of a sine
f9   0  1024  -19 1 .5 270 .5                                               ; quasi-Gaussian, 0 to 1
f10  0  8192  9 .75 1 0 2.25 1 0                                            ; inharmonic, cycle offset cancellation
f11  0  8192  9 1.66 1 0 3.33 1 0                                           ; inharmonic, cycle offset cancellation
f12  0  8192  9 1.25 1 0 4.25 1 180                                         ; inharmonic, inverse phase cancellation
f13  0  8192  9 21 1 0 22 1 0 25 1 0 27 1 0 31 1 0 33 1 0 34 1 0 35 1 0     ; partials 21, 22, 25, 27, 31, 33, 34, 35
f14  0  4096  11 10 1 .9                                                    ; pulse train
f15  0  512   7 1 512 -1                                                    ; sawtooth, drawn
f16  0  1024  7 1 512 1 0 -1 512 -1                                         ; square, drawn

; sine
; ins  strt  dur  amp  frq  fun
i 202  0     1    0.6  440  2

; sawtooth, 13 harmonics at 1/harmonic number
; ins  strt  dur  amp  frq  fun
i 202  2     .    .    .    3

; square, odd harmonics to the 17th
; ins  strt  dur  amp  frq  fun
i 202  4     .    .    .    4

; pulse (trumpet?)
; ins  strt  dur  amp  frq  fun
i 202  6     .    .    .    5

; cosine: a sine that starts at 90 degrees
; ins  strt  dur  amp  frq  fun
i 202  8     .    .    .    6

; triangle
; ins  strt  dur  amp  frq  fun
i 202  10    .    .    .    7

; half of a sine
; ins  strt  dur  amp  frq  fun
i 202  12    .    .    .    8

; quasi-Gaussian, 0 to 1
; ins  strt  dur  amp  frq  fun
i 202  14    .    .    .    9

; inharmonic, cycle offset cancellation
; ins  strt  dur  amp  frq  fun
i 202  16    .    .    .    10

; inharmonic, cycle offset cancellation
; ins  strt  dur  amp  frq  fun
i 202  18    .    .    .    11

; inharmonic, inverse phase cancellation
; ins  strt  dur  amp  frq  fun
i 202  20    .    .    .    12

; partials 21, 22, 25, 27, 31, 33, 34, 35
; ins  strt  dur  amp  frq  fun
i 202  22    .    .    .    13

; pulse train
; ins  strt  dur  amp  frq  fun
i 202  24    .    .    .    14

; sawtooth, drawn
; ins  strt  dur  amp  frq  fun
i 202  26    .    .    .    15

; square, drawn
; ins  strt  dur  amp  frq  fun
i 202  28    .    .    .    16
</CsScore>
</CsoundSynthesizer>
