<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-spjutpw-modern.csd: A Wave That Changes Its Symmetry
// Erik Spjut. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1000, 0, -111.111111, 0, 40, 0, -20.4081633, 0, 12.345679, 0, -8.26446281, 0, 5.91715976, 0, -4.44444444, 0, 3.46020761, 0, -2.7700831, 0, 2.2675737)

instr 1
  a1:a = linseg:a(0.1, 0.05, 0.0854, p3 - 0.1, 0.854, 0.05, 0.1)
  k3:k = linseg:k(0, 0.05, 0, p3 - 0.1, 1, 0.05, 1)
  k1:k = phasor:k(p5)        // p5 is note frequency in CPS
  k2:k = (k1 < k3 ? (k1 / (2 * k3)) : ((1 - 2 * k3 + k1) / (2 * (1 - k3))))
  // k3 is the symmetry index, varies from 0 to 1. 0.5 gives triangle wave
  k4:k = tablei:k(k2, 1, 1)  // table 1 should contain a triangle wave, the
  // second 1 indicate use normalized (0-1) index into table
  a2:a = k4                  // a2 is your audio out. multiply by amplitude before sending
  outall a2 * a1
endin
</CsInstruments>
<CsScore>
// TRIANGLE
// SQUARE
// F1 0 4096 9 1 1000 0 3 333.333333 0 5 200 0 7 142.857143 0 9 111.111111 0 11 90.9090909 0 13 76.9230769 0 15 66.6666667 0 17 58.8235294 0 19 52.6315789 0 21 47.6190476 0

i 1 0  5 0 440
i 1 5  5 0 220
i 1 10 5 0 110
</CsScore>
</CsoundSynthesizer>
