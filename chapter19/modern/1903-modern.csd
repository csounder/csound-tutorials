<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1903-modern.csd: A Waveguide Clarinet
// Hans Mikelson. From The Csound Book, chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Reed@global:i = ftgen(1, 0, 256, 7, 1, 80, 1, 156, -1, 40, -1)  // the reed
Sine@global:i = ftgen(3, 0, 1024, 10, 1)  // sine

instr 1903                                   // waveguide clarinet
  setksmps(8)                                // a short control period for the feedback
  bore:i = 1 / cpspch(p5) - 13 / sr
  cutoff:i = p7
  level:i = 0.55 + 0.3 * p6
  depth:k = linseg(0, 0.1, 0, 0.9, 1, p3 - 1, 1)
  breath:a = linseg:k(0, 0.005, level, p3 - 0.015, level, 0.01, 0) + oscil:a(depth * 0.1, 5, Sine)

  // the bell sends the low frequencies back up the bore
  bell:a = init(0)
  back:a = tone(bell, cutoff)

  // the reed opens and closes with the difference in pressure
  difference:a = -breath - 0.95 * back - p8
  reed:a = tablei:a(difference / 4 + 0.34, p9, 1, 0.5)
  bell = delay(breath + difference * reed, bore)

  // and lets the high frequencies out
  outall(atone(bell, cutoff) * p4)
endin
</CsInstruments>
<CsScore>
t 0 600
//ins   strt  dur  amp   pch   press  filter  embouch  reed
i 1903  0     16   0.48  8.00  1.5    1000    .2       1
i 1903  +     4    .     8.01  1.8    1000    .2       1
i 1903  .     2    .     8.03  1.6    1000    .2       1
i 1903  .     2    .     8.04  1.7    1000    .2       1
i 1903  .     2    .     8.05  1.7    1000    .2       1
i 1903  .     2    .     9.03  1.7    1000    .2       1
i 1903  .     4    .     8.00  1.7    1000    .2       1
i 1903  +     16   .     9.00  1.8    1000    .2       1
</CsScore>
</CsoundSynthesizer>
