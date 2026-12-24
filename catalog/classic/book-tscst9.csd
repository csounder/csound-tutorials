<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tscst9.csd: Ring Modulation with Richer Waves
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TSCST9.ORC AMPLITUDE MODULATOR
; (c) Rajmil Fischman, 1997

          instr     10
; ; PARAMETER LIST
; p4 : AMPLITUDE
; p5 : CARRIER
; p6 : ATTACK
; p7 : DECAY
; p8 : MODULATOR FREQUENCY
; p9 : CARRIER FUNCTION TABLE
; p10 : MODULATOR TABLE
kenv      linen     p4, p6, p3, p7  ; ENVELOPE
acarr     oscil     1, p5, p9       ; CARRIER
amod      oscil     1, p8, p10      ; MODULATOR
aoutm     =         acarr*amod      ; MODULATED SIGNAL
          outall    kenv*aoutm      ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; TSCST9.SCO
; (c) Rajmil Fischman, 1997
; CARRIER WAVEFORM
f 1 0 8192 10 1
; MODULATOR WAVEFORM
f 2 0 8192 10 1 .8 .7 .6 .5
;             p3  p4     p5   p6   p7    p8     p9     p10
; Instr start dur amp    carr att  dec   mod    carr   mod
;                                        freq   func   func
i 10 0 2 .458 300 .3 .3 300    1 2
i 10 3 2 .    300 .  .  297.03 . .
i 10 6 2 .    300 .  .  212.13 . .
e
</CsScore>
</CsoundSynthesizer>
