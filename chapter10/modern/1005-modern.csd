<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1005-modern.csd: A Resonant Lowpass Filter
// Hans Mikelson. From The Csound Book, chapter 10. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 1024, 10, 1)  // sine
Square@global:i   = ftgen(2, 0, 256, 7, -1, 128, -1, 0, 1, 128, 1)  // square
Saw@global:i      = ftgen(3, 0, 256, 7, 1, 256, -1)  // sawtooth
Triangle@global:i = ftgen(4, 0, 256, 7, -1, 128, 1, 128, -1)  // triangle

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

instr 1005                                 // table-based rezzy synth
  setksmps(1)                              // the filter needs every single sample
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  wave:a = oscil(p4, cpspch(p5), p8)
  outall(rezzy2(wave, sweep, p7) * env)
endin
</CsInstruments>
<CsScore>
// SAWTOOTH, WITH MORE AND MORE RESONANCE
//ins   strt  dur  amp   pch   fco  rez  wave
i 1005  0     2    0.12  7.00  100  5    3
i 1005  2     2    0.12  7.00  100  20   3
i 1005  4     2    0.12  7.00  100  40   3

// SQUARE, TRIANGLE, AND SAWTOOTH AGAIN
//ins   strt  dur  amp   pch   fco  rez  wave
i 1005  6     2    0.12  6.07  100  20   2
i 1005  8     2    0.12  7.00  100  20   4
i 1005  10    2    0.12  6.07  100  40   3
</CsScore>
</CsoundSynthesizer>
