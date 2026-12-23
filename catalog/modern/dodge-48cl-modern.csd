<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-48cl-modern.csd: Chowning FM Clarinet
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, .001, 64, 1, 384, 1, 64, .001)
Tab2@global:i = ftgen(2, 0, 512, 5, .001, 64, 1, 448, 1)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

// FIG 4.8.cl.orc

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
f 0 2
s
i 1 0.000 0.750 8.00  .61 7 2 0.667
i 1 0.750 0.250 8.04  .61 7 2 0.667
i 1 1.000 1.000 8.07  .61 7 2 0.667
i 1 2.000 0.250 9.00  .61 7 2 0.667
i 1 2.250 0.250 9.00  .61 7 2 0.667
i 1 2.500 0.250 9.00  .61 7 2 0.667
i 1 2.750 0.250 9.00  .61 7 2 0.667
i 1 3.000 2.000 9.05  .61 7 2 0.667
i 1 5.000 0.500 10.00 .61 7 2 0.667
i 1 5.500 0.500 10.05 .61 7 2 0.667
i 1 6.000 0.500 11.00 .61 7 2 0.667
i 1 6.500 0.750 8.00  .61 7 2 0.667
i 1 7.250 0.250 8.04  .61 7 2 0.667
</CsScore>
</CsoundSynthesizer>
