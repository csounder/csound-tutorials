<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-atonex-modern.csd: High-Pass in Eight Stages
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 11, 80, 0, 1)

instr 1

  a1:a = oscili:a(0.916, p4, 1)
  env:k = expseg:k(p4, p3 / 2, 3000, p3 / 2, p4)
  a1 = atonex(a1, env, 8)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0  5 100
i 1 5  5 80
i 1 10 5 440
</CsScore>
</CsoundSynthesizer>
