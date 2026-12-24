<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-frogs-modern.csd: Frogs?
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // Sine
Tab10@global:i = ftgen(10, 0, 1024, 7, 0, 256, 0, 256, 1, 256, 0, 256, 0)  // Medium Pulse
Tab11@global:i = ftgen(11, 0, 1024, 7, 0, 256, 0, 128, 0, 128, 1, 128, 0, 128, 0, 256, 0)  // Narrow Pulse
Tab12@global:i = ftgen(12, 0, 1024, 7, 0, 512, 1, 512, 0)  // Wide Pulse
Tab13@global:i = ftgen(13, 0, 1024, 7, 0, 256, 0, 128, 0, 64, 0, 64, 1, 64, 0, 64, 0, 128, 0, 256, 0)  // Narrower Pulse
Tab20@global:i = ftgen(20, 0, 1024, -5, 40, 512, 25, 512, 10)
Tab21@global:i = ftgen(21, 0, 1024, -5, 20, 512, 45, 512, 20)
Tab22@global:i = ftgen(22, 0, 1024, -5, 10, 512, 25, 512, 40)
Tab23@global:i = ftgen(23, 0, 1024, -5, 20, 512, 20, 512, 20)
Tab30@global:i = ftgen(30, 0, 1024, 7, 0, 1024, 1)
Tab31@global:i = ftgen(31, 0, 1024, 7, 1, 1024, 0)
Tab32@global:i = ftgen(32, 0, 1024, 7, 1, 512, 0, 512, 1)
Tab33@global:i = ftgen(33, 0, 1024, -7, .5, 1024, .5)
Tab34@global:i = ftgen(34, 0, 1024, -7, .8, 1024, .8)
Tab35@global:i = ftgen(35, 0, 1024, -7, .2, 1024, .2)
Tab40@global:i = ftgen(40, 0, 1024, 5, .01, 256, 1, 512, 1, 256, .01)
Tab41@global:i = ftgen(41, 0, 1024, 5, .01, 128, 1, 768, 1, 128, .01)
Tab42@global:i = ftgen(42, 0, 1024, 7, 0, 12, 1, 1000, 1, 12, 0)
Tab50@global:i = ftgen(50, 0, 1024, -5, 1, 1024, 1)

// hans mikelson

// orchestra

// frogs?
instr 8
  dur:i = p3
  iamp:i = p4 * 2
  fqc:i = cpspch(p5)
  plstab:i = p6
  rattab:i = p7
  ratrat:i = p8
  pantab:i = p9
  mixtab:i = p10
  maxd:i = p11
  deltab:i = p12
  fdbk:i = 0.98
  bal:a init 0
  kpan:k = oscil:k(1, 1 / dur, pantab)             // panning
  mix:k = oscili:k(1, 1 / dur, mixtab)             // fading
  prate:k = oscil:k(1, ratrat, rattab)             // pulse rate
  kamp:k = oscil:k(iamp, prate, plstab)            // amplitude pulse
  dtime:k = expseg:k(maxd * 0.9, dur * 0.75, maxd * 0.5, dur * 0.25, maxd * 0.4)
  sig:a = rand:a(kamp)                             // noise source
  del:a = vdelay((sig + bal) * fdbk, dtime, maxd)  // variable delay resonator
  flt:a = butterbp(del, fqc, fqc / 4)              // band filter
  bal = balance(flt, del)                          // adjust level
  aout:a = bal
  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade
endin
</CsInstruments>
<CsScore>
// SCORE
// Pulse Tables
// Rate Tables
// Pan Tables
// Mix Tables
// Loop Tables
// Frog Chirps ??
//  Sta Dur Amp   Pitch PulsTab RtTab RtRt PanTab MixTab Delay
i 8 0   1.5 .122  7.00  13      20    1    32     42     50
i 8 .5  .25 .122  8.00  13      23    1    33     42     30
i 8 +   .   .107  9.00  13      23    1    35     42     20
i 8 1   1.5 .0244 7.10  13      21    1    30     42     50
i 8 1.5 .25 .0305 8.04  13      23    1    34     42     30
i 8 +   .   .0916 8.07  13      23    1    35     42     20
i 8 2   1.5 .0793 7.00  13      22    1    31     42     50
i 8 2.5 .25 .0916 8.00  13      23    1    35     42     30
i 8 +   .   .0549 9.00  13      23    1    34     42     20
i 8 3   1.5 .122  7.00  13      20    1    32     42     50
i 8 3.5 .25 .122  8.00  13      23    1    33     42     30
i 8 +   .   .107  9.00  13      23    1    35     42     20
i 8 4   1.5 .0244 7.10  13      21    1    30     42     50
i 8 4.5 .25 .0305 8.04  13      23    1    34     42     30
i 8 +   .   .0916 8.07  13      23    1    35     42     20
i 8 5   1.5 .0793 7.00  13      22    1    31     42     50
i 8 5.5 .25 .0916 8.00  13      23    1    35     42     30
i 8 +   .   .0549 9.00  13      23    1    34     42     20
i 8 6.0 .25 .107  9.00  13      23    1    35     42     20
i 8 +   .   .104  9.02  13      23    1    35     42     20
i 8 .   .   .0916 9.04  13      22    1    35     42     20
i 8 .   .   .0763 9.05  13      22    1    35     42     20
i 8 .   .   .0702 9.07  13      23    1    35     42     20
i 8 .   .   .061  9.02  13      22    1    35     42     20
i 8 .   .   .0549 9.04  13      23    1    35     42     20
i 8 .   .   .0458 9.05  13      23    1    35     42     20
i 8 .   .   .0763 9.07  13      22    1    35     42     20
i 8 .   .   .0916 9.09  13      22    1    35     42     20
i 8 .   .   .107  10.00 13      23    1    35     42     20
i 8 .   .   .137  10.05 13      22    1    35     42     20
</CsScore>
</CsoundSynthesizer>
