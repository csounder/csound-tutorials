<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-magtrumpet-modern.csd: Trumpet
// Tom V. J. Maglione. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)

// filename: trumpet.orc
// created on: wednesday 14-december-1988, 14:36
instr 5
  k1:k = linseg:k(0, 0.02, 0.854, p3 - 0.17, 0.641, 0.15, 0)
  i1:i = cpspch(p5) * 0.033
  k2:k = linseg:k(i1 * (-1), 0.06, i1 * 0.1, 0.06, 0, p3 - 0.12, 0)
  k4:k = linseg:k(0, 0.02, 3.523, p3 - 0.03, 2.8184, 0.01, 0)
  // the next line implements the vibrato oscillator:
  a3:a = oscil:a(cpspch(p5) * 0.0033, 7, 1)
  // the next line implements the random frequency component:
  a5:a = randi:a(cpspch(p5) * 0.005, cpspch(p5) / 4)
  // the next line implements the instantaneous frequency oscillator:
  a6:a = oscil:a(k4 + a3 + a5, cpspch(p5) + k2 + a3 + a5, 1)
  // the next line implements the final audio oscillator
  a7:a = oscil:a(k1, cpspch(p5) + k2 + a3 + a5 + a6, 1)
  // the next line implements the reverb unit:
  // a8       reverb    a7,0.5
  // out       a7+0.04*a8
  outall a7
endin
</CsInstruments>
<CsScore>
// FILENAME: TRUMPET.SCO
// Created on: wednesday 14-december-1988, 15:17
i 5 0 1 0 8.00
i 5 1 1 0 8.02
i 5 2 1 0 8.04
i 5 3 1 0 8.05
i 5 4 1 0 8.07
i 5 5 1 0 8.09
i 5 6 1 0 8.11
i 5 7 1 0 9.00
e
</CsScore>
</CsoundSynthesizer>
