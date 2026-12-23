<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3603-modern.csd: A Cloud of Grains
// Matt Ingalls. From The Csound Book, CD-ROM chapter 36. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8192, 10, 1)  // SINE
Half@global:i    = ftgen(2, 0, 1024, 9, .5, 1, 0)  // HALF A SINE
T11@global:i     = ftgen(11, 0, 1025, -7, 1, 1025, 1)  // INSTRUMENT MIN, INSTRUMENT MAX
T12@global:i     = ftgen(12, 0, 1025, -5, .05, 1025, .004)  // TIME TO THE NEXT NOTE MIN
T13@global:i     = ftgen(13, 0, 1025, -5, .1, 1025, .008)  // TIME TO THE NEXT NOTE MAX
T14@global:i     = ftgen(14, 0, 1025, -7, .02, 1025, .05)  // DURATION MIN
T15@global:i     = ftgen(15, 0, 1025, -7, .05, 1025, .2)  // DURATION MAX
T16@global:i     = ftgen(16, 0, 1025, -7, .03, 1025, .03)  // AMPLITUDE MIN
T17@global:i     = ftgen(17, 0, 1025, -7, .4, 1025, .17)  // AMPLITUDE MAX
T18@global:i     = ftgen(18, 0, 1025, -7, 8, 1025, 6)  // PITCH MIN
T19@global:i     = ftgen(19, 0, 1025, -7, 8.1, 1025, 11)  // PITCH MAX
T20@global:i     = ftgen(20, 0, 1025, -7, .4, 1025, 0)  // PAN MIN
T21@global:i     = ftgen(21, 0, 1025, -7, .6, 1025, 1)  // PAN MAX
Values@global:i  = ftgen(90, 0, 8, -2, 0)  // THE SIX VALUES OF ONE NOTE
Gesture@global:i = ftgen(80, 0, 16, -2, 11, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21)  // THE NUMBERS OF THE TWELVE TABLES

instr 1                          // a grain
  env:k = oscil1i(0, p4, p3, 2)  // one half of a sine for the envelope
  sig:a = foscili(env, cpsoct(p5), 1, 1.41, 1.5, 1)
  outch 1, sig * sqrt(1 - p6), 2, sig * sqrt(p6)
endin

instr 10                         // generate a gesture of notes
  // p4: the table with the numbers of all the other tables
  // p5: seed.  p6: quantize the starts, in seconds, or 0
  // p7: 1 = notes can end after the gesture, 0 = they cannot
  // p8: random distribution. 1 = even, 2 or more = mostly near the minimum
  seed p5
  istart:i = 0
  while istart < p3 do
  where:i = istart / p3          // where we are in the gesture, 0 to 1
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
//ins  strt  dur  table  seed  quant  overlap  dist
i 10   0     20   80     7     0      1        1

// THE SAME LIMITS, MOSTLY NEAR THE MINIMUM
//ins  strt  dur  table  seed  quant  overlap  dist
i 10   22    12   80     8     0      1        4
f0 35
</CsScore>
</CsoundSynthesizer>
