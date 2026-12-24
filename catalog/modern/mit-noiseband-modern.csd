<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-noiseband-modern.csd: Bands of Noise
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 10, 1)

instr 1
  ifc:i = p5
  k0:k = linseg:k(100, p3 / 2, 2000, p3 / 2, 100)
  k1:k = linen:k(p4, 0.1, p3, 0.2)
  a1:a = randi:a(k1, k0)      // k0 subs for ifr
  a2:a = oscil:a(a1, ifc, 1)  // ft1 = SINE
  outall a2
endin
</CsInstruments>
<CsScore>
i 1 0    3 .854 100
i 1 3.5  . .    200
i 1 7    . .    400
i 1 10.5 . .    800
i 1 14   . .    1600
i 1 17.5 . .    3200
e
</CsScore>
</CsoundSynthesizer>
