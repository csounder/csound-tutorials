<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1007-modern.csd: TB-303 Emulator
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
Pulse@global:i    = ftgen(5, 0, 256, 7, 1, 64, 1, 0, -1, 192, -1)  // pulse
Distort@global:i  = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 400, -.7, 140, .7, 400, .78, 42, .8)  // distortion curve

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

instr 1007                                 // TB-303 emulator
  setksmps(1)                              // one control period for every sample
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(p6, 0.5 * p3, 0.2 * p6, 0.5 * p3, 0.1 * p6)
  wave:a = oscil(p4, cpspch(p5), p8)

  // separate the ringing from the plain lowpass, and distort only the ringing
  plain:a = tone(wave, sweep)
  ringing:a = rezzy2(wave, sweep, p7) - plain
  outall(env * (tablei(ringing / 3, Distort, 1, 0.5) * 0.6 + plain))
endin
</CsInstruments>
<CsScore>
r 4 NN                 // play it four times
t 0 400
//ins   strt  dur  amp   pch   fco  rez  wave
i 1007  0     1    0.15  6.07  5    50   3
i 1007  +     .    <     6.07  <    .    3
i 1007  .     .    <     6.05  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    <     6.07  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    <     6.10  <    .    3
i 1007  .     .    0.24  6.06  100  20   3
</CsScore>
</CsoundSynthesizer>
