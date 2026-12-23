<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-411b-modern.csd: Chowning's FM Soprano
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)
Tab4@global:i = ftgen(4, 0, 512, -7, 3000, 71, 3000, 168, 2300, 100, 2100, 71, 2000, 102, 2000)
Tab5@global:i = ftgen(5, 0, 512, -7, .025, 71, .02, 102, .025, 71, .05, 268, .06)
Tab6@global:i = ftgen(6, 0, 512, -7, .25, 71, .25, 102, .08, .05, 339, .05)
Tab7@global:i = ftgen(7, 0, 512, -7, 5, 71, 2.3, 102, 1.5, 237, 2.5, 102, 2.3)
Tab8@global:i = ftgen(8, 0, 512, -7, 5, 512, 6.5)

// fig4.11.b.orc

instr 1
  i7:i = cpspch(p4)
  i2:i = p6
  i2 = (i2 / i7) + 0.5
  i2 = int(i2)
  i3:i = p7
  i4:i = p8
  i5:i = p9 * 0.4
  i6:i = p10
  i8:i = i5 / i4
  i9:i = exp(1.5 * log(p5 / 1))
  i10:i = 0.00311 * log(i7)
  i11:i = sqrt(p5 / 1)
  i12:i = (1 - i3) * i11
  i13:i = i4 * i7
  i14:i = i9 * i3

  a1:a = linen:a(i12, 0.1, p3, 0.08)
  a2:a = oscil:a(i13, i7, 3)
  a8:a = i7 + a2
  a4:a = linen:a(i10, 0.6, p3, 0.1)
  a4 = oscil:a(a4, i6, 3)
  a5:a = randi:a(i10, 15)
  a6:a = linseg:a(-0.03, 0.07, 0.03, 0.03, 0, p3 - 0.1, 0)
  a6 = a4 + a5 + a6 + 1.
  a1 = oscili:a(a1, (a8 + a2) * a6, 3)
  a7:a = (a2 * i8) + i2
  a3:a = linseg:a(0, 0.07, 0.1, 0.03, 1., p3 - 0.18, 1, 0.02, 0.1, 0.06, 0)
  a3 = a3 * (i9 * i3)
  a3 = oscili:a(a3, a7 * a6, 3)

  outall (a1 + a3) * p5

endin
</CsInstruments>
<CsScore>
i 1 0.000  2.010 7.07  .61 700  0.040 0.250 5.000 5.000
i 1 3.000  2.010 8.00  .61 700  0.020 0.250 2.500 5.300
i 1 6.000  2.010 8.07  .61 700  0.030 0.100 1.500 5.600
i 1 9.000  2.010 9.00  .61 1100 0.050 0.080 2.500 5.900
i 1 12.000 2.010 9.07  .61 1400 0.060 0.070 3.000 6.200
i 1 15.000 2.010 10.00 .61 1700 0.070 0.060 3.500 6.500
i 1 18.000 2.010 10.07 .61 1700 0.080 0.050 3.000 6.500
</CsScore>
</CsoundSynthesizer>
