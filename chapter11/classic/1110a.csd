<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1110a.csd: Three Carrier-to-Modulator Ratios
; Rajmil Fischman, 1997. From The Csound Book, chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1110                     ; AMPLITUDE MODULATION, TWO WAVEFORMS
kenv      linen     p4, p6, p3, p7           ; ENVELOPE
acarr     oscil     1, p5, p9                ; CARRIER
amod      oscil     1, p8, p10               ; MODULATOR
aoutm     =         acarr*amod               ; MODULATED SIGNAL
          outall    kenv*aoutm               ; OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1             ; sine wave
f2   0  8192  10 1 .8 .7 .6 .5 ; modulator with 5 harmonics

; c/m = 1
; ins   strt  dur  amp   car  atk  dec  mod     cfun  mfun
i 1110  0     2    0.45  300  .3   .3   300     1     2

; c/m = 1.01: beating
; ins   strt  dur  amp   car  atk  dec  mod     cfun  mfun
i 1110  3     2    .     300  .    .    297.03  .     .

; c/m = 1.4142: inharmonic
; ins   strt  dur  amp   car  atk  dec  mod     cfun  mfun
i 1110  6     2    .     300  .    .    212.13  .     .
</CsScore>
</CsoundSynthesizer>
