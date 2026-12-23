<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1808a.csd: A Probability Mask
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkmin     init      0
gkmax     init      0

          instr     1826                        ; THE MASK: TWO CURVES FOR THE WHOLE PIECE
gkmin     linseg    0, p3*.4, .5, p3*.3, .5, p3*.3, .1
gkmax     linseg    .1, p3*.4, .9, p3*.3, .55, p3*.3, 1
          endin

          instr     1827                        ; TWELVE NOTES A SECOND, INSIDE THE MASK
kgate     metro     12
krnd1     rand      .5, .3                      ; FROM -.5 TO .5
krnd2     =         krnd1+.5                    ; BIAS FROM 0 TO 1
kmsk      =         krnd2*(gkmax-gkmin)+gkmin
          schedkwhen kgate, 0, 0, 1828, 0, .3, p4, 6+4*kmsk, kmsk
          endin

          instr     1828                        ; ONE NOTE
kenv      expseg    p4, p3, .0005
asig      foscili   kenv, cpsoct(p5), 1, 1, 1+p6*2, 1
          outch     1, asig*sqrt(1-p6), 2, asig*sqrt(p6)
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; ins   strt  dur
i 1826  0     20
; ins   strt  dur   amp
i 1827  0     19.6  .25
</CsScore>
</CsoundSynthesizer>
