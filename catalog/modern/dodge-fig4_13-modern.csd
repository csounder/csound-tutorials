<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-fig4_13-modern.csd: Double Carrier FM Voice by Dimeo
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)

// FIG4_13         Double Carrier FM Instrument  (Dodge p. 121)
// Coded by Thomas Dimeo
// Brooklyn College Computer Music Studio
instr 1
  i1:i = cpspch(p5)
  i2:i = p6
  i2 = (i2 / i1) + 0.5
  i2 = int(i2)
  i3:i = p7
  i4:i = p8
  i5:i = p9 * 0.4
  i6:i = p10
  i8:i = i5 / i4
  i9:i = exp(1.5 * log(p5 / 32767))
  i10:i = 0.00311 * log(i1)
  i11:i = sqrt(p4 / 32767)
  i12:i = (1 - i3) * i11
  i13:i = i4 * i1
  i14:i = i9 * i3

  a1:a = linen:a(i12, 0.1, p3, 0.08)
  a2:a = oscil:a(i13, i1, 1)
  a8:a = i1 + a2
  a4:a = linen:a(i10, 0.6, p3, 0.1)
  a4 = oscil:a(a4, i6, 1)
  a5:a = randi:a(i10, 15)
  a6:a = linseg:a(-0.03, 0.07, 0.03, 0.03, 0, p3 - 0.1, 0)
  a6 = a4 + a5 + a6 + 1

  a1 = oscili:a(a1, (a8 + a2) * a6, 1)
  a7:a = (a2 * i8) + i2
  a3:a = linseg:a(0, 0.07, 0.1, 0.03, 1, p3 - 0.18, 1, 0.02, 0.1, 0.06, 0)
  a3 = a3 * (i9 * i3)
  a3 = oscili:a(a3, a7 * a6, 1)
  outall ((a1 + a3) * p4) / 32768
endin
</CsInstruments>
<CsScore>
//  FIG4_13         Score for Dbl Carrier FM Instrument from Dodge p. 121
// sine
//  fig4_13        p4      p5      p6      p7      p8      p9      p10
//                 amp     pch
i 1 0.0  2.01 20000 7.07  700  0.04 0.25 5.0 5.0
i 1 3.0  2.01 20000 8.00  700  0.02 0.25 2.5 5.3
i 1 6.0  2.01 20000 8.07  700  0.03 0.10 1.5 5.6
i 1 9.0  2.01 20000 9.00  1100 0.05 0.08 2.5 5.9
i 1 12.0 2.01 20000 9.07  1400 0.06 0.07 3.0 6.2
i 1 15.0 2.01 20000 10.00 1700 0.07 0.06 3.5 6.5
i 1 18.0 2.01 20000 10.07 1700 0.08 0.05 3.0 6.5
e
</CsScore>
</CsoundSynthesizer>
