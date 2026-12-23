<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1902-modern.csd: A Slide-Flute
// Hans Mikelson. From The Csound Book, chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(3, 0, 1024, 10, 1)  // sine

instr 1902                                   // waveguide slide-flute
  setksmps(8)                                // a short control period for the feedback
  pitch:i = cpspch(p5)
  pressure:i = p6

  // the breath: a steady flow, vibrato and noise. It must stay between about -1 and 1
  flow:k = linseg(0, 0.06, 1.1 * pressure, 0.2, pressure, p3 - 0.16, pressure, 0.02, 0)
  depth:k = linseg(0, 0.5, 0, 0.5, 1, p3 - 1, 1)
  breath:a = p7 * rand:a(flow) + flow + oscil:k(depth * 0.1, 5, Sine)

  // blowing harder raises the pitch a little
  bore:a = 1 / pitch - breath / 20000 - 7 / sr + pitch / 12000000

  // the embouchure is half as long as the bore
  flute:a = init(0)
  mouth:a delayr 0.5 / pitch
  jet:a = deltapi(bore / 2)
  delayw(breath + flute * p8)
  tip:a = tone(jet - jet * jet * jet + flute * p9, 2000)

  tube:a delayr 1 / pitch
  flute = deltapi(bore)
  delayw(tip)
  outall(tip * p4 * linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0))
endin
</CsInstruments>
<CsScore>
t 0 600
//ins   strt  dur  amp   pch   press  breath  fb1  fb2
i 1902  0     16   0.48  8.00  .9     .036    .4   .4
i 1902  +     4    .     8.01  .95    .       .    .
i 1902  .     4    .     8.03  .97    .       .    .
i 1902  .     4    .     8.04  .98    .       .    .
i 1902  .     4    .     8.05  .99    .       .    .
i 1902  .     16   .     9.00  1.0    .       .    .
</CsScore>
</CsoundSynthesizer>
