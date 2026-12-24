<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j402-modern.csd: Study 4.2: Sync with a Phasor
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 7, -1, 8192, 1)

instr 1
  dur:i = p3
  amp:i = p4
  pch:i = cpspch(p5)
  sync:i = p6

  env1:a = linseg:a(1, dur * 0.5, sync, dur * 0.5, 1)

  aphasor:a = phasor:a(pch)

  atable:a = table3:a(aphasor * 8192 * env1, 1, 0, 0, 1)
  outall atable * amp
endin
</CsInstruments>
<CsScore>
i 1 0 4 .763 6.00 8
i 1 4 4 .763 6.05 16
</CsScore>
</CsoundSynthesizer>
