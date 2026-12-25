<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-hansson-loops-modern.csd: Three Loops with Three Lengths
// Hansson. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(1, 0, 4096, 10, 1, 0, 0.2, 0, 0.1, 0, 0.01) // sine wave with partials
gscale1@global:i = ftgen(2, 0, 8, -2, 7.04, 8.01, 8.02, 8.05, 8.08, 9.03, 9.05, 9.09) // table with pitches
gscale2@global:i = ftgen(3, 0, 8, -2, 10.03, 9.01, 9.06, 9.03, 9.04, 9.10, 9.12, 10.00) // table with pitches
gscale3@global:i = ftgen(4, 0, 8, -2, 6.07, 6.04, 7.02, 7.07, 7.02, 6.10, 7.07, 7.05) // table with pitches
gtrig1@global:i = ftgen(5, 0, 8, 2, 1, 0, 1, 1, 1, 1, 1, 0) // trigger points 1st layer
gtrig2@global:i = ftgen(6, 0, 8, 2, 1, 0, 1, 0, 1, 0, 1, 0) // trigger points 2nd layer
gtrig3@global:i = ftgen(6, 0, 8, 2, 1, 1, 0, 1, 1, 0, 0, 1) // trigger points 2nd layer

instr 1

  itempo:i = 0.06                                         // tempo 2 b.p.s

  kmetro:k = metro(60 / itempo)
  beat1:i = 3
  loopdur1:i = (beat1 + 1) * itempo

  if (kmetro == 1) then
start1a:                                                  // start outer loop
  timout 0, loopdur1, loop1a
  reinit start1a

loop1a:
  count1:i = -1                                           // in order to have icount begin on zero

start2a:                                                  // start inner loop
  timout 0, itempo, loop2a
  reinit start2a

loop2a:

  count1 = count1 + 1

  freq1:i = table:i(count1, gscale1)
  trig1:i = table:i(count1, gtrig1)

  schedwhen trig1, 8, 0, 0.95, 1, freq1

  rireturn

  if (count1 == beat1) then                               // restart outer loop after last beat
  reinit start1a
  endif
  endif

  beat2:i = 2
  loopdur2:i = (beat2 + 1) * itempo

  if (kmetro == 1) then
start1b:                                                  // start outer loop
  timout 0, loopdur2, loop1b
  reinit start1b

loop1b:

  count2:i = -1

start2b:                                                  // start inner loop
  timout 0, itempo, loop2b
  reinit start2b

loop2b:

  time2:k = phasor:k(1 / itempo)
  count2 = count2 + 1

  freq2:i = table:i(count2, gscale2)
  trig2:i = table:i(count2, gtrig2)

  schedwhen trig2, 8, 0, 0.75, 1, freq2

  rireturn

  if (count2 == beat2) then                               // restart outer loop after last beat
  reinit start1b
  endif
  endif

  beat3:i = 3
  loopdur3:i = (beat3 + 1) * itempo

  if (kmetro == 1) then
start1c:                                                  // start outer loop
  timout 0, loopdur3, loop1c
  reinit start1c

loop1c:

  count3:i = -1

start2c:                                                  // start inner loop
  timout 0, itempo, loop2c
  reinit start2c

loop2c:

  time3:k = phasor:k(1 / itempo)
  count3 = count3 + 1

  freq3:i = table:i(count3, gscale3)
  trig3:i = table:i(count3, gtrig3)

  schedwhen trig3, 8, 0, 0.75, 1, freq3

  rireturn

  if (count3 == beat3) then                               // restart outer loop after last beat
  reinit start1c
  endif
  endif

endin

instr 8

  cps:i = cpspch(p5)

  env:a = expseg:a(0.001, 0.01, 0.5, p3 - 0.01, 0.001)

  a1:a = oscil:a(p4 * env, cps, gsine)

  left:a = a1 * 0.7
  right:a = a1 * 0.3

  outs left * 0.7, right * 0.7

endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
