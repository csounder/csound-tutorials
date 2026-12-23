<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-plkmath-modern.csd: Plucked String, the Mathematics
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

instr 1
  ga1@global:a init 0
  i1:i = cpsoct(p4)
  i2:i = 1 / i1 - 0.5 / 20000.
  i3:i = p5 * 10
  k1:k = linseg:k(1., i2, 1., 0.0001, 0, p3 - (i2) - 0.0001, 0)
  a1:a = rand:a(k1)
  a2:a = delay(a1 + ga1, i2)
  a1 = delay1(a2)
  a4:a = line:a(0.498, p3, 0.48)
  ga1 = a4 * (a1 + a2)
  ga1 = alpass(ga1, 0, i2)
  a3:a = ga1 * i3
  a3 = tone(a3, (p5 - 1000) * 0.5)
  outall a3 / 32768
endin
</CsInstruments>
<CsScore>
i 1 0.000  1.500 6.00  5000
i 1 1.500  0.500 6.05  5000
i 1 2.000  2.000 7.00  5000
i 1 4.000  0.200 7.05  5000
i 1 4.200  0.200 8.00  5000
i 1 4.400  0.200 8.05  5000
i 1 4.600  0.200 9.00  5000
i 1 4.800  0.200 10.07 5000
i 1 5.000  2.000 10.00 5000
i 1 7.000  0.500 11.07 5000
i 1 7.500  0.500 11.00 5000
i 1 8.000  0.500 12.07 5000
i 1 8.500  0.500 6.00  5000
i 1 9.000  1.500 6.05  5000
i 1 10.500 0.500 7.00  5000
i 1 11.000 2.000 7.05  5000
e
</CsScore>
</CsoundSynthesizer>
