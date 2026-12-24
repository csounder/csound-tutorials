<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-wt-modern.csd: Waveshaping, First Step
// Madanes. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 13, 1, 1, 6, 4, 2, 3)

instr 1
  amp:k = linen:k(250, (p3 / 4), p3, (p3 / 4))
  wtosc:a = oscil:a(amp, cpspch(p4), 1)
  aout:a = table:a(wtosc + 256, 2)
  outall aout * 0.458
endin
</CsInstruments>
<CsScore>
i 1 0  1 8.00
i 1 1  3 8.01
i 1 4  2 8.05
i 1 6  4 8.07
i 1 12 8 8.09
i 1 16 4 9.01
e
</CsScore>
</CsoundSynthesizer>
