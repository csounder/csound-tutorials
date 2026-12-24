<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j404-modern.csd: Study 4.4: Another Clock
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, -7, -1, 4096, 1, 4096, -1)

instr 1
  dur:i = p3
  amp:i = p4
  pch:i = cpspch(p5)
  shape:i = p6

  clock:a = oscil:a(0.5, pch, shape, -1)
  clock = clock + 0.5

  atable:a = table:a(clock * 8191, 1, 0, 0, 1)
  outall atable * amp

endin
</CsInstruments>
<CsScore>
i 1 0 2 .854 7.00 2
</CsScore>
</CsoundSynthesizer>
