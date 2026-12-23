<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1101.csd: A Simple Oscillator with an Envelope
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1101                     ; SIMPLE OSCILLATOR
kenv      linen     p4, 0.1, p3, 0.2         ; ENVELOPE
asig      oscili    kenv, p5, p6             ; OSCILLATOR
          outall    asig                     ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                              ; sine wave
f2   0  8192  10 .24 .64 .88 .76 .06 .5 .24 .08 ; bassoon-like wave

; the eight components, one at a time
; ins   strt  dur   amp    frq      fun
i 1101  0     1.5   0.072  123.47   1
i 1101  2     .     0.192  246.94   .
i 1101  4     .     0.264  370.41   .
i 1101  6     .     0.228  493.88   .
i 1101  8     .     0.018  617.35   .
i 1101  10    .     0.15   740.82   .
i 1101  12    .     0.072  864.29   .
i 1101  14    .     0.024  987.76   .
s
; the components piling up
; ins   strt  dur   amp    frq      fun
i 1101  2     12    0.072  123.47   1
i 1101  3.5   10.5  0.192  246.94   .
i 1101  5     9     0.264  370.41   .
i 1101  6.5   7.5   0.228  493.88   .
i 1101  8     6     0.018  617.35   .
i 1101  9.5   4.5   0.15   740.82   .
i 1101  11    3     0.072  864.29   .
i 1101  12.5  1.5   0.024  987.76   .
s
; a bassoon-like tune: The Sorcerer's Apprentice
; ins   strt  dur   amp    frq      fun
i 1101  2     3     0.9    123.47   2
i 1101  5     .6    .      184.997  .
i 1101  5.6   .2    .      92.498   .
i 1101  5.8   .2    .      103.826  .
i 1101  6     .2    .      116.54   .
i 1101  6.2   .4    .      123.47   .
i 1101  6.6   .2    .      146.832  .
i 1101  6.8   .4    .      123.47   .
i 1101  7.2   .2    .      146.832  .
i 1101  7.4   .2    .      138.591  .
i 1101  7.6   .2    .      123.47   .
i 1101  7.8   .2    .      116.54   .
i 1101  8     .6    .      123.47   .
</CsScore>
</CsoundSynthesizer>
