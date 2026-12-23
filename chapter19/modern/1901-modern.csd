<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1901-modern.csd: A Waveguide Bass
// Hans Mikelson. From The Csound Book, chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1901                                   // waveguide plucked bass
  setksmps(8)                                // a short control period for the feedback
  period:i = 1 / cpspch(p5)
  pluck:i = period * p6

  // one triangle wave, softened, is the pluck
  triangle:k = linseg(0, pluck / 4, -p4 / 2, pluck / 2, p4 / 2, pluck / 4, 0, p3 - pluck, 0)
  pick:a = tone(a(triangle), 200)

  // the string: a delay line, a lowpass filter, and a filter that removes any offset
  string:a = init(0)
  before:a = init(0)
  clean:a = init(0)
  clean = string - before + 0.99 * clean
  before = string
  string = tone(delay(clean + pick, period - 13 / sr), 400)

  // the body swells after the pluck
  swell:k = linseg(0, 1.5, 1, 1.5, 0)
  body:a = reson(string, 110, 40) / 5000 + reson(string, 70, 20) / 50000
  outall(50 * linseg:k(0, 0.01, 1, p3 - 0.11, 1, 0.1, 0) * (string + swell * body))
endin
</CsInstruments>
<CsScore>
r 3 NN                 // play it three times
t 0 600
//ins   strt  dur  amp    pch   pluck
i 1901  0     4    0.057  6.00  .25
i 1901  +     2    0.057  6.01  .25
i 1901  .     4    0.057  6.05  .5
i 1901  .     2    0.027  6.04  1
i 1901  .     4    0.057  6.03  .5
i 1901  .     16   0.057  6.00  .5
</CsScore>
</CsoundSynthesizer>
