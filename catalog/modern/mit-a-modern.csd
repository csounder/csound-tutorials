<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-a-modern.csd: Now and Then a Vibrato
// Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

instr 1
  amp:k = linseg:k(0.854, 36, 0.854, 70, 0)
  width:k = linseg:k(0, 2.25, 10, 2.25, 0, 2.25, 0, 2.25, 0, 2.25, 10, 2.25, 0, 2.25, 0, 2.25, 10, 2.25, 0, 2.25, 10, 2.25, 0, 2.25, 10, 2.25, 0, 2.25, 0, 2.25, 0, 2.25, 0, 70, 0)
  vib:k = oscil:k(width, 4, 1)
  a1:a = oscil:a(amp, 440 + vib, 1)
  a2:a = tone(a1, 440)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 106
e
</CsScore>
</CsoundSynthesizer>
