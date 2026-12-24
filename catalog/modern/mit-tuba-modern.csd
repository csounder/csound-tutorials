<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-tuba-modern.csd: Tuba
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65, -11, 7, 1, .5)

instr 1
  i1:i = cpspch(p5)
  amp:k = linseg:k(0, p3 / 4, p4, p3 * 3 / 4, 0)
  ind:k = linseg:k(p8, p3 / 2, p9, p3 / 2, p8)
  a1:a = foscili(amp, i1, p6, p7, ind, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 1 .85 6.09 1 1 0 10
i 1 1 1 .85 6.08 1 1 0 5
i 1 2 1 .85 6.07 1 1 0 20
e
</CsScore>
</CsoundSynthesizer>
