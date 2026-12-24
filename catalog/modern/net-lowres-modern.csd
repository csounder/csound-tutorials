<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-lowres-modern.csd: A Resonant Low-Pass
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 11, 80, 0, .9)

instr 1

  a1:a = oscili:a(0.305, p4, 1)
  env:k = expseg:k(10, p3 / 2, 500, p3 / 2, 10)
  a1 = lowres(a1, env, p5)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0  5 100 2
i 1 5  5 30  15
i 1 10 5 200 7
</CsScore>
</CsoundSynthesizer>
