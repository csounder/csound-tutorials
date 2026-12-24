<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-industry-modern.csd: Industry
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // Sine
Tab10@global:i = ftgen(10, 0, 1024, 7, 0, 256, 0, 256, 1, 256, 0, 256, 0)
Tab11@global:i = ftgen(11, 0, 1024, 7, 0, 256, 0, 128, 0, 128, 1, 128, 0, 128, 0, 256, 0)
Tab12@global:i = ftgen(12, 0, 1024, 7, 0, 512, 1, 512, 0)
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

// Industry
// by Hans Mikelson April 1998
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

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade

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
  modl:i = p12
  del:a init 0

  rate:k = oscil:k(1, ratrat, rattab)                     // pulse rate
  kloop:k = linseg:k(0, 0.005, 1, iloop - 0.01, 1, 0.005, 0, p3 - iloop - 0.01, 0) // gate in delay loop
  kpan:k = oscil:k(1, 1 / dur, pantab)                    // panning
  mix:k = oscil:k(1, 1 / dur, mixtab)                     // fading

  // amp   fqc      car   mod    mamp    wave
  bal:a = foscil(amp, fqc * rate, 1, modf, modl, 1)       // FM source

  aout:a = bal * kloop + del                              // gate in with feedback
  del = delay(aout, iloop)                                // delay

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade

endin
</CsInstruments>
<CsScore>
// SCORE

// Pulse Tables
// Rate Tables
// Pan Tables
// Mix Tables

// Generate Industrial Loops
//  Sta  Dur Amp  Pitch PulsTab RtTab RtRt PanTab MixTab Loop
i 2 0    8   .156 9.00  11      22    1    31     41     .2
i 2 3    10  .208 7.00  10      22    1    32     41     .3
i 2 7    12  .104 9.00  11      23    10   30     40     .2
i 2 9    12  .208 8.00  11      24    10   32     41     .05
i 2 11   10  .182 7.00  11      25    4    31     40     .5
i 2 12   19  .389 7.02  11      25    10   32     41     .2
i 2 17   2   .415 8.00  11      26    10   33     42     .01
i 2 19.5 2   .415 8.00  11      26    10   33     42     .01
i 2 17   10  .285 8.05  11      26    10   31     41     .08

// Generate Sci-Fi Sounds
//  Sta Dur Amp  Pitch RtTab RtRt PanTab MixTab Loop FMFqc FMAmp
i 3 1   4   .259 8.00  27    1    31     41     .1   2     3
i 3 5   2   .259 7.00  28    4    33     41     .2   2     3
i 3 14  6   .259 8.05  27    1    31     40     .05  2.53  4
i 3 25  4   .259 9.00  29    2    32     41     .3   4.21  2
i 3 8   5   .259 8.00  29    3    30     41     .45  .5    3
</CsScore>
</CsoundSynthesizer>
