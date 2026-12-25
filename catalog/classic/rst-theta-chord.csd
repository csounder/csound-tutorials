<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-theta-chord.csd: Theta Beats in Two Octaves
; Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
aL        oscil     .153, 243.75, 1
          outall    aL
          endin

          instr     2
aR        oscil     .153, 240, 1
          outall    aR
          endin

          instr     3
aRL       oscil     .153, 480, 1
          outall    aRL
          endin

          instr     4
aRR       oscil     .153, 483.75, 1
          outall    aRR
          endin

          instr     5
aC        oscil     .153, 123.75, 1
          outall    aC
          endin

          instr     6
aLFE1     oscil     .153, 60, 1
          outall    aLFE1
          endin

          instr     7
aLFE2     oscil     .153, 63.75, 1
          outall    aLFE2
          endin
</CsInstruments>
<CsScore>
; Function 1 uses the GEN10 subroutine to compute a sine wave
f 1 0 65536 10 1

; inst start duration
i 1 0 30
i 2 0 30
i 3 0 30
i 4 0 30
i 5 0 30
i 6 0 30
i 7 0 30
</CsScore>
</CsoundSynthesizer>
