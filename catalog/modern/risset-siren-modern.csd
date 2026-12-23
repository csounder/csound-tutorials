<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-siren-modern.csd: Sirens
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)
Tab2@global:i = ftgen(2, 0, 512, 9, 21, 1, 0, 29, 1, 0, 39, 1, 0)
Tab5@global:i = ftgen(5, 0, 512, 7, .99, 25, .99, 206, .318, 50, .318, 206, .99, 25, .99)
Tab6@global:i = ftgen(6, 0, 512, 7, .377, 256, .99, 256, .377)
Tab7@global:i = ftgen(7, 0, 512, 7, .5, 15, .5, 226, .9, 30, .9, 226, .5, 15, .5)
Tab8@global:i = ftgen(8, 0, 512, 7, .333, 240, .999, 16, .999, 240, .333, 8, .333)

// Risset Siren #510

instr 1

  i1:i = 1 / p6
  i2:i = 1 / p10
  i3:i = 1 / p12
  i4:i = 1 / p16
  a1:a = a(0)
  k1:k = oscil:k(p5, i1, 5)
  a1 = oscili:a(a1 + p4, k1, 1)
  a1 = a1

  k2:k = randi:k(p7, p8)
  k3:k = oscil:k(p9, i2, 6)
  a2:a = oscili:a(k2, k3, 1)

  k4:k = oscil:k(p11, i3, 7)
  a3:a = oscili:a(p13, k4, 2)

  k5:k = oscil:k(p15, i4, 8)
  a4:a = oscili:a(p14, k5, 1)

  a5:a = a1 + a2 + a3 + a4

  outall (a5 * 10) / 32768
endin
</CsInstruments>
<CsScore>
// Risset Siren #510

f 0 1
s

i 1 0 24 450 880 8 400 200 1660 6 200 20 12 70 2400 3
end
</CsScore>
</CsoundSynthesizer>
