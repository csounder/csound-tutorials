<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tscst13.csd: FM: The Index
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TSCST13.ORC    FM SYNTHESIS INSTRUMENT USING FOSCIL
; (c) Rajmil Fischman, 1997

          instr     14
; ; PARAMETER LIST
; p4 : AMPLITUDE
; p5 : FREQUENCY
; p6 : CARRIER/FREQUENCY
; p7 : MODULATOR/FREQUENCY
; p8 : INDEX
; p9 : OSCILLATOR FUNCTION (USUALLY A SINE WAVE)
kenv      linen     p4, .1, p3, .1            ; ENVELOPE (ATTACK = DECAY = .1 SEC)
aout      foscili   kenv, p5, p6, p7, p8, p9  ; FM OSCILLATOR
          outall    aout                      ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; Tscst13.sco   modulation with various index values
; CARRIER=150 HZ, MODULATOR=212 HZ
; (c) Rajmil Fischman, 1997

; OSCILLATOR FUNCTION: SINEWAVE
f 1 0 8192 10 1
;            p3  p4    p5   p6   p7   p8    p9
; INST START DUR AMP  FREQ CARR MOD  INDEX FUNC
i 14   0     2   .458 150  1    2.12 0     1  ; I=0
i 14   3     .   .    .    .    .    1     .  ; I=1
i 14   6     .   .    .    .    .    2     .  ; I=2
i 14   9     .   .    .    .    .    3     .  ; I=3
i 14   12    .   .    .    .    .    4     .  ; I=4
e
</CsScore>
</CsoundSynthesizer>
