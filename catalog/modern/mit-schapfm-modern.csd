<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-schapfm-modern.csd: FM at 40 Hz
// Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

instr 1
  k1:k = linen:k(0.916, 10, 20, 10)
  k2:k = linseg:k(0, 10, 6, 10, 0)
  a1:a = foscil(k1, 40, 1, 2, k2, 1)
  a2:a = tone(a1, 440)
  outall a2
endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
