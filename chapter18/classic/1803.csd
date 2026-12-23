<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1803.csd: Two Control Instruments: Portamento and Vibrato
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkfr      init      0                           ; INITIAL FREQUENCY
gklfo     init      0                           ; INITIAL LFO VALUE

          instr     1804
gkfr      linseg    p5, p3*.1, p6, p3*.9, p6
          endin

          instr     1805
gklfo     oscil     p4, p5, 1
          endin

          instr     1806
kenv      linen     p4, 0.01, p3, 0.01
asig      oscil     kenv, gkfr*(1+gklfo), 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; FREQUENCY
; ins   strt  dur  unused  last  next
i 1804  0     0.4  0       440   440
i 1804  +     .    .       pp6   660
i 1804  +     .    .       pp6   550

; VIBRATO
; ins   strt  dur  depth  rate
i 1805  0     1.2  0.14   4.5

; OSCILLATOR
; ins   strt  dur  amp
i 1806  0     1.2  0.3
</CsScore>
</CsoundSynthesizer>
