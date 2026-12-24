<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-wvshp-modern.csd: Waveshaping, a Simple Example
// Norris. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 13, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0)
Tab2@global:i = ftgen(2, 0, 8193, 10, 1)
Tab3@global:i = ftgen(3, 0, 8193, 9, 1, 1, 90)
Tab4@global:i = ftgen(4, 0, 1025, 13, 1, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1)

instr 1
  // simple waveshaping example.
  // p3 - duration.
  // p4 - amplitude, between 0 (off) and 1 (full scale).
  // p5 - pitch (8.00 = middle c)
  inot:i = cpspch(p5)
  k1:k = linen:k(p4 * 0.5, p3, p3, 0)
  k2:k = linen:k(p4 * 0.5, 0, p3, p3)
  k3:k = linen:k(2.01, 0.1, p3, 3)
  a1:a = oscili:a(k1, inot, 2)
  a2:a = tablei:a(a1, 1, 1, 0.5)
  a4:a = oscili:a(k2, inot, 2)
  a5:a = tablei:a(a4, 4, 1, 0.5)

  a3:a = oscili:a(1, inot / 4, 3)
  outall (a2 + a5) * a3 * k3

endin
</CsInstruments>
<CsScore>
// 1111111111111111111111111

i 1 0.0 8 .95 8.00
</CsScore>
</CsoundSynthesizer>
