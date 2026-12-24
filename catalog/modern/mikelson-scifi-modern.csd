<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-scifi-modern.csd: Science Fiction Effects
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab10@global:i = ftgen(10, 0, 1024, 7, 0, 256, 0, 256, 1, 256, 0, 256, 0)
Tab11@global:i = ftgen(11, 0, 1024, 7, 0, 256, 0, 128, 0, 128, 1, 128, 0, 128, 0, 256, 0)
Tab12@global:i = ftgen(12, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab20@global:i = ftgen(20, 0, 1024, -5, 100, 512, 1000, 512, 100)
Tab21@global:i = ftgen(21, 0, 1024, -5, 10, 1024, 1000)
Tab22@global:i = ftgen(22, 0, 1024, -5, 100, 512, 10000, 512, 30)
Tab23@global:i = ftgen(23, 0, 1024, -5, 25, 1024, 62)
Tab24@global:i = ftgen(24, 0, 1024, -7, 500, 1024, 62)
Tab25@global:i = ftgen(25, 0, 1024, -5, 5000, 1024, 100)
Tab26@global:i = ftgen(26, 0, 1024, -7, 50, 512, 500, 512, 50)
Tab27@global:i = ftgen(27, 0, 1024, -5, .5, 512, 2, 512, .5)
Tab28@global:i = ftgen(28, 0, 1024, -5, .5, 1024, 4)
Tab29@global:i = ftgen(29, 0, 1024, -7, .5, 250, .5, 6, 2, 250, 2, 6, 1, 250, 1, 6, 4, 256, .5)
Tab50@global:i = ftgen(50, 0, 1024, -5, 1.5, 150, .75, 106, 2, 200, 2, 56, 1.75, 200, 1, 56, 4, 256, .5)
Tab30@global:i = ftgen(30, 0, 1024, 7, 0, 1024, 1)
Tab31@global:i = ftgen(31, 0, 1024, 7, 1, 1024, 0)
Tab32@global:i = ftgen(32, 0, 1024, 7, 1, 512, 0, 512, 1)
Tab33@global:i = ftgen(33, 0, 1024, -7, .5, 1024, .5)
Tab40@global:i = ftgen(40, 0, 1024, 5, .01, 256, 1, 512, 1, 256, .01)
Tab41@global:i = ftgen(41, 0, 1024, 7, 0, 200, 1, 624, 1, 200, 0)
Tab42@global:i = ftgen(42, 0, 1024, 5, 1, 1024, 1)

// industry
// by hans mikelson april 1998
// orchestra

// scifi effects
instr 6

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  rattab:i = p6
  ratrat:i = p7
  pantab:i = p8
  mixtab:i = p9
  lptab:i = p10
  modf:i = p11
  modl:i = p12

  kpan:k = oscil:k(1, 1 / dur, pantab)                    // panning
  mix:k = oscil:k(1, 1 / dur, mixtab)                     // fading
  loop:k = oscil:k(1, 1 / dur, lptab)                     // looping

loop1:
  prate:k = oscil:k(1, ratrat / loop, rattab)             // pulse rate

  // Amp   Fqc          Car   Mod    MAmp    Wave
  aout:a = foscil(amp, fqc * prate, 1, modf, modl, 1)     // FM source

  // when the time runs out reinitialize
  timout 0, i(loop), cont1
  reinit loop1
cont1:

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix // output pan & fade

endin
</CsInstruments>
<CsScore>
// SCORE

// PULSE TABLES
// RATE TABLES
// PAN TABLES
// MIX TABLES

// GENERATE SCI-FI SOUNDS
//  Sta Dur Amp  Pitch RtTab RtRt PanTab MixTab Loop FMFqc FMAmp
i 6 0   4   .244 6.07  50    2    30     41     42   2     6
i 6 5   4   .244 8.00  29    2    31     41     42   2     6
</CsScore>
</CsoundSynthesizer>
