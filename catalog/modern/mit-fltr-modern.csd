<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-fltr-modern.csd: Buzz, Filter, Balance
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 11, 1, 1)

// filter instruments

instr 1
  pch:i = cpspch(p5)
  iq:i = sr / 2
  k1:k = linen:k(p6, 0.1, p3, 0.1)
  k0:k = oscil:k(pch / 30, 6, 1)
  a1:a = gbuzz(k1, pch + k0, iq / pch - 1, 1, 0.65, 1)  // f1 0 8192 11 1 1
  a2:a = reson(a1, 500, 100, 1)
  a3:a = balance(a2, a1)
  outall a3
endin
</CsInstruments>
<CsScore>
i 1 0   .5 0 7.09 1.25
i 1 .6  1  . .    .
i 1 1.8 2  . .    .
i 1 4   5  . .    .
e
</CsScore>
</CsoundSynthesizer>
