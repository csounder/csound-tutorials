<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1801.csd: Portamento with One Instrument
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1801
kfr       linseg    p5, p3*.1, p6, p3*.9, p6    ; p5 = FREQ OF LAST NOTE
asig      oscil     p4, kfr, 1                  ; p6 = FREQ FOR THIS NOTE
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; ins   strt  dur  amp  last  next
i 1801  0     0.4  0.3  440   440
i 1801  +     .    .    pp6   660
i 1801  +     .    .    pp6   550
</CsScore>
</CsoundSynthesizer>
