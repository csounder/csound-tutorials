<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bgsu-signals-modern.csd: Signals
// Adam Zygmunt. From The Csound Catalog: Bowling Green State University, students of Burton Beerman. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 5, 10, 15, 3, 2)
Tab3@global:i = ftgen(3, 0, 4096, 10, 10, 8, 6, 4, 2)
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 3, 4, 6, 8, 4, 2)
Tab5@global:i = ftgen(5, 0, 4096, 10, 2, 0, 1, .2, .5)
Tab6@global:i = ftgen(6, 0, 32, -2, 270, 2290, 3010, 390, 1990, 2550, 530, 1840, 2480, 660, 1720, 2410, 730, 1090, 2440, 570, 840, 2410, 440, 1020, 2240, 300, 870, 2240, 640, 1190, 2390, 490, 1350, 1690)  // VOWEL FORMANTS

// signals
// copyright 1997 by adam zygmunt
// orchestra file
// to compile, make sure your csound executable is in your path, then use the command
// csound -wgo signals.wav signals.orc signals.sco
// then load signals.wav into your .wav player and enjoy!

instr 1
  // chorused instrument
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5)
  att:i = p6    // % of dur
  dec:i = p7    // % of dur
  vib:i = p8    // cps
  ipan:i = p9   // 0<ipan<1, amount of vib. panning
  ifn:i = p10

  env:k = linen:k(amp / 3, att * dur, dur, dec * dur)
  a1:a = oscili:a(env, ipitch - vib, ifn)
  a2:a = oscili:a(env, ipitch, ifn)
  a3:a = oscili:a(env, ipitch + vib, ifn)
  kpan:k = oscili:k(0.5 * ipan, vib, 1)
  asum:a = a1 + a2 + a3

  outs asum * (kpan + 0.5), asum * (0.5 - kpan)
endin

instr 2
  // FM instrument
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5)
  car:i = p6
  mod:i = p7
  vibd:i = p8   // mod. pitch vibrato (added to mod. multiplier)
  vibs:i = p9   // vib. speed in cps
  att:i = p10   // total amp. env., % of dur
  dec:i = p11   // % of dur
  ifn:i = p12

  ndx:k = line:k(4, dur, 1)
  env:k = linen:k(amp, att * dur, dur, dec * dur)
  kv:k = oscili:k(vibd, vibs, 1)

  a1:a = foscili(env, ipitch, car, mod + kv, ndx, ifn)
  a2:a = foscili(env, ipitch, car, mod - kv, ndx, ifn)
  outs a1, a2
endin

instr 3
  // crossfade instrument
  dur:i = p3
  amp:i = p4
  pitch1:i = cpspch(p5)
  pitch2:i = cpspch(p6)
  att:i = p7    // % of dur
  dec:i = p8    // % of dur
  vib:i = p9    // cps
  ipan:i = p10  // 0<pan<1
  fn1:i = p11
  fn2:i = p12

  env:k = linen:k(amp, att * dur, dur, dec * dur)
  fade:k = expon:k(1, dur, 0.01)

  a1:a = oscili:a(env * fade, pitch1, fn1)
  a2:a = oscili:a(env * (1 - fade), pitch2, fn2)

  kpan:k = oscili:k(0.5 * ipan, vib, 1)
  asum:a = a1 + a2
  outs asum * (kpan + 0.5), asum * (0.5 - kpan)
endin

instr 4
  // beep
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5)
  att:i = p6    // % of dur
  dec:i = p7    // % of dur
  loc:i = p8    // -1<iloc<1, -1=channel 1, 1=channel 2
  ifn:i = p9

  env:k = linen:k(amp, att * dur, dur, dec)
  klfo:k = oscili:k(5, 2, 1)

  a1:a = oscili:a(env * 0.3, ipitch, ifn)
  a2:a = oscili:a(env * 0.3, ipitch * 1.002, ifn)
  a3:a = oscili:a(env * 0.2, ipitch * 2 + klfo, ifn)
  a4:a = oscili:a(env * 0.2, ipitch * 3 - klfo, ifn)

  asum:a = a1 + a2 + a3 + a4
  loc = (loc + 1) / 2
  outs loc * asum, (1 - loc) * asum
endin

instr 5
  // jitter
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5)
  pitchr:i = cpspch(p5 + p6) - cpspch(p5 - 1 + 0.12 - p6) // spread of frequencies for randh in semitones
  rate:i = p7   // rate of random pitch change (cps)
  att:i = p8    // % of dur
  dec:i = p9    // % of dur
  ipan:i = p10  // amount of random panning (0 to 1)
  ifn:i = p11

  env:k = linen:k(amp, att * dur, dur, dec * dur)
  kp:k = randh:k(pitchr, rate, p2 / 500)
  k1:k = line:k(0, dur, ipan)

  a1:a = oscili:a(env * 0.3, ipitch + kp, ifn)
  a2:a = oscili:a(env * 0.2, (ipitch + kp) + (ipan - k1) * 6, ifn)
  a3:a = oscili:a(env * 0.2, (ipitch + kp) - (ipan - k1) * 6, ifn)

  asum:a = a1 + a2 + a3
  kpan:k = randi:k(k1, rate)
  kpan = (kpan + 1) / 2
  outs kpan * asum, (1 - kpan) * asum
endin

instr 6
  // fall
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5)
  att:i = p6
  ifn:i = p7

  env:k = expseg:k(1, dur * 0.2, 0.4, dur * 0.3, 0.5, dur * 0.5, 0.001)
  env2:k = linen:k(amp, att * dur, dur, 0)
  kp:k = expseg:k(1, dur * 0.3, 1, dur * 0.7, 0.9)

  a1:a = oscili:a(env * env2 * 0.4, ipitch * kp, ifn)
  a2:a = oscili:a(env * env2 * 0.2, ipitch * 2 * kp, ifn)
  a3:a = oscili:a(env * env2 * 0.4, ipitch * kp + env * 4, ifn)

  asum:a = a1 + a2 + a3
  outs asum, asum * 0.2
endin

instr 7
  // vox
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5)
  att:i = p6    // % of dur
  dec:i = p7    // % of dur
  ivib:i = p8   // cps
  ipan:i = p9   // 0<ipan<1, amount of vib. panning
  if1:i = table:i(p10 * 3, 6)
  if2:i = table:i(p10 * 3 + 1, 6)
  if3:i = table:i(p10 * 3 + 2, 6) // look up vowel formants in table

  env:k = linen:k(amp, att * dur, dur, dec * dur)
  kvib:k = oscili:k(ivib, ivib, 1)

  src:a = buzz(env, ipitch + kvib, 7, 1)
  a1:a = butterbp(src, if1, 40)
  a2:a = butterbp(src, if2, 40)
  a3:a = butterbp(src, if3, 40)

  kpan:k = oscili:k(0.5 * ipan, ivib, 1)
  asum:a = a1 + a2 + a3
  asum = balance(asum, src)
  outs asum * (kpan + 0.5), asum * (0.5 - kpan)
endin

instr 8
  // squirm
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5)
  pitchr:i = cpspch(p5 + p6) - cpspch(p5 - 1 + 0.12 - p6) // spread of frequencies for randh in semitones
  rate:i = p7   // rate of random pitch change (cps)
  att:i = p8    // % of dur
  dec:i = p9    // % of dur
  ipan:i = p10  // amount of random panning (0 to 1)
  ifn:i = p11

  env:k = linen:k(amp, att * dur, dur, dec * dur)
  kp:k = randi:k(pitchr, rate, p2 / 500)
  k1:k = line:k(0, dur, ipan)

  a1:a = oscili:a(env * 0.3, ipitch + kp, ifn)
  a2:a = oscili:a(env * 0.2, (ipitch + kp) + (ipan - k1) * 6, ifn)
  a3:a = oscili:a(env * 0.2, (ipitch + kp) - (ipan - k1) * 6, ifn)

  asum:a = a1 + a2 + a3
  kpan:k = randi:k(k1, rate)
  kpan = (kpan + 1) / 2
  outs kpan * asum, (1 - kpan) * asum
endin

instr 9
  // FM bend instrument
  dur:i = p3
  amp:i = p4
  ipitch:i = cpspch(p5) // starting pitch
  pitch2:i = cpspch(p6) // ending pitch
  car:i = p7
  mod:i = p8
  vibd:i = p9   // mod. pitch vibrato (added to mod. multiplier)
  vibs:i = p10  // vib. speed in cps
  att:i = p11   // total amp. env., % of dur
  dec:i = p12   // % of dur
  ifn:i = p13

  ndx:k = line:k(4, dur, 1)
  env:k = linen:k(amp, att * dur, dur, dec * dur)
  kp:k = expseg:k(1, dur * 0.3, 1, dur * 0.7, pitch2 / ipitch)
  kv:k = oscili:k(vibd, vibs, 1)

  a1:a = foscili(env, ipitch * kp, car, mod + kv, ndx, ifn)
  a2:a = foscili(env, ipitch * kp, car, mod - kv, ndx, ifn)
  outs a1, a2
endin
</CsInstruments>
<CsScore>
// SIGNALS
// COPYRIGHT 1997 BY ADAM ZYGMUNT
// SCORE FILE

i 3 0     35 .0305 10     11.07  .3  .6  .4  .5  3   2
i 2 4     8  .061  5.03   1      3.4 .02 1   .98 .02 1
i 1 8.5   5  .305  7.063  0      .8  .8  .6  2
i 2 8.5   9  .244  6.056  1      2.1 .01 .6  0   .8  1
i 1 17    6  .305  9.007  .5     .3  1.5 1   3
i 3 20    .6 .153  9.11   8.11   0   1   7   .6  4   1
i 3 20.25 .  .     9.106  .      .   .   .   .   .   .
i 3 20.5  .  .244  10.017 .      .   .   .   .   .   .
i 3 20.9  3  .122  9.104  10.094 .   .   .9  .8  2   4
i 2 23    8  .0305 4.10   1      6.3 .03 2   .5  .5  1
i 2 25    9  .0916 3.01   1      3.1 .01 4   .6  .4  1
i 1 33    4  .0305 6.04   .05    .7  .8  .9  3
i 1 34.5  4  .0458 6.044  .01    .   .   .   .
i 1 37.5  4  .0214 6.013  .05    .   .   .   .
i 3 40    9  .0244 6.046  7.056  .05 .7  1.5 1   2   1
s

i 4 0    .3   .305    10.086 .05   .05 -1 5
i 4 1.5  .    >       .      .     .   >  .
i 4 3    .    >       .      .     .   >  .
i 4 4.5  .    >       .      .     .   >  .
i 4 6    .    >       .      .     .   >  .
i 4 7.5  .    >       .      .     .   >  .
i 4 9    .    >       .      .     .   >  .
i 4 10.5 .    .000305 .      .     .   1  .
i 5 3    7    .336    8      .02   9   .7 .2 .8 3
i 5 0    15   .275    4.03   .005  7   .1 .2 .3 5
i 6 7    9    .153    6.06   0     3
i 6 11   5    .183    6.085  0     3
i 6 12.7 4    .122    6.057  0     3
i 3 12   5    .0916   8.11   9.015 .3  .6 1  .6 2 1
i 6 13   9    .0916   10.093 .4    5
i 5 15   14   .244    6.08   .009  5   .2 .4 .5 2
i 5 22   6    .366    9      .03   12  0  .6 .9 4
i 1 26   8    .244    9.067  .3    .6  3  .8 3
i 1 26.5 11   .0916   4.06   .     .   0  .  .
i 1 28   6    .244    9.10   .     .   5  .  .
i 1 30   14   .244    9.116  .     .   2  .  .
i 1 32.5 11.5 .244    10.01  .     .   6  .  .
i 5 31   3    .458    9.06   .04   14  0  .8 .9 4
i 5 38   1    .61     8.06   .08   15  0  .1 .9 5
i 5 41   1    .793    8.06   .06   15  0  .1 .9 5
s

i 9 0    9   .427  9.105  9.09  1   4.2  0   6   .01 .9 1
i 9 0    8   .0916 7.106  7.091 1   4.2  0   6   .01 .9 1
i 9 2    5   .214  9.107  9.09  1   4.2  .01 .   .   .  .
i 9 3.5  5   .214  9.102  9.09  1   4.2  .01 .   .   .  .
i 9 6    3   .153  9.10   9.085 1   4.2  .01 .   .   .  .
i 2 1    20  .0916 4.10   1     3.1 .01  1   .6  .4  1
i 2 9.8  1   .214  9.102  1     4.1 .04  5   .01 .01 1
i 2 11.5 .2  .     .      .     .   .01  .   .   .   .
i 2 11.9 .3  .     .      .     .   .    .   .   .   .
i 2 12.3 .15 .     .      .     .   .    .   .   .   .
i 2 12.9 .25 .     .      .     .   .    .   .   .   .
i 2 13.2 .2  .     .      .     .   .    .   .   .   .
i 6 12.9 7   .0305 6.098  .05   2
i 9 14   9   .305  9.11   9.118 1   2.06 .02 1   .01 .8 1
i 2 16   .2  .153  9.104  1     4.1 .04  5   .01 .01 1
i 2 16.7 .2  .061  9.105  .     .   .    .   .   .   .
i 5 17   8   .061  7.05   .007  3.8 .02  .4  .4  5
i 8 23   12  .061  7.05   .007  4.5 .3   .4  .9  5
i 8 32   10  .061  9.056  .002  2.4 .3   .4  .9  2
i 8 33   10  .061  9.059  .     .   .    .   .   .
i 8 34   10  .061  9.065  .     .   .    .   .   .
i 8 38   10  .0916 9.080  .     1.6 .    .   .   .
i 1 46.5 15  .061  9.00   .4    .5  3    1   2
i 1 48   11  .0916 9.001  .2    .6  .7   1   2
i 1 50   11  .122  9.005  .2    .6  .4   1   5
i 1 51.5 11  .183  9.009  .     .   2    1   3
i 1 62   10  .122  9.045  .3    .7  3    1   3
i 1 63   14  .061  9.043  .2    .7  .7   1   2
i 1 65   11  .0305 9.039  .2    .7  .4   1   5
i 1 66.5 11  .061  9.035  .     .   2    1   2
i 6 66.5 12  .061  9.032  .2    3
i 3 57   .7  .061  9.115  7.115 .1  .8   6   0   3   1
i 3 58   1.2 .0458 9.102  6.102 .   .    .   .5  .   .
i 3 60   10  .061  10.009 6.009 .   .    .   1   .   .
i 1 78.5 1.5 0     9      0     0   0    0   1
s

i 2 0     10   .244   4.095  1     3   .05 .5 0   .6 1
i 2 6     10   .122   4.07   1     .   .   .  .   .  .
i 2 14    14   .0916  4.047  1     .   .   .  .   .  .
i 2 28    30   .0305  4.08   1     .   .   .  .   .  .
i 2 62    8    .0305  5.01   1     .   .   .  .   .  .
i 2 67    17   .061   4.03   1     .   .   .  .1  .  .
i 1 72    34   .244   5.022  .01   .6  .3  .5 5
i 2 3     4    .244   8.00   1     2.4 .6  50 .01 .5 1
i 2 4     .    .122   8.026  .     .   .   .  .   .  .
i 2 5.5   .    .061   7.112  .     .   .   .  .   .  .
i 3 6.5   10   .122   9.002  10.07 .3  .6  .4 .5  3  2
i 2 10    4    .061   7.088  1     2.4 .2  50 .1  .5 1
i 2 11.5  .    .0458  7.072  .     .   .   >  .   .  .
i 2 14    .    .0305  7      .     .   .   10 .3  .  .
i 8 17    12   .183   6      .005  7   .3  .3 .9  4
i 3 27    16   .0305  10.098 8.097 .3  .6  .4 .5  3  2
i 6 35    12   .0305  8.096  .3    5
i 7 46    3    .0916  7.067  .1    .7  3   .1 3  // a
i 7 48    2    .061   7.10   .     .   5   .  5  // aw
i 7 50    14   .061   7.116  .     .9  5   .  1  // ih
i 7 52.5  11.5 .0916  8.01   .     .9  5.3 .  1
i 4 91    .3   .488   10.086 .05   .05 -1  4
i 4 92.5  .    >      >      .     .   >   .
i 4 94.3  .    >      >      .     .   >   .
i 4 96.4  .    >      >      .     .   >   .
i 4 98.8  .    >      >      .     .   >   .
i 4 101.5 .    >      >      .     .   >   .
i 4 104.5 .    >      >      .     .   >   .
i 4 107.8 .    .00305 10.07  .     .   1   .
i 5 101   18   .0153  12     .02   9   .5  .3 .2  3
i 3 103   23   .00916 10     11.07 .3  .4  .4 .5  3  2
e
</CsScore>
</CsoundSynthesizer>
