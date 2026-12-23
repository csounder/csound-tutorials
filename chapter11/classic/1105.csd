<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1105.csd: White Noise and a Pulse Train
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1105                     ; ENVELOPE-CONTROLLED WHITE NOISE
kenv      linen     p4, p6, p3, p7           ; ENVELOPE
asig      rand      kenv                     ; NOISE SOURCE
          outall    asig                     ; OUTPUT
          endin

          instr     1106                     ; PULSE TRAIN WITH AMPLITUDE ENVELOPE
iinh      =         int(sr/2/p5)             ; MAXIMUM NUMBER OF HARMONICS
kenv      linen     p4, p6, p3, p7           ; ENVELOPE
asig      buzz      kenv, p5, iinh, 1        ; OSCILLATOR
          outall    asig                     ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; white noise
; ins   strt  dur  amp   none  atk  dec
i 1105  0     2    0.27  0     .1   .1
s
; pulse train
; ins   strt  dur  amp  frq  atk  dec
i 1106  1.5   2    0.9  75   .1   .1
</CsScore>
</CsoundSynthesizer>
