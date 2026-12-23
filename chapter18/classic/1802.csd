<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1802.csd: Portamento from a Control Instrument
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkfr      init      0                           ; INIT FREQUENCY

          instr     1802                        ; CONTROLS INSTR 1803
gkfr      linseg    p5, p3*.1, p6, p3*.9, p6
          endin

          instr     1803
kenv      linen     p4, .01, p3, .01
asig      oscil     kenv, gkfr, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; THREE NOTES FOR THE CONTROL INSTRUMENT
; ins   strt  dur  unused  last  next
i 1802  0     0.4  0       440   440
i 1802  +     .    .       pp6   660
i 1802  +     .    .       pp6   550

; ONE LONG NOTE FOR THE OSCILLATOR
; ins   strt  dur  amp
i 1803  0     1.2  0.3
</CsScore>
</CsoundSynthesizer>
