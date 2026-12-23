<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1002-modern.csd: Resonant Lowpass Filter Instruments
// Hans Mikelson. From The Csound Book, chapter 10. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 1024, 10, 1)  // sine
Square@global:i    = ftgen(2, 0, 256, 7, -1, 128, -1, 0, 1, 128, 1)  // square
Saw@global:i       = ftgen(3, 0, 256, 7, 1, 256, -1)  // sawtooth
Triangle@global:i  = ftgen(4, 0, 256, 7, -1, 128, 1, 128, -1)  // triangle
Pulse@global:i     = ftgen(5, 0, 256, 7, 1, 64, 1, 0, -1, 192, -1)  // pulse
Snowflake@global:i = ftgen(6, 0, 8192, 7, 0, 2048, 0, 0, -1, 2048, -1, 0, 1, 2048, 1, 0, 0, 2048, 0)  // a wave with steps and flats
Distort@global:i   = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 400, -.7, 140, .7, 400, .78, 42, .8)  // distortion curve

step@global:i = init(10)                   // samples in one step of the filters (the CD used ksmps = 10)

// Hans Mikelson's two-pole resonant lowpass filter
opcode rezzy2(in:a, cutoff:k, q:i):(a)
  b1:k = 100 / q / sqrt(cutoff) - 1        // keep cutoff and resonance apart
  b2:k = 1000 / cutoff
  before:a delayr 2 * step / sr
  last:a = deltapn(step)
  out:a = ((b1 + 2 * b2) * last - b2 * before + in) / (1 + b1 + b2)
  delayw(out)
  xout(out)
endop

instr 1005                                 // table
  setksmps(1)
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  wave:a = oscil(p4, cpspch(p5), p8)
  outall(rezzy2(wave, sweep, p7) * env)
endin

instr 1006                                 // pulse-width modulation
  setksmps(1)
  pitch:i = cpspch(p5)
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  width:k = oscil(1.5, pitch / 440, Sine)
  square:k = oscil(pitch * width, pitch, Square)
  wave:a = oscil(p4, pitch + square, p8)
  outall(rezzy2(wave, sweep, p7) * env)
endin

instr 1007                                 // table and distortion
  setksmps(1)
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(p6, 0.5 * p3, 0.2 * p6, 0.5 * p3, 0.1 * p6)
  wave:a = oscil(p4, cpspch(p5), p8)
  plain:a = tone(wave, sweep)
  ringing:a = rezzy2(wave, sweep, p7) - plain
  outall(env * (tablei(ringing / 3, Distort, 1, 0.5) * 0.6 + plain))
endin

instr 1008                                 // noise
  setksmps(1)
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(0.1 * p5, 0.5 * p3, p5, 0.5 * p3, 0.1 * p5)
  outall(rezzy2(rand:a(p4), sweep, p6) * env)
endin

instr 1009                                 // buzz, with p8 partials
  setksmps(1)
  env:k = linseg(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  sweep:k = linseg(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  outall(rezzy2(buzz(p4, cpspch(p5), p8, Sine), sweep, p7) * env)
endin

instr 1010                                 // FM
  setksmps(1)
  env:k = linseg(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)
  index:k = linseg(0.2, 0.2 * p3, 2, 0.6 * p3, 0.5, 0.2 * p3, 0.2)
  sweep:k = linseg(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  wave:a = foscil(p4, cpspch(p5), p9, p10, index, p8)
  outall(rezzy2(wave, sweep, p7) * env)
endin

instr 1011                                 // 4 poles
  setksmps(1)
  env:k = linseg(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)
  sweep1:k = linseg(0.1 * p6, 0.3 * p3, p6, 0.7 * p3, 0.1 * p6)
  sweep2:k = linseg(0.1 * p8, 0.3 * p3, p8, 0.7 * p3, 0.1 * p8)
  wave:a = oscil(p4, cpspch(p5), p10)
  outall(rezzy2(rezzy2(wave, sweep1, p7), sweep2, p9) * env)
endin

instr 1012                                 // 6 poles, for formants
  setksmps(1)
  env:k = linseg(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)
  sweep1:k = linseg(0.1 * p6, 0.5 * p3, p6, 0.5 * p3, 0.1 * p6)
  sweep2:k = linseg(0.1 * p8, 0.2 * p3, p8, 0.8 * p3, 0.1 * p8)
  sweep3:k = linseg(0.1 * p10, 0.8 * p3, p10, 0.2 * p3, 0.1 * p10)
  wave:a = oscil(p4, cpspch(p5), p12)
  outall(rezzy2(rezzy2(rezzy2(wave, sweep1, p7), sweep2, p9), sweep3, p11) * env)
endin

instr 1013                                 // Mandelbrot's snowflake, 4 poles
  setksmps(1)
  pitch:i = cpspch(p5)
  env:k = linseg(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)
  sweep:k = expseg(0.1 * p6, 0.1 * p3, p6, 0.9 * p3, 0.01 * p6)
  sweep = sweep + (oscil:k(1, 6, Sine) + 1) * sweep * 0.6
  wave:a = oscil(p4, pitch, Snowflake) + oscil(p8, pitch * 4, Snowflake) + oscil(p9, pitch / 4, Snowflake)
  outall(rezzy2(rezzy2(wave, sweep, p7), sweep, p7) * env)
endin

instr 1014                                 // flowsnake, 4 poles
  setksmps(1)
  pitch:i = cpspch(p5)
  env:k = linseg(0, 0.01, 1, p3 - 0.03, 1, 0.01, 0, 0.01, 0)
  sweep:k = linseg(0.1 * p6, 0.1 * p3, p6, 0.9 * p3, 0.1 * p6)
  wave:a = oscil(p4, pitch, Triangle) + oscil(p8, pitch * 2, Triangle) + oscil(p9, pitch / 2, Triangle)
  outall(rezzy2(rezzy2(wave, sweep, p7), sweep, p7) * env)
endin
</CsInstruments>
<CsScore>
t 0 200
//ins   strt  dur  amp   pch   fco  rez  wave
i 1006  0     8    0.15  8.05  100  20   2
//ins   strt  dur  amp   pch   fco  rez  wave
i 1005  8     1    0.15  8.02  90   30   3
i 1005  +     .    .     8.03  80   35   3
i 1005  .     .    .     8.00  70   40   3
i 1005  .     .    .     7.10  60   45   3
//ins   strt  dur  amp   pch   fco  rez  wave
i 1007  12    1    0.15  6.05  5    50   3
i 1007  +     .    <     6.02  <    .    3
i 1007  .     .    <     7.03  <    .    3
i 1007  .     .    <     6.05  <    .    3
i 1007  .     .    <     6.03  <    .    3
i 1007  .     .    <     6.03  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    0.24  6.00  100  20   3
//ins   strt  dur  amp   fco  rez
i 1008  20    8    0.15  100  100
//ins   strt  dur  amp  pch   fco  rez  partials
i 1009  28    4    0.3  8.03  100  20   10
//ins   strt  dur  amp    pch   fco  rez  amp2    amp3
i 1014  32    2    0.09   8.00  70   20   0.0015  0.0003
i 1014  +     4    0.054  8.03  60   22   0.0018  0.0004
//ins   strt  dur  amp   pch   fco  rez  wave  car  mod
i 1010  38    1    0.15  8.02  90   30   3     1    2
i 1010  +     .    .     8.03  80   35   3     2    1
i 1010  .     .    .     8.00  70   40   3     1    3
i 1010  .     .    .     7.10  60   45   3     3    1
s

r 8 NN                 // eight times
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
