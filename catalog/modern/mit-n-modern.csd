<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-n-modern.csd: A Sine Sweeps a Noise
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)

instr 1
  k1:k = phasor:k(1 / 2)
  k2:k = table:k(k1 * 512, 1)
  k3:k = table:k(257 + k2 * 256, 1)
  a1:a = randi:a(0.854, 400)
  a2:a = oscil:a(a1, 1000 + k3 * 999, 1)
  outall a2
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
