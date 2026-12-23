<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-526.csd: Three Formants, and Louder Is Brighter
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FIG 5.26.ORC

          instr     1

i1        =         cpspch(p4)
i2        =         int((80000/i1)+.5)
i3        =         1

a1        linen     p5, p6, p3, p7
k1        linen     p5, p6, p3, p7
a2        buzz      a1, i1, i2, 5
a2        reson     a2, i1, i1, 1, 0
a2        reson     a2, 500, 500, 1, 0
a2        reson     a2, 1500, 750, 1, 0
a2        reson     a2, 3000, 1200, 1, 0
a2        balance   a2, a1
k1        =         (k1*i3)*8000
a1        reson     a2, 0., k1, 1, 0
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 512 5 1 512 .001
f 2 0 512 7 1 64 0 448 0
f 3 0 512 9 1 1 0
f 5 0 1025 9 .25 1 90
i 1 0.000 0.750 6.00 .122 0.010 0.010
i 1 0.750 0.250 6.00 .122 0.010 0.010
i 1 1.000 1.000 6.00 .122 0.010 0.010
i 1 2.000 0.250 7.01 .122 0.010 0.010
i 1 2.250 0.250 7.09 .122 0.010 0.010
i 1 2.500 0.250 7.01 .122 0.010 0.010
i 1 2.750 0.250 7.04 .122 0.010 0.010
i 1 3.000 2.000 8.03 .122 0.010 0.010
i 1 5.000 0.500 9.08 .122 0.010 0.010
i 1 5.500 0.500 9.05 .122 0.010 0.010
i 1 6.000 0.500 9.05 .122 0.010 0.010
i 1 6.500 0.750 6.00 .122 0.010 0.010
i 1 7.250 0.250 6.00 .122 0.010 0.010
</CsScore>
</CsoundSynthesizer>
