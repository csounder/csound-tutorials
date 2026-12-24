<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tscst7.csd: Sidebands, Alone and Together
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TSCST7.ORC AMPLITUDE MODULATOR
; (c) Rajmil Fischman, 1997

          instr     8               ; USED TO PLAY PURE SINEWAVES
; ; PARAMETER LIST
; p4 :amplitude
; p5 :carrier
; p6 :attack
; p7 :decay
; p8 :function table
kenv      linen     p4, p6, p3, p7  ; ENVELOPE
aout      oscili    kenv, p5, p8    ; OSCILLATOR
; ; OUTPUT
          outall    aout
          endin

          instr     9               ; SIDEBANDS ONLY
; ; PARAMETER LIST
; p4 : amplitude
; p5 : carrier
; p6 : attack
; p7 : decay
; p8 : modulator
; p9 : function
kenv      linen     p4, p6, p3, p7  ; ENVELOPE
acarr     oscili    1, p5, p9       ; CARRIER
amod      oscili    1, p8, p9       ; MODULATOR
aout      =         acarr*amod      ; MODULATION
          outall    kenv*aout       ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; Tscst7.sco  sinewave modulating sinewave
; (c) Rajmil Fischman, 1997
; SINEWAVE
f 1 0 8192 10 1

; SECTION 1      CARRIER 400 hz, MODULATOR 10 hz
;             p3  p4     p5    p6     p7    p8
; INSTR START DUR AMP  FREQ ATTACK DECAY FUNC
i 8     0     2   .458 400  .3     .3    1
i 8     3     2   .458 10   .3     .3    1
;             p3  p4     p5    p6     p7    p8   p9
; Instr start dur amp    carr  attack decay mod  mod
;                        freq               freq func
i 9 6 2 .763 400 .3 .3 10 1
s
; SECTION 2      CARRIER 400 hz, MODULATOR 170 hz
;             p3  p4     p5    p6     p7    p8
; INSTR START DUR AMP  FREQ ATTACK DECAY FUNC
i 8     1     2   .458 400  .3     .3    1
i 8     4     2   .458 170  .3     .3    1
;             p3  p4     p5    p6     p7    p8   p9
; Instr start dur amp    carr  attack decay mod  mod
;                        freq               freq func
i 9 7 2 .763 400 .3 .3 170 1
s
; Section 3      carrier 400 hz, modulator 385 hz
;             p3  p4     p5    p6     p7    p8
; INSTR START DUR AMP  FREQ ATTACK DECAY FUNC
i 8     1     2   .458 400  .3     .3    1
i 8     4     2   .458 385  .3     .3    1
;             p3  p4     p5    p6     p7    p8   p9
; Instr start dur amp    carr  attack decay mod  mod
;                        freq               freq func
i 9 7 2 .763 400 .3 .3 385 1
e
</CsScore>
</CsoundSynthesizer>
