<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j206-modern.csd: Study 2.6: Odd and Even
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, 0, 1, 0, 1, 0, 1, 0)
Tab3@global:i = ftgen(3, 0, 8192, 10, 0, 1, 0, 1, 0, 1, 0, 1)

instr 1
  dur:i = p3
  amp:i = p4
  pch:i = cpspch(p5)

  env1:k = expseg:k(1, dur * 0.25, 6, dur * 0.5, 6, dur * 0.25, 1)
  kosc1:k = oscil:k(0.5, env1, 1, -1)
  kosc2:k = kosc1 * -1
  kosc1 = kosc1 + 0.5
  kosc2 = kosc2 + 0.5
  aosc1:a = oscil:a(0.854, pch, 2, -1)
  aosc2:a = oscil:a(0.854, pch, 3, -1)
  mix:a = aosc1 * kosc1 + aosc2 * kosc2
  outall mix
endin
</CsInstruments>
<CsScore>
i 1 0 1 10000 7.04
i 1 + . .     6.11
i 1 + 2 .     6.04
i 1 + 1 .     7.06
i 1 + . .     7.01
i 1 + 2 .     6.06
i 1 + 2 .     7.04
</CsScore>
</CsoundSynthesizer>
