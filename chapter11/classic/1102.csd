<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1102.csd: A Variable Waveform Oscillator
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1102                     ; SIMPLE OSCILLATOR WITH AMPLITUDE ENVELOPE
kenv      linen     p4, p6, p3, p7           ; ENVELOPE
asig      oscili    kenv, p5, p8             ; OSCILLATOR
          outall    asig                     ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 500 750 1000 1250 1000 750 500                ; sound 1
f2   0  8192  10 1000 1500 2000 2500 2000 1500 1000            ; sound 2: the same ratios as sound 1
f3   0  8192  10 3500 0 3000 0 2500 0 2000 0 1500 0 1000 0 500 ; sound 3: odd partials only

; sound 1
; ins   strt  dur  amp  frq  atk  dec  fun
i 1102  0     2    0.6  100  .05  0.5  1

; sound 2: same timbre, new pitch
; ins   strt  dur  amp  frq  atk  dec  fun
i 1102  3     2    0.6  110  .05  0.5  2

; sound 3: same pitch, new timbre
; ins   strt  dur  amp  frq  atk  dec  fun
i 1102  6     2    0.6  110  .05  0.5  3
</CsScore>
</CsoundSynthesizer>
