<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-skupglis-modern.csd: Two Long Glides
// Skupinsk. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, .8, 1, .6, .4)
Tab2@global:i = ftgen(2, 0, 512, 10, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, .5, .7, .3, .9)

instr 1
  i1:i = cpspch(p5)
  k1:k = expseg:k(0.01, p3 / 3, p4, p3 / 3, p4 * 0.9, p3 / 3, 0.01)
  k2:k = line:k(i1, p3, i1 * p6)
  a1:a = oscili:a(k1, k2, 1)
  outall a1 / 5120
endin
</CsInstruments>
<CsScore>
i 1 0 14 2000 8.09 4
i 1 4 14 2500 7.00 6.5
</CsScore>
</CsoundSynthesizer>
