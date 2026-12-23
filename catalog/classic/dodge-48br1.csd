<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-48br1.csd: Chowning FM Brass 1
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FIG 4.8.BR1.ORC

          instr     1

i1        =         1/p3
i2        =         cpspch(p4)
i3        =         i2*p8
i4        =         i3*(p7-p6)
i5        =         i3*p6

a1        oscil     p5, i1, 1
a2        oscil     i4, i1, 1
a2        oscili    a2+i5, i3, 3
a1        oscili    a1, i2+a2, 3

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 512 7 0 85 1 85 .7 256 .7 86 0
f 2 0 512 7 1 64 0 448 0
f 3 0 512 9 1 1 0
i 1 0.000 0.750 6.05 .61 1 20 0.667
i 1 0.750 0.250 6.02 .61 1 20 0.667
i 1 1.000 1.000 6.04 .61 1 20 0.667
i 1 2.000 0.250 7.01 .61 1 20 0.667
i 1 2.250 0.250 7.09 .61 1 20 0.667
i 1 2.500 0.250 7.01 .61 1 20 0.667
i 1 2.750 0.250 7.04 .61 1 20 0.667
i 1 3.000 2.000 8.03 .61 1 20 0.667
i 1 5.000 0.500 9.08 .61 1 20 0.667
i 1 5.500 0.500 9.05 .61 1 20 0.667
i 1 6.000 0.500 9.05 .61 1 20 0.667
i 1 6.500 0.750 6.11 .61 1 20 0.667
i 1 7.250 0.250 6.07 .61 1 20 0.667
</CsScore>
</CsoundSynthesizer>
