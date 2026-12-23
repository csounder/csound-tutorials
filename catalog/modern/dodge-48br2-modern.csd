<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-48br2-modern.csd: Chowning FM, Struck Tones
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, 1, 512, .001)
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 64, 0, 448, 0)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

// FIG 4.8.br2.orc

instr 1

  i1:i = 1 / p3
  i2:i = cpspch(p4)
  i3:i = i2 * p8
  i4:i = i3 * (p7 - p6)
  i5:i = i3 * p6

  a1:a = oscil:a(p5, i1, 1)
  a2:a = oscil:a(i4, i1, 1)
  a2 = oscili:a(a2 + i5, i3, 3)
  a1 = oscili:a(a1, i2 + a2, 3)

  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0.000  2.000 6.00 .61 1.400 10 0.667
i 1 2.000  2.000 6.07 .61 1.400 10 0.667
i 1 4.000  2.000 7.00 .61 1.400 10 0.667
i 1 6.000  2.000 7.07 .61 1.400 10 0.667
i 1 8.000  2.000 8.00 .61 1.400 10 0.667
i 1 10.000 2.000 8.07 .61 1.400 10 0.667
i 1 12.000 2.000 9.00 .61 1.400 10 0.667
i 1 14.000 2.000 9.07 .61 1.400 10 0.667
</CsScore>
</CsoundSynthesizer>
