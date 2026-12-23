<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1110.csd: A Modulator with Five Harmonics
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
f1   0  4096  10 1                 ; sine wave
f2   0  4096  10 1 .95 .86 .77 .68 ; modulator with 5 harmonics

; 440 Hz carrier, 110 Hz modulator: pitched
; ins   strt  dur  amp   car  atk  dec  mod  cfun  mfun
i 1110  0     2    0.45  440  .3   .3   110  1     2

; 440 Hz carrier, 134 Hz modulator: not pitched
; ins   strt  dur  amp   car  atk  dec  mod  cfun  mfun
i 1110  3     2    0.45  440  .3   .3   134  1     2
</CsScore>
</CsoundSynthesizer>
