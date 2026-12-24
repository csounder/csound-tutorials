<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j201-modern.csd: Study 2.1: Phase and Click
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  phase:i = p4

  env1:k = linseg:k(1, p3 * 0.75, 1, p3 * 0.25, 0)
  osc1:a = oscil:a(0.977 * env1, 262, 1, phase)
  outall osc1
endin
</CsInstruments>
<CsScore>
i 1 1 1 0
i 1 3 1 .0625
i 1 5 1 .125
i 1 7 1 .1875
i 1 9 1 .25
</CsScore>
</CsoundSynthesizer>
