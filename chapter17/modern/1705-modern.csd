<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1705-modern.csd: A Gesture in Three Parts
// Russell Pinkston. From The Csound Book, chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 8192, 10, 1)  // sine, for part 1
Bright@global:i    = ftgen(2, 0, 8192, 10, 1, 0, .25, 0, .125)  // odd harmonics, for part 3
Hamming@global:i   = ftgen(3, 0, 8192, 20, 1)  // window for the LFO
PanCenter@global:i = ftgen(4, 0, 3, -7, .5, 3, .5)  // stay in the center
PanLR@global:i     = ftgen(5, 0, 129, 7, 1, 129, 0)  // from left to right
PanRL@global:i     = ftgen(6, 0, 129, 7, 0, 129, 1)  // from right to left
PanAround@global:i = ftgen(7, 0, 129, 7, .5, 32, 1, 64, 0, 33, .5)  // center, left, right, center

instr 1705                                   // a gesture in three parts
  length1:i = p3 * p9
  length2:i = p3 * p10
  length3:i = p3 - length2 - length1
  low:i = cpspch(p5)
  final:i = cpspch(p6)
  grid:i = p11                                 // the shortest note of part 2
  most:i = p12                                 // the longest one is about this many times longer
  range:i = p13                                // in octaves
  time:i = 0                                   // time counter for part 2
  last:i = 0                                   // 1 when the last pop has started

  pan:k = oscil1i(0, 1, p3, p14)
  left:k = sqrt(pan)
  right:k = sqrt(1 - pan)

part1:                                       // crescendo to part 2
  timout length1, p3, part2
  swell:k = expseg(0.00003, length1, p4, 1, p4)
  gate:k = 0.5 + randi:k(0.5, 5)
  octave:a = oscili(gate, low, Sine) + oscili(1 - gate, low * 2, Sine)
  octave = octave * swell * oscil:k(1, 7, Hamming)
  outch(1, octave * left, 2, octave * right)
  kgoto done

part2:                                       // a random series of pops
  timout length2, p3, part3
  random1:k = rand(0.5, p7)
  random2:k = rand(0.5, p8)
reset:
  dur:i = grid + grid * int((0.5 + i(random1)) * most + 0.5)
  if time + dur < length2 then
    oct:i = octpch(p5) + i(random2) * range  // a random pitch near part 1
  else
    last = 1                                 // the last pop takes the pitch of part 3
    dur = length2 - time
    oct = octpch(p6)
  endif
  time = time + dur
  center:i = cpsoct(oct) / 2
  env:k = expseg(0.01, 0.005, 1, dur - 0.005, 0.001)
  timout 0, dur, pop
  reinit reset
pop:
  width:k = center / 20 + env * center * 4
  source:a = rand:a(p4 * 1.5) + oscili:a(p4 * 0.75, cpsoct(oct + env * 0.25), Sine)
  drum:a = butterbp(butterbp(source, center, width), center, width)
  rireturn
  drum = drum * env
  outch(1, drum * left, 2, drum * right)
  if last != 1 kgoto done

part3:                                       // diminuendo and ritard
  fade:k = line(1, length3, 0)
  swing:k = oscil(1, expon:k(20, length3, 1), Hamming)
  tone:a = oscili(fade * p4 * 0.5, final, Bright)
  outch(1, tone * left * swing, 2, tone * right * (1 - swing))
done:
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   pch1  pch3  seed1  seed2  part1  part2  min  max  oct  pan
i 1705  0     10   0.96  9.00  8.11  .4     .3     .4     .035   .04  4    1    4
i 1705  4     10   0.9   9.08  7.09  .2     .1     .4     .05    .05  5    2    7
i 1705  8     10   0.78  7.06  9.01  .8     .7     .4     .1     .06  7    3    6
i 1705  9     9    .     8.09  8.03  .6     .51    .3     .2     .06  4    3    5
</CsScore>
</CsoundSynthesizer>
