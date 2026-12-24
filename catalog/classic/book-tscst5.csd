<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-tscst5.csd: Noise and Pulses
; Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; TSCST5.ORC   Use of RAND and BUZZ
; (c) Rajmil Fischman, 1997

          instr     5                  ; USES RAND TO GENERATE WHITE NOISE
; ; PARAMETER LIST
; P4  : AMPLITUDE
; P5  : NOT USED
; P6  : ATTACK
; P7  : DECAY
kenv      linen     p4, p6, p3, p7     ; ENVELOPE
aout      rand      kenv               ; NOISE SOURCE
          outall    aout               ; OUTPUT
          endin

          instr     6                  ; USES BUZZ TO GENERATE A TRAIN OF PULSES
; ;PARAMETER LIST
; p4  : amplitude
; p5  : fundamental
; p6  : attack
; p7  : decay
inh1      =         int(sr/2/p5)       ; MAXIMUM NUMBER OF HARMONICS
kenv      linen     p4, p6, p3, p7     ; ENVELOPE
aout      buzz      kenv, p5, inh1, 1  ; OSCILLATOR
          outall    aout               ; OUTPUT
          endin
</CsInstruments>
<CsScore>
; Tscst5.sco   noise and train of pulses generators
; (c) Rajmil Fischman, 1997
; SINEWAVE
f 1 0 8192 10 1
; NOISE with RAND
;             p3   p4    p5     p6     p7
; INSTR START DUR AMP  UNUSED ATTACK DECAY
i 5     0     2   .275 0      .1     .1
s
; TRAIN of PULSES with BUZZ
;             p3   p4    p5     p6     p7
; INSTR START DUR AMP  FREQ ATTACK DECAY
i 6     1.5   2   .916 75   .1     .1
e
</CsScore>
</CsoundSynthesizer>
