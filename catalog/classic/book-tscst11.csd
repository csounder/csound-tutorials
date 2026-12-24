<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tscst11.csd: Waveshaper, Three Tables
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TSCST11.ORC  WAVESHAPER
; (c) Rajmil Fischman, 1997

          instr     12                   ; BASIC WAVESHAPING INSTRUMENT
; ;PARAMETER LIST
; p4 : AMPLITUDE
; p5 : FREQUENCY
; p6 : ATTACK
; p7 : DECAY
; p8 : OSCILLATOR FUNCTION
; p9 : WAVESHAPING FUNCTION
ioffset   =         ftlen(p9)/2-1        ; OFFSET
kenv      linen     p4, p6, p3, p7       ; ENVELOPE
ain       oscil     ioffset, p5, p8      ; INPUT
awsh      tablei    ain, p9, 0, ioffset  ; WAVESHAPING VALUE
          outall    kenv*awsh            ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; TSCST11.SCO
; (c) Rajmil Fischman, 1997
; INPUT OSCILLATOR: SINWAVE
f 1 0 8192 10 1
; WAVESHAPING FUNCTIONS
; NO DISTORTION (LINEAR)
f 2 0 8192 7 -1 8192 1
; Close to linear function (second half of cosine)
f 3 0 8192 9 0.5 1 270
; Heavier distortion (discontinuous function)
f 4 0 8192 7 -1 2048 -1 0 0.3 2048 0 0 -0.5 2048 0 0 0.8 2048 0.8
;             p3   p4    p5   p6     p7    p8   p9
; Instr start dur  amp   freq attack decay osc  wsh
; FUNC FUNC
i 12 0   1 .61 440 .1 .1 1 2
i 12 1.5 1 .   .   .1 .1 1 3
i 12 3   1 .   .   .1 .1 1 4
e
</CsScore>
</CsoundSynthesizer>
