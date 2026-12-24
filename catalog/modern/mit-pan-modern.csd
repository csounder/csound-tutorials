<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-pan-modern.csd: Around the Room in Four Lines
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, 9, .25, 1, 0)

instr 1
  kx:k = line:k(p4, p3, p5)
  ky:k = line:k(p6, p3, p7)
  sig:a = oscil:a(10000, 440, 1)
  a1:a, a2:a, a3:a, a4:a pan sig, kx, ky, 2, 1, 0
  outs (a1 + a2) / 32768, (a3 + a4) / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 1 0 1 1 1
i 1 2 1 1 1 1 0
i 1 4 1 1 0 0 0
i 1 6 1 0 0 0 1
e
</CsScore>
</CsoundSynthesizer>
