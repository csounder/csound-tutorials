<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3604-modern.csd: Random Chords, Random Orchestration
// Matt Ingalls. From The Csound Book, CD-ROM chapter 36. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8192, 10, 1)  // SINE
Pipe@global:i    = ftgen(3, 0, 8192, 10, 1, .5, .3, .2, .1, .1)  // SIX HARMONICS
T11@global:i     = ftgen(11, 0, 1025, -7, 1, 1025, 1)  // INSTRUMENT MIN, PAN MAX
T12@global:i     = ftgen(12, 0, 1025, -7, 3.99, 1025, 3.99)  // INSTRUMENT MAX
T13@global:i     = ftgen(13, 0, 1025, -7, .05, 1025, .05)  // TIME TO THE NEXT NOTE MIN
T14@global:i     = ftgen(14, 0, 1025, -7, .12, 1025, .12)  // TIME TO THE NEXT NOTE MAX
T15@global:i     = ftgen(15, 0, 1025, -7, .5, 1025, 2)  // DURATION MIN
T16@global:i     = ftgen(16, 0, 1025, -7, 1, 1025, 4)  // DURATION MAX
T17@global:i     = ftgen(17, 0, 1025, -7, .06, 1025, .06)  // AMPLITUDE MIN
T18@global:i     = ftgen(18, 0, 1025, -7, .22, 1025, .22)  // AMPLITUDE MAX
T19@global:i     = ftgen(19, 0, 1025, -7, 6, 1025, 6)  // PITCH MIN
T20@global:i     = ftgen(20, 0, 1025, -7, 10, 1025, 10)  // PITCH MAX
T21@global:i     = ftgen(21, 0, 1025, -7, 0, 1025, 0)  // PAN MIN
Values@global:i  = ftgen(90, 0, 8, -2, 0)  // THE SIX VALUES OF ONE NOTE
Gesture@global:i = ftgen(80, 0, 16, -2, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 11)  // THE NUMBERS OF THE TWELVE TABLES

instr 1                  // a small bell
  env:k = expseg:k(p4, p3, p4 * 0.001)
  ndx:k = expseg:k(3, p3, 0.1)
  sig:a = foscili(env, cpsoct(p5), 1, 2.76, ndx, 1)
  outch 1, sig * sqrt(1 - p6), 2, sig * sqrt(p6)
endin

instr 2                  // a plucked string
  sig:a = pluck(p4 * 1.4, cpsoct(p5), cpsoct(p5), 0, 1)
  sig = linen:a(sig, 0, p3, 0.05)
  outch 1, sig * sqrt(1 - p6), 2, sig * sqrt(p6)
endin

instr 3                  // an organ pipe
  env:k = linen:k(p4 * 0.6, 0.03, p3, p3 * 0.5)
  sig:a = oscili:a(env, cpsoct(p5), 3)
  outch 1, sig * sqrt(1 - p6), 2, sig * sqrt(p6)
endin

instr 10                 // generate a gesture of notes
  // p4: the table with the numbers of all the other tables
  // p5: seed.  p6: quantize the starts, in seconds, or 0
  // p7: 1 = notes can end after the gesture, 0 = they cannot
  // p8: random distribution. 1 = even, 2 or more = mostly near the minimum
  seed p5
  istart:i = 0
  while istart < p3 do
  where:i = istart / p3  // where we are in the gesture, 0 to 1
  // six parameters: instrument, time to the next note, duration, amplitude, pitch, pan
  param:i = 0
  while param < 6 do
  mintab:i = table:i(param * 2, p4)
  maxtab:i = table:i(param * 2 + 1, p4)
  imin:i = tablei:i(where, mintab, 1)
  imax:i = tablei:i(where, maxtab, 1)
  irnd:i = random:i(0, 1)
  value:i = imin + (imax - imin) * irnd^p8
  tablew value, param, 90
  param = param + 1
  od
  nsno:i = table:i(0, 90)
  next:i = table:i(1, 90)
  dur:i = table:i(2, 90)
  amp:i = table:i(3, 90)
  ipitch:i = table:i(4, 90)
  ipan:i = table:i(5, 90)
  when:i = (p6 > 0 ? int(istart / p6 + 0.5) * p6 : istart)
  dur = (p7 == 0 && when + dur > p3 ? p3 - when : dur)
  if dur > 0.001 then
  event_i "i", int(nsno), when, dur, amp, ipitch, ipan
  endif
  istart = istart + (next < 0.001 ? 0.001 : next)
  od
endin
</CsInstruments>
<CsScore>
// WITHOUT QUANTIZE
//ins  strt  dur  table  seed  quant  overlap  dist
i 10   0     12   80     3     0      1        1

// QUANTIZED TO ONE SECOND: CHORDS
//ins  strt  dur  table  seed  quant  overlap  dist
i 10   15    24   80     3     1      1        1

// QUANTIZED TO A QUARTER OF A SECOND
//ins  strt  dur  table  seed  quant  overlap  dist
i 10   42    12   80     5     .25    1        1
f0 57
</CsScore>
</CsoundSynthesizer>
