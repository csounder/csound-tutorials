<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1112.csd: A Simple Waveshaper
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1112                     ; SIMPLE WAVESHAPING
ioffset   =         ftlen(p9)/2-1            ; OFFSET
kenv      linen     p4, p6, p3, p7           ; ENVELOPE
ain       oscil     ioffset, p5, p8          ; INPUT
awsh      tablei    ain, p9, 0, ioffset      ; WAVESHAPING VALUE
          outall    kenv*awsh                ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                   ; sine wave
f2   0  8192  7 -1 8192 1                                            ; no distortion
f3   0  8192  9 0.5 1 270                                            ; close to linear
f4   0  8192  7 -1 2048 -1 0 0.3 2048 0 0 -0.5 2048 0 0 0.8 2048 0.8 ; heavy distortion

; linear
; ins   strt  dur  amp  frq  atk  dec  ofun  wfun
i 1112  0     1    0.6  440  .1   .1   1     2

; close to linear
; ins   strt  dur  amp  frq  atk  dec  ofun  wfun
i 1112  1.5   1    .    .    .1   .1   1     3

; heavy distortion
; ins   strt  dur  amp  frq  atk  dec  ofun  wfun
i 1112  3     1    .    .    .1   .1   1     4
</CsScore>
</CsoundSynthesizer>
