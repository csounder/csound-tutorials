<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1205-modern.csd: A Yamaha DX7 with Six Operators
// Russell Pinkston. From The Csound Book, chapter 12. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 512, 10, 1)  // sine
Carrier@global:i   = ftgen(2, 0, 128, 7, 0, 10, .003, 10, .013, 10, .031, 10, .079, 10, .188, 10, .446, 5, .690, 5, 1.068, 5, 1.639, 5, 2.512, 5, 3.894, 5, 6.029, 5, 9.263, 4, 13.119, 29, 13.119)  // output level to amplitude, for carriers
KeyRate@global:i   = ftgen(3, 0, 128, 7, 0, 128, 1)  // rate scaling
Rise@global:i      = ftgen(4, 0, 128, -7, 38, 5, 22.8, 5, 12, 5, 7.5, 5, 4.8, 5, 2.7, 5, 1.8, 5, 1.3, 8, .737, 3, .615, 3, .505, 3, .409, 3, .321, 6, .080, 6, .055, 2, .032, 3, .024, 3, .018, 3, .014, 3, .011, 3, .008, 3, .008, 3, .007, 3, .005, 3, .003, 32, .003)  // rate to time, for rises
RisePct@global:i   = ftgen(5, 0, 128, -7, .00001, 31, .00001, 4, .02, 5, .06, 10, .14, 10, .24, 10, .35, 10, .50, 10, .70, 5, .86, 4, 1.0, 29, 1.0)  // how much of the rise
Decay@global:i     = ftgen(6, 0, 128, -7, 318, 4, 181, 5, 115, 5, 63, 5, 39.7, 5, 20, 5, 11.2, 5, 7, 8, 5.66, 3, 3.98, 6, 1.99, 3, 1.34, 3, .99, 3, .71, 5, .41, 3, .15, 3, .081, 3, .068, 3, .047, 3, .037, 3, .025, 3, .02, 3, .013, 3, .008, 36, .008)  // rate to time, for decays
DecayPct@global:i  = ftgen(7, 0, 128, -7, .00001, 10, .25, 10, .35, 10, .43, 10, .52, 10, .59, 10, .70, 10, .77, 10, .84, 10, .92, 9, 1.0, 29, 1.0)  // how much of the decay
Modulator@global:i = ftgen(8, 0, 128, -7, 0, 10, .000477, 10, .002, 10, .00493, 10, .01257, 10, .02992, 10, .07098, 5, .10981, 5, .16997, 5, .260855, 5, .39979, 5, .61974, 5, .95954, 5, 1.47425, 4, 2.08795, 29, 2.08795)  // output level to deviation, for modulators
Velocity@global:i  = ftgen(9, 0, 129, 9, .25, 1, 0)  // velocity to amplitude
Touch@global:i     = ftgen(10, 0, 8, -7, 0, 8, 1)  // velocity sensitivity
Feedback@global:i  = ftgen(11, 0, 8, -7, 0, 8, 7)  // feedback, 0 to 7
Op1@global:i       = ftgen(12, 0, 32, -2, 99, 1, 99, 33, 14, 38, 99, 80, 0, 0, 0, 1, 1, 0, 2)  // operator 1
Op2@global:i       = ftgen(13, 0, 32, -2, 67, 6, 75, 45, 36, 19, 99, 87, 0, 0, 0, 0, 11.22, -2, 2)  // operator 2
Op3@global:i       = ftgen(14, 0, 32, -2, 99, 7, 99, 30, 34, 46, 99, 80, 0, 0, 0, 0, .5, 0, 0)  // operator 3
Op4@global:i       = ftgen(15, 0, 32, -2, 78, 7, 90, 67, 21, 82, 99, 85, 0, 0, 0, 0, 7, 0, 0)  // operator 4
Op5@global:i       = ftgen(16, 0, 32, -2, 99, 4, 99, 64, 0, 8, 85, 48, 0, 0, 0, 0, 3, 0, 0)  // operator 5
Op6@global:i       = ftgen(17, 0, 32, -2, 99, 1, 99, 82, 75, 0, 99, 87, 0, 0, 0, 1, 2570, 0, 0)  // operator 6

// time to go from one envelope level to the next at a Yamaha rate (all 0 to 99)
opcode segment(from:i, to:i, rate:i):(i)
  curve:i = to > from ? Rise : Decay
  time:i = table(min(rate, 99), curve)
  part:i = abs(table(from, curve + 1) - table(to, curve + 1))
  time = abs(time * part)
  xout(time == 0 ? 0.001 : time)
endop

// Reads one operator's 15 numbers. Gives back its level from 0 to 99,
// its frequency, and the length of its final decay.
opcode operator(op:i, pitch:i, key:i, velocity:i, dur:i):(k, i, i)
  // 0 level, 1 touch, 2-5 rates, 6-9 levels, 11 fixed or ratio, 12 frequency, 13 detune, 14 rate scaling
  touch:i = table(table(1, op), Touch)
  scale:i = table(0, op) / 99 * (1 - touch + touch * velocity)
  l1:i = table(6, op) * scale
  l2:i = table(7, op) * scale
  l3:i = table(8, op) * scale
  l4:i = table(9, op) * scale
  faster:i = key * table(14, op)             // high notes are quicker

  d1:i = segment(l4, l1, table(2, op) + faster)
  d2:i = segment(l1, l2, table(3, op) + faster)
  d3:i = segment(l2, l3, table(4, op) + faster)
  d4:i = l3 > l4 ? segment(l3, l4, table(5, op) + faster) : table(min(table(5, op) + faster, 99), Decay)

  // while the key is down the envelope moves; after that it falls to the last level
  held:k = linseg(l4, d1, l1, d2, l2, d3, l3, 1, l3)
  last:k = init(0)
  if timeinsts() <= dur then
    last = held
  endif
  final:k = linseg(1, dur, 1, d4, 0, 1, 0)

  freq:i = (table(11, op) > 0 ? table(12, op) : pitch * table(12, op)) + table(13, op) / 4
  xout(l4 + (last - l4) * final, freq, d4)
endop

// an oscillator whose phase is pushed by another signal
opcode modulated(freq:k, push:a):(a)
  phase:a = phasor(freq)
  xout(tablei:a(phase + push, Sine, 1, 0, 1))
endop

instr 1205                                   // DX7 emulator, algorithm 16
  setksmps(1)                                // the feedback loop needs every sample
  if active:i(1205) > 1 then                 // a new note cuts off the one before
    turnoff2i(1205, 1, 0)
  endif
  dur:i = p3                                   // the time that the key is held
  pitch:i = cpspch(p4)
  velocity:i = table(p5, Velocity)
  lowest:i = octpch(4.09)
  key:i = table((octpch(p4) - lowest) / (octpch(13.06) - lowest) * 127, KeyRate) * 6

  level1:k, hz1:i, release:i = operator(Op1, pitch, key, velocity, dur)
  level2:k, hz2:i, r2:i = operator(Op2, pitch, key, velocity, dur)
  level3:k, hz3:i, r3:i = operator(Op3, pitch, key, velocity, dur)
  level4:k, hz4:i, r4:i = operator(Op4, pitch, key, velocity, dur)
  level5:k, hz5:i, r5:i = operator(Op5, pitch, key, velocity, dur)
  level6:k, hz6:i, r6:i = operator(Op6, pitch, key, velocity, dur)
  p3 = dur + release                         // the note lasts until its carrier has died away

  // delayed vibrato
  depth:k = expseg(0.001, max(p7, 0.001), 1, 1, 1)
  vib:k = 1 + oscili:k(depth, depth * p9, Sine) * p8

  // algorithm 16: 6 (with feedback) into 5, 4 into 3, and 5, 3 and 2 into 1
  feedback:i = table(p11, Feedback) / (2 * $M_PI)
  op6:a = init(0)
  op6 = modulated(hz6 * vib, op6 * feedback) * tablei:k(level6, Modulator)
  op5:a = modulated(hz5 * vib, op6) * tablei:k(level5, Modulator)
  op4:a = oscili(tablei:k(level4, Modulator), hz4 * vib, Sine)
  op3:a = modulated(hz3 * vib, op4) * tablei:k(level3, Modulator)
  op2:a = oscili(tablei:k(level2, Modulator), hz2 * vib, Sine)
  op1:a = modulated(hz1 * vib, op2 + op3 + op5) * tablei:k(level1, Carrier)
  outch(1, op1 * p10 * sqrt(p6), 2, op1 * p10 * sqrt(1 - p6))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  pch   vel  pan  vdel  vwidth  lfo  peak  feed
i 1205  0     .49  6.00  107  0    0     0       0    0.6   7
i 1205  1.00  .54  6.07  107  1    .     .       .    .     .
i 1205  2.00  .16  6.08  85   .1   .     .       .    .     .
i 1205  2.49  .20  7.03  100  .9   .     .       .    .     .
i 1205  3.01  .20  7.04  84   .2   .     .       .    .     .
i 1205  3.50  .18  7.11  100  .8   .     .       .    .     .
i 1205  4.01  .15  8.00  85   .3   .     .       .    .     .
i 1205  4.24  .13  8.07  79   .7   .     .       .    .     .
i 1205  4.50  .07  8.08  82   .4   .     .       .    .     .
i 1205  4.72  .09  9.03  100  .6   .     .       .    .     .
i 1205  4.98  .16  9.00  110  .5   1     .05     7    .     .
f0 9                       // time for the final decay
</CsScore>
</CsoundSynthesizer>
