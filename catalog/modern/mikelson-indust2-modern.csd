<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-indust2-modern.csd: Industrial Loops, Second Version
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab10@global:i = ftgen(10, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab11@global:i = ftgen(11, 0, 1024, 7, 0, 256, 0, 256, 1, 256, 0, 256, 0)
Tab12@global:i = ftgen(12, 0, 1024, 7, 0, 256, 0, 128, 0, 128, 1, 128, 0, 128, 0, 256, 0)
Tab20@global:i = ftgen(20, 0, 1024, -5, 100, 512, 1000, 512, 100)
Tab21@global:i = ftgen(21, 0, 1024, -5, 10, 1024, 1000)
Tab22@global:i = ftgen(22, 0, 1024, -5, 100, 512, 10000, 512, 30)
Tab23@global:i = ftgen(23, 0, 1024, -5, 25, 1024, 62)
Tab24@global:i = ftgen(24, 0, 1024, -7, 500, 1024, 62)
Tab25@global:i = ftgen(25, 0, 1024, -5, 5000, 1024, 1000)
Tab26@global:i = ftgen(26, 0, 1024, -7, 50, 512, 500, 512, 50)
Tab27@global:i = ftgen(27, 0, 1024, -5, .5, 512, 2, 512, .5)
Tab28@global:i = ftgen(28, 0, 1024, -5, .5, 1024, 4)
Tab29@global:i = ftgen(29, 0, 1024, -7, .5, 250, .5, 6, 2, 250, 2, 6, 1, 250, 1, 6, 4, 256, .5)
Tab30@global:i = ftgen(30, 0, 1024, 7, 0, 1024, 1)
Tab31@global:i = ftgen(31, 0, 1024, 7, 1, 1024, 0)
Tab32@global:i = ftgen(32, 0, 1024, 7, 1, 512, 0, 512, 1)
Tab33@global:i = ftgen(33, 0, 1024, -7, .5, 1024, .5)
Tab40@global:i = ftgen(40, 0, 1024, 5, .01, 256, 1, 512, 1, 256, .01)
Tab41@global:i = ftgen(41, 0, 1024, 5, .01, 128, 1, 768, 1, 128, .01)
Tab42@global:i = ftgen(42, 0, 1024, 5, 1, 1024, 1)
Tab51@global:i = ftgen(51, 0, 1024, -7, .4, 1024, .4)
Tab60@global:i = ftgen(60, 0, 1024, -7, .01, 512, 4, 512, .01)
Tab61@global:i = ftgen(61, 0, 1024, -5, .1, 512, 2, 512, 10)
Tab62@global:i = ftgen(62, 0, 1024, -5, .1, 256, 2, 256, .5, 256, 10, 256, .1)
Tab63@global:i = ftgen(63, 0, 1024, -5, .2, 128, 2, 128, .2, 128, 3, 128, .2, 128, 4, 128, .2, 128, 5, 128, .2)

// industry
// by hans mikelson april 1998
// orchestra

// industrial loops
instr 2

  dur:i = p3
  iamp:i = p4 * 2
  fqc:i = cpspch(p5)
  plstab:i = p6
  rattab:i = p7
  ratrat:i = p8
  pantab:i = p9
  mixtab:i = p10
  iloop:i = p11
  del:a init 0

  prate:k = oscil:k(1, ratrat, rattab)                    // pulse rate
  kamp:k = oscil:k(iamp, prate, plstab)                   // amplitude pulse
  kloop:k = linseg:k(0, 0.005, 1, iloop - 0.01, 1, 0.005, 0, p3 - iloop - 0.01, 0) // gate in delay loop
  kpan:k = oscil:k(1, 1 / dur, pantab)                    // panning
  mix:k = oscil:k(1, 1 / dur, mixtab)                     // fading

  sig:a = rand:a(kamp)                                    // noise source
  flt:a = butterbp(sig, fqc, fqc / 4)                     // band filter
  bal:a = balance(flt, sig)                               // bring level back up

  aout:a = bal * kloop + del                              // gate in with feedback
  del = delay(aout, iloop)                                // delay

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // Output pan & fade

endin

// scifi loops
instr 3

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rattab:i = p6
  ratrat:i = p7
  pantab:i = p8
  mixtab:i = p9
  iloop:i = p10
  modf:i = p11
  imodl:i = p12
  del:a init 0

  rate:k = oscil:k(1, ratrat, rattab)                     // pulse rate
  kloop:k = linseg:k(0, 0.005, 1, iloop - 0.01, 1, 0.005, 0, p3 - iloop - 0.01, 0) // gate in delay loop
  kpan:k = oscil:k(1, 1 / dur, pantab)                    // panning
  mix:k = oscil:k(1, 1 / dur, mixtab)                     // fading
  kmodl:k = linseg:k(0, iloop / 2, imodl, iloop / 2, imodl / 2, 0.01, 0, 0.01, 0)

  // Amp   Fqc      Car   Mod    MAmp    Wave
  bal:a = foscil(amp, fqc * rate, 1, modf, imodl, 1)      // FM source

  aout:a = bal * kloop + del                              // gate in with feedback
  del = delay(aout, iloop)                                // delay

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade

endin
</CsInstruments>
<CsScore>
// SCORE

// PULSE TABLES
// RATE TABLES
// PAN TABLES
// MIX TABLES
// LOOP TABLE
f 50 0 1024 -7 .1 1024 .1

// FILTER FCO TABLE

// GENERATE INDUSTRIAL LOOPS
//  Sta Dur Amp  Pitch PulsTab RtTab RtRt PanTab MixTab Loop
i 2 0   0.8 .305 9.00  12      21    2    32     42     50

// GENERATE SCI-FI SOUNDS
//  Sta Dur Amp  Pitch RtTab RtRt PanTab MixTab Loop FMFqc FMAmp
i 3 10  4   .244 8.00  27    1    31     41     .1   2     6
i 3 15  8   .214 7.00  28    4    33     41     .2   2     3
i 3 18  5   .153 8.00  29    3    30     41     .45  .5    4
i 3 24  6   .244 8.05  27    1    31     40     .05  2.53  4
i 3 28  4   .122 9.00  29    2    32     41     .3   1.21  7

// LOOP TABLES
f 50 30 1024 -5 .41 50 .021 206 .45 56 .012 200 .58 56 .43 200 .025 56 .11 200 .32
// GENERATE INDUSTRIAL LOOPS
//    Sta  Dur  Amp   Pitch  PulsTab  RtTab  RtRt  PanTab  MixTab  Loop
// I4  30   32   6000  8.00   12       25     1     31      41      50

// LOOP TABLES
// F51 36 1024 -5 .11 50 .11 206 .15 56 .12 200 .18 56 .13 200 .15 56 .13 200 .12
// GENERATE INDUSTRIAL LOOPS
//    Sta  Dur  Amp   Pitch  PulsTab  RtTab  RtRt  PanTab  MixTab  Loop
// I4  36   12   6000  9.00   12       25     2     31      41      51

// F52 42 1024 -7 .21 50 .21 206 .15 56 .12 200 .028 56 .023 200 .015 56 .0041 200 .052
//    Sta  Dur  Amp   Pitch  PulsTab  RtTab  RtRt  PanTab  MixTab  Loop
// I4  42   32   4000  7.00   10       20     1     31      41      52

// f53 60 1024 -7 .12 512 .15 512 .24
//    Sta  Dur  Amp   Pitch  RtTab  RtRt  PanTab  MixTab  Loop  SoundIn
// I7  60   8    1     1      29     1     31      41      53    13

// GENERATE SCI-FI SOUNDS
//    Sta  Dur  Amp   Pitch  RtTab  RtRt  PanTab  MixTab  Loop  FMFqc FMAmp
// I6  68   4   8000   6.07   50     2     30      41      42    2     6
// I6  70   4   8000   8.00   29     2     31      41      42    2     6
</CsScore>
</CsoundSynthesizer>
