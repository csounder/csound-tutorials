<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1812.csd: An Instrument that Modulates Itself
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1825
          setksmps  8                           ; THE SIGNAL COMES BACK AFTER 8 SAMPLES
afb       init      0                           ; INITIAL VALUE
kline     line      0, p3, 1
aosc      oscil     1, p5*(1+kline*afb), 1
asig      linen     aosc, 0.07, p3, 0.075
          outall    asig*p4
afb       =         asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; ins   strt  dur  amp  freq
i 1825  0     3    0.6  400
i 1825  +     .    .    75
i 1825  +     .    .    135
</CsScore>
</CsoundSynthesizer>
