<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-drum2-modern.csd: Risset Drum in Ten Tunings
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)
Tab2@global:i = ftgen(2, 0, 512, 5, 4096, 512, 1)
Tab3@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 0)
Tab8@global:i = ftgen(8, 0, 512, 5, 256, 512, 1)

// risset.orc

instr 1
  i1:i = p5 * 0.3
  i2:i = p4 * 0.1
  i3:i = 1 / p3
  i4:i = p5 * 0.8
  i5:i = 4

  a1:a = randi:a(p5, 4000)
  a1 = oscil:a(a1, i3, 2)
  a1 = oscil:a(a1, 3000, 1)

  a2:a = oscil:a(i1, i3, 2)
  a2 = oscil:a(a2, i2, 3)

  a3:a = oscil:a(i4, i3, 8)
  a3 = oscil:a(a3, i5, 4)

  outall (a1 + a2 + a3) * 3

endin
</CsInstruments>
<CsScore>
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
