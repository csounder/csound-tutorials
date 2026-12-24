<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-noise-modern.csd: Plucked Formants and Noise
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 10, 6, 4, 5, 4, 4, 3, 2, 1)
Tab2@global:i = ftgen(2, 0, 256, 7, 0, 128, 1, 0, -1, 128, 0)
Tab3@global:i = ftgen(3, 0, 32, -2, 3000, 2750, 2500, 2250, 2000)
Tab4@global:i = ftgen(4, 0, 32, -2, 150, 149, 148, 147, 146, 145, 144, 190, 120)
Tab5@global:i = ftgen(5, 0, 16, -2, 5000, 2000, 500, 20, .05)
Tab6@global:i = ftgen(6, 0, 16, -2, 10000, 5000, 2500, 1250, 625, 312, 156, 78)

// plucked multi-FOF with stereo noise orc

instr 1
  i1:i = table:i(p4, 3)
  i2:i = table:i(p5, 4)
  i3:i = table:i(p7, 6)
  i4:i = table:i(p8, 6)
  i5:i = table:i(p10, 6)
  i6:i = table:i(p11, 6)
  k2:k = linseg:k(i1, p3, 0)
  k3:k = table:k(p5, 4)
  bw1:k = table:k(p6, 5)
  bw2:k = table:k(p9, 5)
  cf1:k = line:k(i3, p3, i4)
  cf2:k = line:k(i5, p3, i6)
  aa:a = fof(k2, k3 * 1.00, 250, 0, 40, 0.003, 0.02, 0.007, 4, 1, 2, p3)
  ab:a = fof(k2, k3 * 1.01, 250, 0, 40, 0.003, 0.02, 0.007, 4, 1, 2, p3)
  ac:a = fof(k2, k3 * 1.02, 250, 0, 40, 0.003, 0.02, 0.007, 4, 1, 2, p3)
  ad:a = fof(k2, k3 * 0.99, 250, 0, 40, 0.003, 0.02, 0.007, 4, 1, 2, p3)
  ae:a = fof(k2, k3 * 0.98, 250, 0, 40, 0.003, 0.02, 0.007, 4, 1, 2, p3)
  af:a = fof(k2, k3 * 0.97, 250, 0, 40, 0.003, 0.02, 0.007, 4, 1, 2, p3)
  ag:a = fof(k2, k3 * 0.96, 250, 0, 40, 0.003, 0.02, 0.007, 4, 1, 2, p3)
  al:a = aa + ab + ac + ad + ae + af + ag
  ap1:a = pluck(k2, i2, i2, 0, 1)
  ap2:a = pluck(k2, i2 * 1.005, i2 * 1.005, 0, 1)
  as:a = rand:a(10000)
  at1:a = reson(as, cf1, bw1)
  at2:a = reson(as, cf2, bw2)
  azl:a = balance(at1, ap1 + al)
  azr:a = balance(at2, ap2 + al)
  outs (ap1 + al + azr) / 32768, (ap2 + al + azl) / 32768
endin
</CsInstruments>
<CsScore>
// SCO

t 0 60
// 1 2 3 4 5 6 7 8 9 10 11
//n b d a p wl d1 d2 wr u1 u2
i 1 0 1 3 7 0  3  2  3  1  2
i 1 1 2 4 0 1  1  0  2  2  0
</CsScore>
</CsoundSynthesizer>
