<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-wm3freq-modern.csd: Walking through Another Curve
// Madanes. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 3, -1, 1, 0, 0, 4, 0, 6, 0, -13.3, 0, 8)

instr 1
  amp:k = linen:k(256, (p3 / 8), p3, (p3 / 8))
  tabmov:k = line:k(0, p3, ((octpch(p4) * 512) * (p3 / 32)))
  wtosc:a = oscil:a(amp, cpspch(p4), 1)
  aout:a = table:a(wtosc + 256 + tabmov, 2, 0, 0, 1)
  outall aout * 0.153
endin
</CsInstruments>
<CsScore>
i 1 0  50 8.00
i 1 10 40 8.04
i 1 20 30 8.07
e
</CsScore>
</CsoundSynthesizer>
