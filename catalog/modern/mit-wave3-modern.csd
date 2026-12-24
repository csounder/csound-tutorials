<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-wave3-modern.csd: Two Tables, Slowly
// Madanes. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 13, 1, 1, 0, 0, 0, 3, 4, -7, -4)
Tab2@global:i = ftgen(2, 0, 513, 13, 1, 1, 4, 3, -5, 6)
Tab3@global:i = ftgen(3, 0, 513, 10, 1)

instr 1
  amp1:k = linseg:k(0, 0.2, 256, (p3 - 0.2) / 3, 0)       // table lookup oscil 1
  amp2:k = linseg:k(0, 0.2, 0, (p3 - 0.2) / 3, 245, (p3 - 0.2) / 2, 245, (p3 - 0.2) / 6, 0) // table lookup oscil 2
  aoscil1:a = oscil:a(amp1, cpspch(p5), 3)                // table with sine wave is #3
  oscil2:a = oscil:a(amp2, cpspch(p5), 3)
  koscil3:k = oscil:k(amp2 / 25, cpspch(p5) * 200, 3)     // timbre vibrato for 2 tab
  out1:a = table:a(aoscil1, 1, 0, 0.5)
  out2:a = table:a(oscil2 + koscil3, 2, 0, 0.5)
  outall (out1 * p6) + (out2 * p6)
endin
</CsInstruments>
<CsScore>
i 1 0 2  0 8.07 .153
i 1 6 10 0 8.00 .458
e
</CsScore>
</CsoundSynthesizer>
