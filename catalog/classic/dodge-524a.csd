<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-524a.csd: Louder Is Brighter
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FIG 5.24a.orc

          instr     1
i1        =         cpspch(p4)
i2        =         int((8000/i1)+.5)
i3        =         1

a1        linen     p5, p6, p3, p7
k1        linen     p5, p6, p3, p7
a2        buzz      a1, i1, i2, 5
k1        =         (k1*i3)*5000.
a1        reson     a2, 0., k1, 1, 0

          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 7 0 512 1
f 4 0 512 5 1 512 3
f 5 0 1025 9 .25 1 90
f 2 0 512 9 .5 1 0
i 1 0.000 0.500 7.00 .0916 0.010 0.450
i 1 1.000 0.500 9.00 .0916 0.010 0.450
i 1 2.000 0.500 7.00 .183  0.010 0.450
i 1 3.000 0.500 9.00 .183  0.010 0.450
i 1 4.000 0.500 7.00 .366  0.010 0.450
i 1 5.000 0.500 9.00 .366  0.010 0.450
i 1 6.000 0.500 7.00 .732  0.010 0.450
i 1 7.000 0.500 9.00 .732  0.010 0.450
i 1 8.000 0.500 7.00 .977  0.010 0.450
i 1 9.000 0.500 9.00 .977  0.010 0.450
</CsScore>
</CsoundSynthesizer>
