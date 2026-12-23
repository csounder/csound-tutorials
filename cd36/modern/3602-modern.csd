<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3602-modern.csd: The Generator and the String in One CSD
// Matt Ingalls. From The Csound Book, CD-ROM chapter 36. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8192, 10, 1)  // SINE
Gate@global:i    = ftgen(2, 0, 128, 7, 1, 128, 0)  // LINE DOWN
Vib@global:i     = ftgen(3, 0, 128, 5, .01, 128, 1)  // EXPONENTIAL CURVE UP
PanR@global:i    = ftgen(4, 0, 8192, 9, .25, 1, 0)  // A QUARTER OF A SINE
PanL@global:i    = ftgen(5, 0, 8192, 9, .25, 1, 90)  // A QUARTER OF A COSINE
T11@global:i     = ftgen(11, 0, 1025, -7, 1, 1025, 1)  // INSTRUMENT MIN, INSTRUMENT MAX, DURATION MIN, PAN MAX
T12@global:i     = ftgen(12, 0, 1025, -7, .8, 1025, .405)  // TIME TO THE NEXT NOTE MIN, TIME TO THE NEXT NOTE MAX
T13@global:i     = ftgen(13, 0, 1025, -7, 10, 1025, 10)  // DURATION MAX
T14@global:i     = ftgen(14, 0, 1025, -7, 0, 1025, 0)  // AMPLITUDE MIN, PAN MIN
T15@global:i     = ftgen(15, 0, 1025, -7, .18, 1025, .18)  // AMPLITUDE MAX
T16@global:i     = ftgen(16, 0, 1025, -7, 8, 1025, 6)  // PITCH MIN
T17@global:i     = ftgen(17, 0, 1025, -7, 8, 1025, 10)  // PITCH MAX
Values@global:i  = ftgen(90, 0, 8, -2, 0)  // THE SIX VALUES OF ONE NOTE
Gesture@global:i = ftgen(80, 0, 16, -2, 11, 11, 12, 12, 11, 13, 14, 15, 16, 17, 14, 11)  // THE NUMBERS OF THE TWELVE TABLES

instr 1                                  // a schottstaedt string
  amp:i = p4
  cps:i = cpsoct(p5)
  // keep the pan between 0 and 1
  panfac:i = (p6 > 1 ? 1 : p6)
  panfac = (p6 < 0 ? 0 : panfac)
  // from a straight line to a more natural curve
  lpan:i = tablei:i(panfac, 5, 1)
  rpan:i = tablei:i(panfac, 4, 1)
  ndx1:i = 7.5 / log(cps)
  ndx2:i = (8.5 - log(cps)) / (3 + cps * 1000)
  ndx3:i = 1.25 / sqrt(cps)
  // vibrato
  krnd:k = randi:k(0.0075, 15)
  vibe:k = oscil1i(0, 0.015, p3 / 4, 3)  // envelope for the vibrato
  vib:k = oscili:k(krnd + vibe, 5.5 * vibe, 1)
  // noise of the attack
  gaten:k = oscil1i(0, amp / 5, 0.2, 2)
  rnd2:k = randi:k(gaten, 0.2 * cps)
  anoise:a = oscili:a(rnd2, 2000, 1)
  // main unit
  gate:k = oscil1i(0, 1, 0.2, 2)         // envelope for the indexes, for the chiff
  mod1:a = oscili:a((gate + ndx1) * cps, cps, 1)
  mod2:a = oscili:a((gate + ndx2) * 3 * cps, 3 * cps, 1)
  mod3:a = oscili:a((gate + ndx3) * 4 * cps, 4 * cps, 1)
  mods:a = cps + mod1 + mod2 + mod3
  sig:a = oscili:a(amp, mods * (vib + 1), 1)
  sigs:a = linen:a(sig + anoise, 0.2, p3, 0.2)
  outch 1, sigs * lpan, 2, sigs * rpan
endin

instr 10                                 // generate a gesture of notes
  // p4: the table with the numbers of all the other tables
  // p5: seed.  p6: quantize the starts, in seconds, or 0
  // p7: 1 = notes can end after the gesture, 0 = they cannot
  // p8: random distribution. 1 = even, 2 or more = mostly near the minimum
  seed p5
  istart:i = 0
  while istart < p3 do
  where:i = istart / p3                  // where we are in the gesture, 0 to 1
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
  prints "i%d %7.3f %6.3f %5.3f %6.3f %5.3f\n", nsno, when, dur, amp, ipitch, ipan
  event_i "i", int(nsno), when, dur, amp, ipitch, ipan
  endif
  istart = istart + (next < 0.001 ? 0.001 : next)
  od
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  table  seed  quant  overlap  dist
i 10   0     60   80     123   0      0        1
f0 60.5
</CsScore>
</CsoundSynthesizer>
