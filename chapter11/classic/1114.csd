<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1114.csd: Static FM with Five Index Values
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

; carrier 100 Hz, modulator 212 Hz, index 0 to 4
; ins   strt  dur  amp   frq  car  mod   ndx  fun
i 1114  0     2    0.45  100  1    2.12  0    1
i 1114  3     .    .     .    .    .     1    .
i 1114  6     .    .     .    .    .     2    .
i 1114  9     .    .     .    .    .     3    .
i 1114  12    .    .     .    .    .     4    .
</CsScore>
</CsoundSynthesizer>
