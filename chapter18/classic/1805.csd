<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1805.csd: Two Tones that Stay Apart
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1811
asig      oscil     p4, p5, 1
          outall    asig
          endin

          instr     1812
asig      oscil     p4, p5, 2
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine
f2   0  2     10 1 ; two points only

; ins   strt  dur  amp  freq
i 1811  0     5    0.3  240
; ins   strt  dur  amp  freq
i 1812  0     5    0.3  367
</CsScore>
</CsoundSynthesizer>
