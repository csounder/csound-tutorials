<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1608-modern.csd: The van der Pol Oscillator
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1608                                   // y'' - e * y' * (1 - y^2) + y = 0
  setksmps(1)                                // one step for each sample
  h:i = 2 * $M_PI * p5 / sr
  e:k = expon(p6, p3, p7)
  y:a = init(0.01)                           // start near zero: it grows by itself
  v:a = init(0)
  y = y + h * v
  v = v + h * (e * (1 - y * y) * v - y)
  outall(y / 2 * linseg:k(p4, p3 - 0.1, p4, 0.1, 0))
endin
</CsInstruments>
<CsScore>
// A SMALL E: A SINE WAVE SWELLS UP TO A STEADY LEVEL
//ins   strt  dur  amp  freq  e1   e2
i 1608  0     4    .4   220   .02  .02

// E GROWS FROM .1 TO 8: THE SINE BECOMES A BUZZ
//ins   strt  dur  amp  freq  e1   e2
i 1608  4.5   8    .4   220   .1   8
</CsScore>
</CsoundSynthesizer>
