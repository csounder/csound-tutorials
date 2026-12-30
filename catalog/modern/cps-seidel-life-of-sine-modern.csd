<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-life-of-sine-modern.csd: Life of Sine
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 16384, -7, 1.9375, 15564.7998046875, 1.015625, 819.2001953125, 1.015625)
Tab3@global:i = ftgen(3, 0, 16384, -7, 0.5161290169, 15564.7998046875, 0.9846153855, 819.2001953125, 0.9838319421)

gTblSz@global:i = 1048577

// sine wave
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

// initial ratio of oscillator 2 (31/16)
gkf2@global:k init 1.9375

// initial ratio of oscillator 3 (16/32
gkf3@global:k init 0.516129

opcode pan_equal_power(ain:a, kpan:k):(a, a)
  angl:k = 1.57079633 * (kpan + 0.5)
  xout ain * sin(angl), ain * cos(angl)
endop

instr 1        // oscillator 1
  dur:i = p3   // duration
  amp:i = ampdb(p4) // amplitude
  ifn:i = p5   // function table number
  freq:i = p6  // frequency
  ipan:i = p7  // pan (-0.5 to 0.5)
  rise:i = p8  // rise time
  fall:i = p9  // fall time

  env:k = linen:k(amp, rise, dur, fall)
  aout:a = poscil3:a(env, freq, ifn)

  Left:a, Right:a pan_equal_power aout, ipan
  outc Left*0.324, Right*0.324
endin

instr 2        // oscillator 2
  dur:i = p3   // duration
  amp:i = ampdb(p4) // amplitude
  ifn:i = p5   // function table number
  freq:i = p6  // frequency
  ipan:i = p7  // pan (-0.5 to 0.5)
  rise:i = p8  // rise time
  fall:i = p9  // fall time

  env:k = linen:k(amp, rise, dur, fall)
  aout:a = poscil3:a(env, freq * gkf2, ifn)

  Left:a, Right:a pan_equal_power aout, ipan
  outc Left*0.324, Right*0.324
endin

instr 3        // oscillator 3
  dur:i = p3   // duration
  amp:i = ampdb(p4) // amplitude
  ifn:i = p5   // function table number
  freq:i = p6  // frequency
  ipan:i = p7  // pan (-0.5 to 0.5)
  rise:i = p8  // rise time
  fall:i = p9  // fall time

  env:k = linen:k(amp, rise, dur, fall)
  aout:a = poscil3:a(env, freq * gkf3, ifn)

  Left:a, Right:a pan_equal_power aout, ipan
  outc Left*0.324, Right*0.324
endin

instr 4        // untitled
  phase:k = line:k(p4, p3, p5)
  gkf2 = tablei:k(phase, p6, 1)
endin

instr 5        // untitled
  phase:k = line:k(p4, p3, p5)
  gkf3 = tablei:k(phase, p6, 1)
endin
</CsInstruments>
<CsScore>
i 1 0.0  240 -6.5 1 240 0    0.1 4
i 2 5.0  235 -6.5 1 240 -0.4 0.1 4
i 3 10.0 230 -6.5 1 240 0.4  0.1 4
i 4 15.0 225 0.0  1 2
i 5 15.0 225 0.0  1 3
e
</CsScore>
</CsoundSynthesizer>
