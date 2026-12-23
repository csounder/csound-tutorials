<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1114a.csd: Three Carrier-to-Modulator Ratios in FM
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1114                     ; SIMPLE STATIC FM
kenv      linen     p4, .1, p3, .1           ; ENVELOPE
asig      foscili   kenv, p5, p6, p7, p8, p9 ; FM OSCILLATOR
          outall    asig                     ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; c/m = 1
; ins   strt  dur  amp   frq     car  mod    ndx  fun
i 1114  0     2    0.45  80      1    1      2    1

; c/m = 13/19: the fundamental is 6 Hz, too low to hear
; ins   strt  dur  amp   frq     car  mod    ndx  fun
i 1114  3     .    .     6.1538  13   19     .    .

; c/m = 1.4142: inharmonic
; ins   strt  dur  amp   frq     car  mod    ndx  fun
i 1114  6     .    .     80      1    .7071  .    .
</CsScore>
</CsoundSynthesizer>
