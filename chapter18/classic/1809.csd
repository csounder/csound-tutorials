<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1809.csd: A Simple FM Instrument
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1820
igm       =         1.618
klin      line      3, p3, 0
afm1      foscil    1, p5, 1, p5*igm, klin, 1
asig      linen     afm1, 0.01, p3, 0.04
          outall    asig*p4
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; ins   strt  dur  amp  freq
i 1820  0     3    0.6  125
</CsScore>
</CsoundSynthesizer>
