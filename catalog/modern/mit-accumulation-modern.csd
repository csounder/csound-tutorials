<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-accumulation-modern.csd: Climbing the Harmonics
// Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

gpitch@global:i = 1

instr 1
  ipitch:i = gpitch
  gpitch = ipitch + 1
  a1:a = oscil:a(0.153, p5 * ipitch, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0     .125 0 40
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1 2     4    0 40
i 1 .125  .125 0 80
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1 2.125 4    0 80
i 1 .25   .125 0 120
i 1 +
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1
i 1 2.25  4    0 120
e
</CsScore>
</CsoundSynthesizer>
