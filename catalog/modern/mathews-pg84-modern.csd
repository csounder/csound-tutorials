<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mathews-pg84-modern.csd: Page 84: A Theme Times a Theme
// Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, -7, 0, 50, .999, 155, .999, 101, -.999, 155, -.999, 50, 0)  // GEN7
Tab30@global:i = ftgen(30, 0, 4, -2, 0, 2, 0, 316.225)  // GEN2
Tab31@global:i = ftgen(31, 0, 4, -2, 2, 2, 4, 446.685)  // GEN2
Tab32@global:i = ftgen(32, 0, 4, -2, 4, 1.5, 2, 630.967)  // GEN2
Tab33@global:i = ftgen(33, 0, 4, -2, 5.5, 0.5, -3, 891.250)  // GEN2
Tab34@global:i = ftgen(34, 0, 4, -2, 6, 2, 0, 1258.92)  // GEN2
Tab40@global:i = ftgen(40, 0, 4, -2, 0, 1.08, 0, 1.584)  // GEN2
Tab41@global:i = ftgen(41, 0, 4, -2, 1.5, .375, 2, 1.258)  // GEN2
Tab42@global:i = ftgen(42, 0, 4, -2, 2, .75, -1, 1)  // GEN2
Tab43@global:i = ftgen(43, 0, 4, -2, 3, .75, 0, .794)  // GEN2
Tab44@global:i = ftgen(44, 0, 4, -2, 4, 0, 0, 0)  // GEN2/required for theme duration to equal 4

instr 1

  istart:i = p2
  igain:i = p4
  table1_a:i = p5
  table2_a:i = p6
  table1_b:i = p7
  table2_b:i = p8
  basepch:i = p9
  itempo:i = p10

  // [Number of note events]
  events_a:i = table2_a - table1_a
  events_b:i = table2_b - table1_b

  // [get total duration of theme B]
  ctr:i = 0
  length_b:i = 0

getduration:
  // [get the start time and duration of each note in theme b]
  temp1:i = tablei:i(0, ctr + table1_b)
  temp2:i = tablei:i(1, ctr + table1_b)

  // [get duration of theme a]
  if (length_b < (temp1 + temp2)) then
  length_b = temp1 + temp2
  endif

  // [control statement stuff]
  ctr = ctr + 1
  if (ctr <= events_b) igoto getduration

  // [create score events]
  ctr = 0

theme_a:
  start_a:i = tablei:i(0, ctr + table1_a)
  dur_a:i = tablei:i(1, ctr + table1_a)
  pch_a:i = tablei:i(2, ctr + table1_a)
  amp_a:i = tablei:i(3, ctr + table1_a)
  ctr2:i = 0

theme_b:
  start_b:i = tablei:i(0, ctr2 + table1_b)
  dur_b:i = tablei:i(1, ctr2 + table1_b)
  pch_b:i = tablei:i(2, ctr2 + table1_b)
  amp_b:i = tablei:i(3, ctr2 + table1_b)

  when:i = start_a + (start_b / length_b * dur_a)
  dur:i = dur_a * dur_b / length_b
  pch:i = cpspch(basepch) * (2^((pch_a + pch_b) / 12))
  amp:i = amp_a * amp_b * igain

  tmp:i = 60 / itempo
  when = when * tmp

  event_i "i", 2, when, dur * tmp, amp, pch

  ctr2 = ctr2 + 1
  if (ctr2 <= events_b) igoto theme_b

  ctr = ctr + 1
  if (ctr <= events_a) igoto theme_a

endin

instr 2

  a2:a = oscil:a(p4 * 8, p5, 1)
  outall a2 / 32768

endin
</CsInstruments>
<CsScore>
// Structure of a theme table
// [0] = start time
// [1] = duration
// [2] = note, in half steps relative to starting base pitch
// [3] = amplitude

t 0 60

// Theme A * Theme B
i 1 0 0 1 30 34 40 44 8.05 60

// Theme A * Theme B != Theme B * Theme A * Not Commutative
i 1 10 0 1 40 44 30 34 8.05 60
f 0 14
e
</CsScore>
</CsoundSynthesizer>
