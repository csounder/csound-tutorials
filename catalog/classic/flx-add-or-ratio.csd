<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-add-or-ratio.csd: Add the Same, Multiply by the Same
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig      poscil    .2, p4
aout      linen     asig, 0, p3, p3
          outs      aout*4.3, aout*4.3
          endin

          instr     2
asig      poscil    .2, p4+p5
aout      linen     asig, 0, p3, p3
          outs      aout*4.3, aout*4.3
          endin

          instr     3
asig      poscil    .2, p4*p5
aout      linen     asig, 0, p3, p3
          outs      aout*4.3, aout*4.3
          endin
</CsInstruments>
<CsScore>
; adding a certain frequency (instr 2)
i 1 0 1 100
i 2 1 1 100 100
i 1 3 1 400
i 2 4 1 400 100
i 1 6 1 800
i 2 7 1 800 100
; applying a certain ratio (instr 3)
i 1 10 1 100
i 3 11 1 100 1.5
i 1 13 1 400
i 3 14 1 400 1.5
i 1 16 1 800
i 3 17 1 800 1.5
</CsScore>
</CsoundSynthesizer>
