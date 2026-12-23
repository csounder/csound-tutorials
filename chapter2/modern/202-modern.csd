<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 202-modern.csd: A Table-Lookup Oscillator: phasor and tablei
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i         = ftgen(2, 0, 8192, 10, 1)  // sine
Saw@global:i          = ftgen(3, 0, 513, 10, 1, .5, .333, .25, .2, .166, .143, .125, .111, .1, .0909, .0833, .077)  // sawtooth, 13 harmonics at 1/harmonic number
Square@global:i       = ftgen(4, 0, 513, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .0909, 0, .077, 0, .0666, 0, .0588)  // square, odd harmonics to the 17th
Pulse@global:i        = ftgen(5, 0, 513, 10, .8, .9, .95, .96, 1, .91, .8, .75, .6, .42, .5, .4, .33, .28, .2, .15)  // pulse (trumpet?)
Cosine@global:i       = ftgen(6, 0, 8192, 9, 1, 1, 90)  // cosine: a sine that starts at 90 degrees
Triangle@global:i     = ftgen(7, 0, 513, 9, 1, 1, 0, 3, .333, 180, 5, .2, 0, 7, .143, 180, 9, .111, 0)  // triangle
HalfSine@global:i     = ftgen(8, 0, 513, 9, .5, 1, 0)  // half of a sine
Hump@global:i         = ftgen(9, 0, 1024, -19, 1, .5, 270, .5)  // quasi-Gaussian, 0 to 1
Offset1@global:i      = ftgen(10, 0, 8192, 9, .75, 1, 0, 2.25, 1, 0)  // inharmonic, cycle offset cancellation
Offset2@global:i      = ftgen(11, 0, 8192, 9, 1.66, 1, 0, 3.33, 1, 0)  // inharmonic, cycle offset cancellation
Inverse@global:i      = ftgen(12, 0, 8192, 9, 1.25, 1, 0, 4.25, 1, 180)  // inharmonic, inverse phase cancellation
HighPartials@global:i = ftgen(13, 0, 8192, 9, 21, 1, 0, 22, 1, 0, 25, 1, 0, 27, 1, 0, 31, 1, 0, 33, 1, 0, 34, 1, 0, 35, 1, 0)  // partials 21, 22, 25, 27, 31, 33, 34, 35
PulseTrain@global:i   = ftgen(14, 0, 4096, 11, 10, 1, .9)  // pulse train
SawLine@global:i      = ftgen(15, 0, 512, 7, 1, 512, -1)  // sawtooth, drawn
SquareLine@global:i   = ftgen(16, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // square, drawn

instr 202
  amp:i = p4
  freq:i = p5
  table:i = p6

  env:k = linseg(0, 0.05, amp, p3 - 0.1, amp * 0.8, 0.05, 0)
  phase:a = phasor(freq)                     // 0 to 1, freq times a second
  sig:a = tablei(phase * ftlen(table), table)
  outall(sig * env)
endin
</CsInstruments>
<CsScore>
// sine
//ins  strt  dur  amp  frq  fun
i 202  0     1    0.6  440  2

// sawtooth, 13 harmonics at 1/harmonic number
//ins  strt  dur  amp  frq  fun
i 202  2     .    .    .    3

// square, odd harmonics to the 17th
//ins  strt  dur  amp  frq  fun
i 202  4     .    .    .    4

// pulse (trumpet?)
//ins  strt  dur  amp  frq  fun
i 202  6     .    .    .    5

// cosine: a sine that starts at 90 degrees
//ins  strt  dur  amp  frq  fun
i 202  8     .    .    .    6

// triangle
//ins  strt  dur  amp  frq  fun
i 202  10    .    .    .    7

// half of a sine
//ins  strt  dur  amp  frq  fun
i 202  12    .    .    .    8

// quasi-Gaussian, 0 to 1
//ins  strt  dur  amp  frq  fun
i 202  14    .    .    .    9

// inharmonic, cycle offset cancellation
//ins  strt  dur  amp  frq  fun
i 202  16    .    .    .    10

// inharmonic, cycle offset cancellation
//ins  strt  dur  amp  frq  fun
i 202  18    .    .    .    11

// inharmonic, inverse phase cancellation
//ins  strt  dur  amp  frq  fun
i 202  20    .    .    .    12

// partials 21, 22, 25, 27, 31, 33, 34, 35
//ins  strt  dur  amp  frq  fun
i 202  22    .    .    .    13

// pulse train
//ins  strt  dur  amp  frq  fun
i 202  24    .    .    .    14

// sawtooth, drawn
//ins  strt  dur  amp  frq  fun
i 202  26    .    .    .    15

// square, drawn
//ins  strt  dur  amp  frq  fun
i 202  28    .    .    .    16
</CsScore>
</CsoundSynthesizer>
