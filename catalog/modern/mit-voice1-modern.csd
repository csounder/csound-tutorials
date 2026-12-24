<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-voice1-modern.csd: Three Formants with reinit
// Theodoso. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
reset:
  timout 0, 1 / p4, contin
  reinit reset
contin:
  a1:a = linseg:a(10000, 0.0041, 10000, 0.0001, 8000, 0.0041, 8000, 0.0001, 0.001, (1 / p4) - 2 * 0.0042, 0.001)
  a2:a = oscil:a(sqrt(a1), 119, 1)
  a3:a = a2 * a2
  a4:a = linseg:a(7408, 0.0005, 7408, 0.00007, 5926, 0.0005, 5926, 0.00007, 4740, 0.0005, 4740, 0.00007, 0.001, (1 / p4) - 3 * 0.00057, 0.001)
  a5:a = oscil:a(sqrt(a4), 870.5, 1)
  a6:a = a5 * a5
  a7:a = linseg:a(5488, 0.0004, 5488, 0.000008, 4390, 0.0004, 4390, 0.000008, 3512, 0.0004, 3512, 0.000008, 0.001, (1 / p4) - 3 * 0.000408, 0.001)
  a8:a = oscil:a(sqrt(a7), 1225, 1)
  a9:a = a8 * a8
  a10:a = a3 + a6 + a9
  rireturn
  outs a10 / 14895, a10 / 14895
endin
</CsInstruments>
<CsScore>
i 1 0 2 100
i 1 2 2 110
i 1 4 2 80
</CsScore>
</CsoundSynthesizer>
