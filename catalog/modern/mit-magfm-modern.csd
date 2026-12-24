<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-magfm-modern.csd: A New Kind of FM
// Tom V. J. Maglione. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, -12, 8)  // BESSEL FUNCTION TABLE
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, 0)  // SINE WAVE TABLE
Tab3@global:i = ftgen(3, 0, 8192, 9, 1, 1, 90)  // COSINE WAVE TABLE

// filename: FM.orc
// purpose: to create an instrument capable of testing the latest FM synthesis
// techniques.
// written by:
// tom v. j. maglione
// written on: wednesday 26-october-1988, 16:59

// gipi          =         3.1415926
instr 1
  // note that:
  // P6        =         I (Modulation index)
  // P7        =         r = control ratio
  // P8        =         fc = carrier frequency
  // P9        =         fm = modulating frequency
  // table1    =         gen12 Bessel functions
  // table2    =         sine wave table
  // table3    =         cosine wave table
  env:k = linseg:k(0, 0.1, 1, p3 - 0.3, 1, 0.2, 0)
  k1:k = p6 * (p7 - 1 / p7) / 2
  k2a:k = p6 * (p7 + 1 / p7) / 2
  k2b:k = p9 * k2a
  k3a:k = table:k(k1 * 2, 1, 0, 0, 0)
  k3b:k = k3a * (-1 / 2)
  a1:a = oscil:a(k2b, p9, 3)
  a2:a = oscil:a(k1, p9, 3)
  a3:a = env * 0.305 * exp(a2 + k3b)
  // asig          oscil     a3,p8,2,frac(a1/(2*gapi))
  sig:a = oscil:a(a3, p8 + a1, 2)
  outs1 sig
endin

instr 2
  // this instrument explores the effect of ramping the modulation index for three
  // different values of ratio, r:
  env:k = linseg:k(0, 0.1, 1, p3 - 0.3, 1, 0.2, 0)
  ramp:k = linseg:k(0, p3 / 2, p6, p3 / 2, 0)
  k1:k = ramp * (p7 - 1 / p7) / 2
  k2a:k = ramp * (p7 + 1 / p7) / 2
  k2b:k = p9 * k2a
  k3a:k = table:k(k1 * 2, 1, 0, 0, 0)
  k3b:k = k3a * (-1 / 2)
  a1:a = oscil:a(k2b, p9, 3)
  a2:a = oscil:a(k1, p9, 3)
  a3:a = env * 0.305 * exp(a2 + k3b)
  sig:a = oscil:a(a3, p8 + a1, 2)
  outs2 sig
endin

instr 3
  // this instrument explores the ramping of the ratio, r:
  env:k = linseg:k(0, 0.1, 1, p3 - 0.3, 1, 0.2, 0)
  ramp:k = linseg:k(0.8, p3 / 2, 1.25, p3 / 2, 0.8)
  k1:k = p6 * (ramp - 1 / ramp) / 2
  k2a:k = p6 * (ramp + 1 / ramp) / 2
  k2b:k = p9 * k2a
  k3a:k = table:k(k1 * 2, 1, 0, 0, 0)
  k3b:k = k3a * (-1 / 2)
  a1:a = oscil:a(k2b, p9, 3)
  a2:a = oscil:a(k1, p9, 3)
  a3:a = env * 0.305 * exp(a2 + k3b)
  sig:a = oscil:a(a3, p8 + a1, 2)
  outs1 sig
endin
</CsInstruments>
<CsScore>
// FILENAME: FM.SCO
// Purpose: test new fm synthesis in jaes sept 1988.
// WRITTEN BY:
// TOM V. J. MAGLIONE
// Written on: wednesday 26-october-1988, 16:32
i 1 0  2 0 0 4 1    400 200
i 1 2  2 0 0 4 1.25 400 200
i 1 4  2 0 0 4 0.8  400 200
i 2 6  2 0 0 4 1    400 200
i 2 8  2 0 0 4 1.25 400 200
i 2 10 2 0 0 4 0.8  400 200
i 3 12 2 0 0 0 0    400 200
i 3 14 2 0 0 1 0    400 200
i 3 16 2 0 0 2 0    400 200
i 3 18 2 0 0 3 0    400 200
i 3 20 2 0 0 4 0    400 200
e
</CsScore>
</CsoundSynthesizer>
