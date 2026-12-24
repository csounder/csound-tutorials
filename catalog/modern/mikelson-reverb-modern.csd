<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-reverb-modern.csd: Gardner's Rooms
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// csound system for implementing reverbs based on nested all-pass filters
// similar to those used by william gardner (mit)
// coded by hans mikelson 12/2/97
// 1. noise click
// 2. disk input
// 8. simple sum
// 9. feedback filter
// 10. delay
// 11. simple all-pass filter
// 12. nested all-pass filter
// 13. double nested all-pass filter
// 15. output

zakinit 30, 30

// noise click for testing the decay curve of the reverb.
instr 1

  dur:i = p3
  iamp:i = p4
  ioutch:i = p5
  fco:i = p6

  kamp:k = linseg:k(0, 0.002, iamp, 0.002, 0, dur - 0.004, 0)
  aout:a = rand:a(kamp)

  filt:a = butterlp(aout, fco)
  zaw filt, ioutch
  // outs      aout, aout

endin

// disk input
instr 2

  amp:i = p4
  rate:i = p5
  sndin:i = p6
  ioutch:i = p7
  fco:i = p8

  ain:a = diskin:a("guitar.aif", rate)
  // afilt   butterlp  ain, ifco
  // zaw       afilt*iamp, ioutch
  zaw ain * amp, ioutch
  outs ain * amp, ain * amp

endin

// band-limited impulse
instr 3

  amp:i = p4
  fqc:i = cpspch(p5)
  ioutch:i = p6

  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1)  // avoid aliasing

  zaw pulse * amp, ioutch
  outs pulse * amp, pulse * amp

endin

// simple sum--add 2 channels together and output to a third channel.
instr 8

  dur:i = p3
  inch1:i = p4
  inch2:i = p5
  ioutch:i = p6

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  zaw in1 + in2, ioutch

endin

// feedback filter
instr 9

  dur:i = p3
  fco:i = p4
  igain:i = p5
  inch1:i = p6
  inch2:i = p7
  ioutch:i = p8

  in1:a = zar(inch1)
  in2:a = zar(inch2)                       // read in two channels

  filt:a = butterbp(in2, fco, fco / 2)     // bandpass filter one channel
  zaw in1 + igain * filt, ioutch           // adjust filter level add & output

endin

// delay  -- simple delay
instr 10

  dur:i = p3
  dtime:i = p4 / 1000
  igain:i = p5
  iinch:i = p6
  ioutch:i = p7

  ain:a = zar(iinch)                       // read the channel
  aout:a = delay(ain, dtime)               // delay for time
  zaw aout, ioutch                         // output the channel

endin

// simple all-pass filter
instr 11

  dur:i = p3
  time:i = p4 / 1000
  igain:i = p5
  iinch:i = p6
  ioutch:i = p7
  del1:a init 0

  ain:a = zar(iinch)

  aout:a = del1 - igain * ain              // feed forward
  del1 = delay(ain + igain * aout, time)   // delay and feedback

  zaw aout, ioutch

endin

// single nested all-pass filter
instr 12

  dur:i = p3
  time1:i = p4 / 1000 - p6 / 1000
  gain1:i = p5
  time2:i = p6 / 1000
  gain2:i = p7
  iinch:i = p8
  ioutch:i = p9
  del1:a init 0
  del2:a init 0

  ain:a = zar(iinch)

  asum:a = del2 - gain2 * del1             // feed forward (inner all-pass)
  aout:a = asum - gain1 * ain              // feed forward (outer all-pass)

  del1 = delay(ain + gain1 * aout, time1)  // feedback (outer all-pass)
  del2 = delay(del1 + gain2 * asum, time2) // feedback (inner all-pass)

  zaw aout, ioutch

endin

// double nested all-pass filter (1 outer with 2 inner in series)
instr 13

  dur:i = p3
  time1:i = p4 / 1000 - p6 / 1000 - p8 / 1000
  gain1:i = p5
  time2:i = p6 / 1000
  gain2:i = p7
  time3:i = p8 / 1000
  gain3:i = p9
  iinch:i = p10
  ioutch:i = p11
  del1:a init 0
  del2:a init 0
  del3:a init 0

  ain:a = zar(iinch)

  sum1:a = del2 - gain2 * del1             // first inner feed forward
  sum2:a = del3 - gain3 * sum1             // second inner feed forward
  aout:a = sum2 - gain1 * ain              // outer feed forward

  del1 = delay(ain + gain1 * aout, time1)  // outer feedback
  del2 = delay(del1 + gain2 * sum1, time2) // first inner feedback
  del3 = delay(sum1 + gain3 * sum2, time3) // second inner feedback

  zaw aout, ioutch

endin

// output for reverb
instr 15

  dur:i = p3
  igain:i = p4
  iinch:i = p5

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  ain:a = zar(iinch)
  outs ain * dclik, -ain * dclik           // inverting one side makes the sound
endin                                      // seem to come from all around you.

// this may cause some problems with certain
// surround sound systems.
</CsInstruments>
<CsScore>
// 1. NOISE CLICK
// 2. DISK INPUT
// 8. SIMPLE SUM
// 9. FEEDBACK FILTER
// 10. DELAY
// 11. SIMPLE ALL-PASS FILTER
// 12. NESTED ALL-PASS FILTER
// 13. DOUBLE NESTED ALL-PASS FILTER
// 15. OUTPUT

// NO REVERB
//  Sta Dur Amp Pitch SoundIn OutCh
i 2 0.0 4.0 0.8 1     11      1

// SMALL ROOM
//  Sta Dur Amp Pitch SoundIn OutCh
i 2 4.5 4.0 0.8 1     11      1

//  Sta Dur Fco  Gain InCh1 InCh2 OutCh
i 9 4.5 4.5 4200 .3   1     5     2

//   Sta Dur Time Gain InCh OutCh
i 10 4.5 4.5 24   1.0  2    3

//   Sta Dur Time1 Gain1 Time2 Gain2 Time3 Gain3 InCh OutCh
i 13 4.5 4.5 35    .15   22    .25   8.3   .30   3    4

//   Sta Dur Gain InCh
i 15 4.5 4.5 .5   4

//   Sta Dur Time1 Gain1 Time2 Gain2 InCh OutCh
i 12 4.5 4.5 66    .08   30    .3    4    5

//   Sta Dur Gain InCh
i 15 4.5 4.5 .5   5

// MEDIUM ROOM
//  Sta Dur Amp Pitch SoundIn OutCh
i 2 9.0 4.0 0.7 1     11      1

//  Sta Dur Fco  Gain InCh1 InCh2 OutCh
i 9 9.0 4.5 2500 .4   1     10    2

//   Sta Dur Time1 Gain1 Time2 Gain2 Time3 Gain3 InCh OutCh
i 13 9.0 4.5 35    .25   8.3   .35   22    .45   2    3

//   Sta Dur Gain InCh
i 15 9.0 4.5 .4   3

//   Sta Dur Time Gain InCh OutCh
i 10 9.0 4.5 5    1.0  3    4

//   Sta Dur Time1 Gain1 InCh OutCh
i 11 9.0 4.5 30    .45   4    5

//   Sta Dur Time Gain InCh OutCh
i 10 9.0 4.5 67   1.0  5    6

//   Sta Dur Gain InCh
i 15 9.0 4.5 .4   6

//   Sta Dur Time Gain InCh OutCh
i 10 9.0 4.5 15   .4   6    7

//  Sta Dur InCh1 InCh2 OutCh
i 8 9.0 4.5 1     7     8

//   Sta Dur Time1 Gain1 Time2 Gain2 InCh OutCh
i 12 9.0 4.5 39    .25   9.8   .35   8    9

//   Sta Dur Gain InCh
i 15 9.0 4.5 .4   9

//   Sta Dur Time Gain InCh OutCh
i 10 9.0 4.5 108  1.0  9    10

// LARGE ROOM
//  Sta Dur Amp Pitch SoundIn OutCh
i 2 14  4.0 0.5 1     11      1

//  Sta Dur Fco  Gain InCh1 InCh2 OutCh
i 9 14  4.5 2600 .4   1     10    2

//   Sta Dur Time1 Gain1 InCh OutCh
i 11 14  4.5 8     .3    2    3

//   Sta Dur Time1 Gain1 InCh OutCh
i 11 14  4.5 12    .3    3    4

//   Sta Dur Time Gain InCh OutCh
i 10 14  4.5 4    1.0  4    5

//   Sta Dur Gain InCh
i 15 14  4.5 1.36 5

//   Sta Dur Time Gain InCh OutCh
i 10 14  4.5 17   1.0  5    6

//   Sta Dur Time1 Gain1 Time2 Gain2 InCh OutCh
i 12 14  4.5 87    .5    62    .25   6    7

//   Sta Dur Time Gain InCh OutCh
i 10 14  4.5 31   1.0  7    8

//   Sta Dur Gain InCh
i 15 14  4.5 .56  8

//   Sta Dur Time Gain InCh OutCh
i 10 14  4.5 3    1.0  8    9

//   Sta Dur Time1 Gain1 Time2 Gain2 Time3 Gain3 InCh OutCh
i 13 14  4.5 120   .5    76    .25   30    .25   9    10

//   Sta Dur Gain InCh
i 15 14  4.5 .56  10
</CsScore>
</CsoundSynthesizer>
