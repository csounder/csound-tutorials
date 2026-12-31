<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-pkmeth.csd: The Methods of Pluck
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        pluck     p4, p5, p5, 0, 1, 0, 0   ; p4=AMP, p5=FREQ
          outall    a1*0.525
          endin

          instr     2
a1        pluck     p4, p5, p5, 0, 2, p6, 0  ; p4=AMP, p5=FREQ, p6=SMOOTHFAC
          outall    a1*0.525
          endin

          instr     3
a1        pluck     p4, p5, p5, 0, 3, p6, 0  ; p4=AMP, p5=FREQ, p6=GRAINFAC
          outall    a1*0.525
          endin

          instr     4
a1        pluck     p4, p5, p5, 0, 4, p6, p7
          outall    a1*0.525
          endin

          instr     5
a1        pluck     p4, p5, p5, 0, 5, p6, p7
          outall    a1*0.525
          endin

          instr     6
a1        pluck     p4, p5, p5, 0, 6, 0, 0
          outall    a1*0.525
          endin
</CsInstruments>
<CsScore>
i 1 0 1 .851 80
i 1 1 1 .851 160
i 1 2 1 .851 240
i 1 3 1 .851 320
i 1 4 1 .851 400
i 1 5 1 .851 480
i 1 6 1 .851 540
i 1 7 1 .851 620
i 1 8 1 .851 700
i 1 9 1 .851 780

i 2 10 1 .851  80  1
i 2 11 1 .851  160 1.1
i 2 12 1 .851  240 1.2
i 2 13 1 .851  320 1.3
i 2 14 1 .114  1.4
i 2 15 1 .136  1.5
i 2 16 1 .153  1.6
i 2 17 1 .176  1.7
i 2 18 1 .199  1.8
i 2 19 1 .851  800 1.9
i 2 20 1 .255  2.
i 2 21 1 .0681 3
i 2 22 1 .0681 4
i 2 23 1 .0681 5
i 2 24 1 .0681 6
i 2 25 1 .0681 7
i 2 26 1 .0681 8
i 2 27 1 .0681 9
i 2 28 1 .0681 10
e
</CsScore>
</CsoundSynthesizer>
