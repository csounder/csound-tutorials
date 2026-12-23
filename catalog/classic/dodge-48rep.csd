<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-48rep.csd: Chowning FM Bell, Repeated Notes
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; FIG 4.8.REP.ORC

          instr     1
i1        =         1/p3
i2        =         cpspch(p4)
i3        =         i1*p6
i4        =         i3*p7

a1        oscil     p5, i1, 2
a2        oscil     i4, i1, 1
a2        oscili    a2, i3, 3
a1        oscili    a1, i2+a2, 3

          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 512 5 1 512 .001
f 2 0 512 7 1 64 0 448 0
f 3 0 512 9 1 1 0
i 1 0.000 0.750 8.00 .61 1.400 10
i 1 0.750 0.250 8.00 .61 1.400 10
i 1 1.000 1.000 8.00 .61 1.400 10
i 1 2.000 0.250 8.00 .61 1.400 10
i 1 2.250 0.250 8.00 .61 1.400 10
i 1 2.500 0.250 8.00 .61 1.400 10
i 1 2.750 0.250 8.00 .61 1.400 10
i 1 3.000 2.000 8.00 .61 1.400 10
i 1 5.000 0.500 8.00 .61 1.400 10
i 1 5.500 0.500 8.00 .61 1.400 10
i 1 6.000 0.500 8.00 .61 1.400 10
i 1 6.500 0.750 8.00 .61 1.400 10
i 1 7.250 0.250 8.00 .61 1.400 10
</CsScore>
</CsoundSynthesizer>
