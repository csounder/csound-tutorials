<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-upper-modern.csd: Every Note Rises
// Madanes. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

instr 1
  amp:k = linen:k(0.305, 0.1, p3, 0.2)
  freq:k = line:k(p4, p3, (p4 + 1))
  a1:a = oscil:a(amp, cpspch(freq), 1)
  outall a1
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
