<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-harm-modern.csd: How a Harmonizer Works
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 9, .5, 1, 0)
Tab2@global:i = ftgen(2, 0, 16384, -1, 5, 0, 4, 0)

instr 1
  time:a = line:a(0, p3, p3 * sr)
  udio:a = table:a(time, 2)
  outall udio
endin

instr 2
  cps:k = line:k(1, p3, 50)
  phs1:a = phasor:a(cps, 0)
  phs2:a = phasor:a(cps, 0.5)
  sin1:a = table:a(phs1, 1, 1)
  sin2:a = table:a(phs2, 1, 1)
  time:a = line:a(0, p3, p3 * sr)
  tran:a = line:a(0, p3, 0.5 * sr)
  shift:a = tran / cps
  udio1:a = table:a(time + phs1 * shift, 2)
  udio2:a = table:a(time + phs2 * shift, 2)
  outall udio1 * sin1 + udio2 * sin2
endin
</CsInstruments>
<CsScore>
i 1 0 3
i 2 4 3
e
</CsScore>
</CsoundSynthesizer>
