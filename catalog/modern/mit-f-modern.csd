<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-f-modern.csd: One FOF, One Vibrato
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  cps:i = cpspch(p5)

  k1:k = oscil:k(cps / 30, 4.6, 1)
  a1:a = fof(3.36, cps + k1, 500, 1, 120, 0.003, 0.02, 0.077, 10, 1, 1, 2, 0)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 2 0 6.09
i 1 2 2 0 7.09
e
</CsScore>
</CsoundSynthesizer>
