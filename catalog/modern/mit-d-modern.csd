<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-d-modern.csd: Unison Opens to a Chord
// Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

instr 1
  amp:k = linen:k(0.153, p3 / 2, p3, p3 / 2)
  k1:k = linseg:k(1, p3 / 2, 0.333, p3 / 2, 0.333)
  k2:k = linseg:k(1, p3 / 2, 0.666, p3 / 2, 0.666)
  a1:a = oscil:a(amp, 440 * k1, 1)
  a2:a = oscil:a(amp, 440 * k2, 1)
  a3:a = oscil:a(amp, 440, 1)
  outall a1 + a2 + a3
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
