<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2002.csd: A Simple Oscillator with Four Waveforms
; R. Erik Spjut. From The Csound Book, chapter 20. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2002              ; SIMPLE 440 HZ OSCILLATOR
aprd      oscil     .98, 440, p4
          outall    aprd
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                       ; one period of a sine wave
f2   0  8192  10 1 0.5 0.333 0.25 0.2 0.1667 0.1429 0.125 0.111 0.1      ; one period of an approximate sawtooth wave
f3   0  8192  10 1 0 0.333 0 0.2 0 0.1429 0 0.111 0                      ; one period of an approximate square wave
f4   0  8192  10 1 0 -0.111 0 0.04 0 -0.0204 0 0.0123 0 -0.0083 0 0.0059 ; one period of an approximate triangle wave

; SINE
; ins   strt  dur  wave
i 2002  0     5    1

; SAWTOOTH
; ins   strt  dur  wave
i 2002  6     5    2

; SQUARE
; ins   strt  dur  wave
i 2002  12    5    3

; TRIANGLE
; ins   strt  dur  wave
i 2002  18    5    4
</CsScore>
</CsoundSynthesizer>
