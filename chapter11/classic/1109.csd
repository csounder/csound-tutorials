<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1109.csd: Sinewave Times Sinewave
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1108                     ; PLAYS PURE SINEWAVES
kenv      linen     p4, p6, p3, p7           ; ENVELOPE
asig      oscili    kenv, p5, p8             ; OSCILLATOR
          outall    asig                     ; OUTPUT
          endin

          instr     1109                     ; SIMPLE AMPLITUDE MODULATION
kenv      linen     p4, p6, p3, p7           ; ENVELOPE
acarr     oscili    1, p5, p9                ; CARRIER
amod      oscili    1, p8, p9                ; MODULATOR
asig      =         acarr*amod               ; MODULATION
          outall    kenv*asig                ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; carrier 400 Hz, modulator 10 Hz: one, the other, the product
; ins   strt  dur  amp   frq  atk  dec  fun
i 1108  0     2    0.45  400  .3   .3   1
i 1108  3     2    0.45  10   .3   .3   1
; ins   strt  dur  amp   car  atk  dec  mod  fun
i 1109  6     2    0.75  400  .3   .3   10   1
s
; carrier 400 Hz, modulator 170 Hz
; ins   strt  dur  amp   frq  atk  dec  fun
i 1108  1     2    0.45  400  .3   .3   1
i 1108  4     2    0.45  170  .3   .3   1
; ins   strt  dur  amp   car  atk  dec  mod  fun
i 1109  7     2    0.75  400  .3   .3   170  1
s
; carrier 400 Hz, modulator 385 Hz
; ins   strt  dur  amp   frq  atk  dec  fun
i 1108  1     2    0.45  400  .3   .3   1
i 1108  4     2    0.45  385  .3   .3   1
; ins   strt  dur  amp   car  atk  dec  mod  fun
i 1109  7     2    0.75  400  .3   .3   385  1
</CsScore>
</CsoundSynthesizer>
