<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1011-modern.csd: A Four-Pole Filter
// Hans Mikelson. From The Csound Book, chapter 10. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Saw@global:i = ftgen(3, 0, 256, 7, 1, 256, -1)  // sawtooth

// Hans Mikelson's two-pole resonant lowpass filter
opcode rezzy2(in:a, cutoff:k, q:i):(a)
  b1:k = 100 / q / sqrt(cutoff) - 1        // keep cutoff and resonance apart
  b2:k = 1000 / cutoff
  last:a = init(0)
  before:a = init(0)
  out:a = ((b1 + 2 * b2) * last - b2 * before + in) / (1 + b1 + b2)
  before = last
  last = out
  xout(out)
endop

instr 1011                                 // 4 pole filter
  setksmps(1)                              // the filter needs every single sample
  env:k = linseg(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)
  sweep1:k = linseg(0.1 * p6, 0.3 * p3, p6, 0.7 * p3, 0.1 * p6)
  sweep2:k = linseg(0.1 * p8, 0.3 * p3, p8, 0.7 * p3, 0.1 * p8)
  wave:a = oscil(p4, cpspch(p5), p10)
  outall(rezzy2(rezzy2(wave, sweep1, p7), sweep2, p9) * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   pch   fco1  rez1  fco2  rez2  wave
i 1011  0     2    0.15  7.00  100   10    100   2     3
i 1011  2     2    0.15  7.00  100   10    20    5     3
i 1011  4     2    0.15  6.07  60    15    200   6     3
i 1011  6     2    0.15  6.00  150   20    60    8     3
</CsScore>
</CsoundSynthesizer>
