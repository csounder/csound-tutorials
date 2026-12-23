<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1006-modern.csd: Pulse-Width Modulation
// Hans Mikelson. From The Csound Book, chapter 10. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 1024, 10, 1)  // sine
Square@global:i = ftgen(2, 0, 256, 7, -1, 128, -1, 0, 1, 128, 1)  // square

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

instr 1006                                 // PWM rezzy synth
  setksmps(1)                              // the filter needs every single sample
  pitch:i = cpspch(p5)
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)

  // speed up in one half of the cycle and slow down in the other
  width:k = oscil(1.5, pitch / 440, Sine)
  square:k = oscil(pitch * width, pitch, Square)
  wave:a = oscil(p4, pitch + square, p8)
  outall(rezzy2(wave, sweep, p7) * env)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   pch   fco  rez  wave
i 1006  0     8    0.12  7.05  100  10   2
</CsScore>
</CsoundSynthesizer>
