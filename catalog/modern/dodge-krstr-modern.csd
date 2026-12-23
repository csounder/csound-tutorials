<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-krstr-modern.csd: Karplus-Strong by Tom Dimeo
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// KARSTR          Plucked String Instrument
// Coded by Tom Dimeo
// Brooklyn College of Music Computer Music Studio
instr 1
  ga1@global:a init 0
  i1:i = cpsoct(p5)
  i2:i = 1 / i1 - 0.5 / sr
  i3:i = p4 * 10

  k1:k = linseg:k(1, i2, 1, 0.0001, 0, p3 - i2 - 0.0001, 0)
  a1:a = rand:a(k1)
  a2:a = delay(a1 + ga1, i2)
  a1 = delay1(a2)
  a4:a = line:a(0.498, p3, 0.48)
  ga1 = a4 * (a1 + a2)
  ga1 = alpass(ga1, 0, i2)
  a3:a = ga1 * i3
  a3 = tone(a3, (p4 - 1000) * 0.5)
  outall a3 / 32768
endin
</CsInstruments>
<CsScore>
//  KARSTR          Score for Plucked String Instrument coded by Dimeo
//  KARSTR           p4       p5
//                   amp      pch
i 1 0.00  1.50 5000 6.00
i 1 1.50  0.50 5000 6.05
i 1 2.00  2.00 5000 7.00
i 1 4.00  0.20 5000 7.05
i 1 4.20  0.20 5000 8.00
i 1 4.40  0.20 5000 8.05
i 1 4.60  0.20 5000 9.00
i 1 4.80  0.20 5000 10.07
i 1 5.00  2.00 5000 10.00
i 1 7.00  0.50 5000 11.07
i 1 7.50  0.50 5000 11.00
i 1 8.00  0.50 5000 12.07
i 1 8.50  0.50 5000 6.00
i 1 9.00  1.50 5000 6.05
i 1 10.50 0.50 5000 7.00
i 1 11.00 2.00 5000 7.05
e
</CsScore>
</CsoundSynthesizer>
