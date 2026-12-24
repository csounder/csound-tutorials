<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-resonx-modern.csd: Resonator in Four Stages
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 11, 80, 0, .9)

instr 1

  a1:a = oscili:a(0.916, p4, 1)
  env:k = expseg:k(p4, p3 / 2, 11000, p3 / 2, p4)
  a1 = resonx(a1, env, 400, 4, 1)
  outall a1 * 2
endin
</CsInstruments>
<CsScore>
i 1 0  5 100
i 1 5  5 80
i 1 10 5 440
</CsScore>
</CsoundSynthesizer>
