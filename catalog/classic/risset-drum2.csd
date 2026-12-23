<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; risset-drum2.csd: Risset Drum in Ten Tunings
; after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; risset.orc

          instr     1
i1        =         p5*.3
i2        =         p4*.1
i3        =         1/p3
i4        =         p5*.8
i5        =         4

a1        randi     p5, 4000
a1        oscil     a1, i3, 2
a1        oscil     a1, 3000, 1

a2        oscil     i1, i3, 2
a2        oscil     a2, i2, 3

a3        oscil     i4, i3, 8
a3        oscil     a3, i5, 4

          outall    (a1+a2+a3)*3

          endin
</CsInstruments>
<CsScore>
f 1 0 512 9 1 1 0
f 2 0 512 5 4096 512 1
f 3 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0
f 4 0 512 9 1 1 0
f 8 0 512 5 256 512 1
i 1 0.000  1.000 100  .183
i 1 1.000  1.000 200  .183
i 1 2.000  1.000 300  .183
i 1 3.000  1.000 400  .183
i 1 4.000  1.000 500  .183
i 1 5.000  1.000 600  .183
i 1 6.000  1.000 700  .183
i 1 7.000  1.000 800  .183
i 1 8.000  1.000 900  .183
i 1 9.000  1.000 1000 .183
i 1 10.000 1.000 100  .183
i 1 11.000 1.000 200  .183
i 1 12.000 1.000 300  .183
i 1 13.000 1.000 400  .183
i 1 14.000 1.000 500  .183
i 1 15.000 1.000 600  .183
i 1 16.000 1.000 700  .183
i 1 17.000 1.000 800  .183
i 1 18.000 1.000 900  .183
i 1 19.000 1.000 1000 .183
</CsScore>
</CsoundSynthesizer>
