<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-326a-modern.csd: Risset Drum: Five Octaves
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, 1, 512, .004)
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .00012)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)

// fig 3.26a.orc

instr 1
  i1:i = 1 / p3
  i2:i = cpspch(p4)
  i3:i = p5 / 2
  i4:i = p5 / 6
  i5:i = p5 / 2.5

  k1:k = oscili:k(i3, i1, 2)
  a1:a = randi:a(k1, p6)
  a1 = oscili:a(a1, 4000, 3)

  a2:a = oscili:a(i4, i1, 2)
  a2 = oscili:a(a2, i2 * 0.1, 4)

  a3:a = oscili:a(i5, i1, 1)
  a3 = oscili:a(a3, i2, 3)

  outall a1 + a2 + a3

endin
</CsInstruments>
<CsScore>
i 1 0.000 0.250 5.00  .732 1000
i 1 0.250 0.250 5.00  .732 1000
i 1 0.500 0.250 5.00  .732 1000
i 1 0.750 0.250 5.00  .732 1000
i 1 1.000 0.250 6.00  .732 1000
i 1 1.250 0.250 6.00  .732 1000
i 1 1.500 0.250 6.00  .732 1000
i 1 1.750 0.250 6.00  .732 1000
i 1 2.000 0.250 7.00  .732 1000
i 1 2.250 0.250 7.00  .732 1000
i 1 2.500 0.250 7.00  .732 1000
i 1 2.750 0.250 7.00  .732 1000
i 1 3.000 0.250 8.00  .732 1000
i 1 3.250 0.250 8.00  .732 1000
i 1 3.500 0.250 8.00  .732 1000
i 1 3.750 0.250 8.00  .732 1000
i 1 4.000 0.250 9.00  .732 1000
i 1 4.250 0.250 9.00  .732 1000
i 1 4.500 0.250 9.00  .732 1000
i 1 4.750 0.250 9.00  .732 1000
i 1 5.000 0.250 10.00 .732 1000
i 1 5.250 0.250 10.00 .732 1000
i 1 5.500 0.250 10.00 .732 1000
i 1 5.750 0.250 10.00 .732 1000
</CsScore>
</CsoundSynthesizer>
