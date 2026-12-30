<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-message-planet-modern.csd: Message from Another Planet
// Jacob Joaquin. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab100@global:i = ftgen(100, 0, 256, -7, 0, 16, 1, 240, 0)

// message from another planet  (spring 1999)
// composed by  jacob joaquin
// you can contact me via e-mail @

// to search for extraterrestrial intelligence from your home computer visit
// http://www.seti.org/setiathome.html

instr 2
  pch:i = cpspch(p5)

  mult:i = ((p6 + 1) / p6) * 0.5
  iseed:i = (rnd(100) + 100) / 200

  k2:k = expseg:k(0.0625, 15, 0.0625, 113, 3.75, 113, 0.03125, 15, 0.0625)
  k3:k = linseg:k(1, 240, 1, 16, 0)
  k1:k = phasor:k(p7 * k2)
  k1 = tablei:k(256 * k1, 100, 0, 0, 1)
  krand:k = randi:k(30000, p7 * 5, iseed)
  krand = (krand + 30000) / 60000
  a1:a = oscil:a(p4 * mult * k1 * k3, pch * p6, 1)
  outs a1 * sqrt(krand), a1 * (sqrt(1 - krand))

endin
</CsInstruments>
<CsScore>
// Message from another planet (spring 1999)
//     COMPOSED BY  JACOB JOAQUIN
// YOU CAN CONTACT ME VIA E-MAIL @

// To search for extraterrestrial intelligence from your home computer visit
// http://www.seti.org/setiathome.html

t 0 60

i 2 0 256 .0916 8.00 1       1.24
i 2 0 .  .     .    1.0666  1.23
i 2 0 .  .     .    1.125   1.22
i 2 0 .  .     .    1.14285 1.21
i 2 0 .  .     .    1.23076 1.20
i 2 0 .  .     .    1.28571 1.19
i 2 0 .  .     .    1.333   1.18
i 2 0 .  .     .    1.4545  1.17
i 2 0 .  .     .    1.5     1.16
i 2 0 .  .     .    1.6     1.15
i 2 0 .  .     .    1.777   1.14
i 2 0 .  .     .    1.8     1.13
i 2 0 .  .     .    2       1.12
i 2 0 .  .     .    2.25    1.10
i 2 0 .  .     .    2.28571 1.09
i 2 0 .  .     .    2.666   1.08
i 2 0 .  .     .    3       1.07
i 2 0 .  .     .    3.2     1.06
i 2 0 .  .     .    4       1.05
i 2 0 .  .     .    4.5     1.04
i 2 0 .  .     .    5.333   1.03
i 2 0 .  .     .    8       1.02
i 2 0 .  .0305 .    9       1.01
i 2 0 .  .0153 .    16      1.00
</CsScore>
</CsoundSynthesizer>
