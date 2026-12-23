<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1806.csd: Two Tones that Fuse
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkvib     init      0

          instr     1813                        ; VIBRATO
kline     line      p5, p3, p6                  ; FROM p5 TO p6 IN p3
kvb       oscil     1, kline, 1
gkvib     =         kvb*0.01                    ; CHANGE RANGE
          endin

          instr     1814
asig      oscil     p4, p5*(1+gkvib), 1
          outall    asig
          endin

          instr     1815
asig      oscil     p4, p5*(1+gkvib), 2
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine
f2   0  2     10 1 ; two points only

; THE VIBRATO
; ins   strt  dur  unused  rate1  rate2
i 1813  0     5    0       3.00   6.00

; THE TWO TONES
; ins   strt  dur  amp  freq
i 1814  0     5    0.3  240
; ins   strt  dur  amp  freq
i 1815  0     5    0.3  367
</CsScore>
</CsoundSynthesizer>
