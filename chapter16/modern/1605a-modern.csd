<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1605a-modern.csd: The Duffing Equation, Step by Step
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1605                                   // x'' + x = e * x^3, at any pitch
  setksmps(1)                                // one step for each sample
  h:i = 2 * $M_PI * p5 / sr                    // how far to go in one step
  e:k = line(p6, p3, p7)                     // from a pure tone toward the edge
  x:a = init(1)
  y:a = init(0)
  x = x + h * y
  y = y + h * (e * x * x * x - x)
  outall(x * linseg:k(0, 0.02, p4, p3 - 0.12, p4, 0.1, 0))
endin
</CsInstruments>
<CsScore>
// E GROWS TO .6: THE PITCH SINKS
//ins   strt  dur  amp  freq  e1  e2
i 1605  0     6    .4   220   0   .6

// E GOES BELOW ZERO: THE PITCH RISES
//ins   strt  dur  amp  freq  e1  e2
i 1605  6.5   6    .4   220   0   -8
</CsScore>
</CsoundSynthesizer>
