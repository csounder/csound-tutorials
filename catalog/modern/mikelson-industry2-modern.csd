<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-industry2-modern.csd: Factory, Night Shift
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 1024, 7, 0, 256, 0, 256, 1, 256, 0, 256, 0)
Tab11@global:i = ftgen(11, 0, 1024, 7, 0, 256, 0, 128, 0, 128, 1, 128, 0, 128, 0, 256, 0)
Tab20@global:i = ftgen(20, 0, 1024, -5, 1, 512, 200, 512, 100)
Tab21@global:i = ftgen(21, 0, 1024, -5, 10, 1024, 1000)
Tab22@global:i = ftgen(22, 0, 1024, -5, 100, 512, 10000, 512, 30)
Tab23@global:i = ftgen(23, 0, 1024, -5, 25, 1024, 62)
Tab24@global:i = ftgen(24, 0, 1024, -7, 500, 1024, 62)
Tab25@global:i = ftgen(25, 0, 1024, -5, 5000, 1024, 1000)
Tab26@global:i = ftgen(26, 0, 1024, -7, 50, 512, 500, 512, 50)
Tab30@global:i = ftgen(30, 0, 1024, 7, 0, 1024, 1)
Tab31@global:i = ftgen(31, 0, 1024, 7, 1, 1024, 0)
Tab32@global:i = ftgen(32, 0, 1024, 7, 1, 512, 0, 512, 1)
Tab40@global:i = ftgen(40, 0, 1024, 5, .01, 256, 1, 512, 1, 256, .01)
Tab41@global:i = ftgen(41, 0, 1024, 5, .01, 128, 1, 768, 1, 128, .01)

// industry
// by hans mikelson april 1998
// orchestra

instr 2
  setksmps 1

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

  prate:k = oscil:k(1, ratrat, rattab)
  kamp:k = oscil:k(iamp, prate, plstab)
  kloop:k = linseg:k(0, 0.005, 1, iloop - 0.01, 1, 0.005, 0, p3 - iloop - 0.01, 0)
  kpan:k = oscil:k(1, 1 / dur, pantab)
  mix:k = oscil:k(1, 1 / dur, mixtab)

  sig:a = rand:a(kamp)
  flt:a = butterbp(sig, fqc, fqc / 4)
  bal:a = balance(flt, sig)

  aout:a = bal * kloop + del
  del = delay(aout, iloop)

  outs aout * sqrt(kpan) * mix, aout * sqrt(1 - kpan) * mix

endin
</CsInstruments>
<CsScore>
// SCORE
// Pulse Tables
// Rate Tables
// Pan Tables
// Mix Tables

// Generate industrial tones
//  Sta Dur Amp  Pitch PulseTab RtTab RtRt PanTab MixTab Loop
i 2 0   8   .244 9.00  11       22    1    31     40     .2
i 2 3   10  .244 7.00  10       22    1    32     41     .3
i 2 7   12  .244 9.00  11       23    10   30     40     .2
i 2 9   12  .244 8.00  11       24    10   32     41     .05

i 2 11 20 .244 7.00 11 25 4  31 40 .5
i 2 12 22 .244 7.02 11 25 10 32 41 .2
i 2 17 8  .244 6.00 11 26 10 30 40 .01
i 2 17 10 .244 8.05 11 26 10 31 41 .08
</CsScore>
</CsoundSynthesizer>
