<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; etude1.csd - A Six Instrument Orchestra
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     101                  ; SIMPLE OSCIL
a1        oscil     0.3, 440, 1
          outall    a1
          endin

          instr     102                  ; SIMPLE FM
a1        foscil    0.3, 440, 1, 2, 3, 1  ; simple 2 operator fm opcode
          outall    a1
          endin

          instr     103                  ; SIMPLE BUZZ
a1        buzz      0.3, 440, 10, 1  ; variable pulse train
          outall    a1
          endin

          instr     104                  ; SIMPLE WAVEGUIDE
a1        pluck     0.3, 440, 440, 2, 1  ; karplus-strong plucked string
          outall    a1
          endin

          instr     105                  ; SIMPLE GRANULAR
a1        grain     0.15, 440, 55, 0.15, 10, .05, 1, 3, 1  ; asynchronous granular synthesis
          outall    a1
          endin

          instr     106                  ; SIMPLE WAVETABLE
a1        loscil    0.3, 440, 4, 440  ; sample-based looping oscillator
          outall    a1
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f2   0  4096  10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062 ; sawtooth, first 16 harmonics
f3   0  4097  20 2 1                                                           ; Hanning window
f4   0  0     1 "sing.aif" 0 0 0                                               ; male voice singing "la"

; instr 101: Simple Oscil
; ins  strt  dur
i 101  0     3

; instr 102: Simple FM
; ins  strt  dur
i 102  4     3

; instr 103: Simple Buzz
; ins  strt  dur
i 103  8     3

; instr 104: Simple Waveguide
; ins  strt  dur
i 104  12    3

; instr 105: Simple Granular
; ins  strt  dur
i 105  16    3

; instr 106: Simple Wavetable
; ins  strt  dur
i 106  20    2.3

</CsScore>
</CsoundSynthesizer>
