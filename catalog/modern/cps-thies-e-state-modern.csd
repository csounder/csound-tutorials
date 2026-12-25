<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-thies-e-state-modern.csd: E State
// Matthew Thies. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)
Tab4@global:i = ftgen(4, 0, 4096, 7, 0, 4096, 1)
Tab5@global:i = ftgen(5, 0, 4096, 7, 1, 4096, 0)
Tab6@global:i = ftgen(6, 0, 4096, 5, .001, 4096, 1)
Tab7@global:i = ftgen(7, 0, 4096, 5, 1, 4096, .001)
Tab8@global:i = ftgen(8, 0, 4096, 7, 0, 256, .37, 512, .68, 512, .87, 384, .94, 384, .97, 384, .94, 384, .87, 512, .68, 512, .37, 256, 0)
Tab9@global:i = ftgen(9, 0, 4096, 7, 0, 256, .18, 512, .34, 512, .43, 384, .47, 384, .49, 384, .47, 384, .43, 512, .34, 512, .18, 256, 0)
Tab10@global:i = ftgen(10, 0, 4096, 7, .97, 256, .94, 512, .87, 512, .68, 384, .37, 384, 0, 384, .37, 384, .68, 512, .87, 512, .94, 256, .97)
Tab11@global:i = ftgen(11, 0, 4096, 7, .49, 256, .47, 512, .43, 512, .34, 384, .18, 384, 0, 384, .18, 384, .34, 512, .43, 512, .47, 256, .49)
Tab12@global:i = ftgen(12, 0, 4096, 5, 1, 2048, .001, 2048, 1)
Tab13@global:i = ftgen(13, 0, 4096, 5, .001, 2048, 1, 2048, .001)

// matthew j thies 5/4/00

gcmb@global:a init 0
grvb@global:a init 0

// pluck explosions w/ reverb 1 setting

instr 110        // pluck explosions

  kamp:k = ampdbfs(p4)
  kcps:k = p5
  icps:i = p6
  ifn:i = p7
  meth:i = p8
  parm:i = p9
  iamp:i = 1     // amplitude env, linen
  atk:i = p10
  dur:i = p3
  dec:i = p11
  fco:k = p12    // resonant filter, rezzy
  res:k = p13
  pval1:i = p14  // pitch env, linseg
  pdur1:i = p15
  pval2:i = p16
  panfn:i = p17  // pan parameters
  panfrq:k = 1 / p3
  rvbsnd:i = p18
  fc1:i = p12
  fcdur1:i = p3
  fc2:i = p19

  fcoenv:k = linseg:k(fc1, fcdur1, fc2)
  kpan:k = oscil:k(1, panfrq, panfn)
  cpsenv:k = linseg:k(pval1, pdur1, pval2)
  ampenv:k = linen:k(iamp, atk, dur, dec)
  sig:a = pluck(kamp, cpsenv, icps, ifn, meth, parm)
  rez:a = rezzy(sig, fcoenv, res)
  a1:a = rez * ampenv

  outs a1 * kpan, a1 * (1 - kpan)

  grvb = grvb + (a1 * rvbsnd)

endin

instr 111        // pluck shaker

  kamp:k = ampdbfs(p4)
  kcps:k = p5
  icps:i = p6
  ifn:i = p7
  meth:i = p8
  parm:i = p9
  iamp:i = 1     // amplitude env, oscil
  dur:i = 1 / p3 * 60
  envfn:i = p10
  fco:k = p11    // resonant filter, rezzy
  res:k = p12
  pval1:i = p13  // pitch env, linseg
  pdur1:i = p14
  pval2:i = p15
  panfn:i = p16  // pan parameters
  panfrq:k = 1 / p3
  rvbsnd:i = p17
  fc1:i = p11
  fcdur1:i = p3
  fc2:i = p18

  fcoenv:k = linseg:k(fc1, fcdur1, fc2)
  kpan:k = oscil:k(1, panfrq, panfn)
  cpsenv:k = linseg:k(pval1, pdur1, pval2)
  ampenv:k = oscil:k(iamp, dur, envfn)
  sig:a = pluck(kamp, cpsenv, icps, ifn, meth, parm)
  rez:a = rezzy(sig, fcoenv, res)
  a1:a = rez * ampenv

  outs a1 * kpan, a1 * (1 - kpan)

  grvb = grvb + (a1 * rvbsnd)

endin

instr 199        // global reverb

  dur:i = p3
  irvbtim:i = p4
  ihiatn:i = p5
  krvbtim:k = linseg:k(5, 44, 8)
  khiatn:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)
  rvb:a = nreverb(grvb, krvbtim, ihiatn)
  outs rvb, rvb
  grvb = 0
endin
</CsInstruments>
<CsScore>
// Function 1 uses the GEN10 subroutine to compute a sine wave
// Function 2 uses the GEN10 subroutine to compute the first sixteen partials of a sawtooth wave
// Function 3 uses the GEN20 subroutine to compute a Hanning window for use as a grain envelope
// Functions 4 use the GEN07 subroutine to compute a linear pan function R-L
// Functions 5 use the GEN07 subroutine to compute a linear pan function L-R
// Functions 6 use the GEN05 subroutine to compute a exponential pan function R-L
// Functions 7 use the GEN05 subroutine to compute a exponential pan function L-R
// Functions 12 use the GEN05 subroutine to compute a exponential pan function L-R-L
// Functions 13 use the GEN05 subroutine to compute a exponential pan function R-L-R
// Functions 8, 9 use the GEN7 subroutine to draw a high sustain AR envelope
// Functions 10, 11 use the GEN7 subroutine to draw a low sustain AR envelope

// Adv statement
// time
// a   0   0   44

// Tempo statements
//   t1  tempo1  t2  tempo2  t3  tempo3
t 0 60 20 80 32 40

// SHAKERS
// P1     p2      p3        p4     p5      p6    p7   p8    p9     p10    p11     p12     p13      p14    p15      p16  p17     p18
//inst strt dur amp frq ifrq fn meth parm1 envfn fco   res stfrq frqdur endfrq panfn rvbsnd fc2
i 111  21   5   -30 5   10   0  3    .5    13    10000 50  5     5      5      4     .1     5000
i 111  22   .   <   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  23   .   .   5   10   0  3    .5    13    10000 .   5     5      5      4     .      .
i 111  23.5 .   .   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  24   .   .   5   10   0  3    .5    13    10000 .   5     5      5      4     .      .
i 111  24.3 .   .   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  24.6 .   .   5   10   0  3    .5    13    10000 .   5     5      5      4     .      .
i 111  24.9 .   .   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  25   .   -10 5   10   0  3    .5    13    10000 .   5     5      5      4     .      .
i 111  29   .   -30 5   10   0  3    .5    13    10000 75  5     5      5      4     .      5000
i 111  30   .   <   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  31   .   .   5   10   0  3    .5    13    10000 .   5     5      5      4     .      .
i 111  31.5 .   .   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  32   .   .   5   10   0  3    .5    13    10000 .   5     5      5      4     .      .
i 111  32.3 .   .   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  32.6 .   .   5   10   0  3    .5    13    10000 .   5     5      5      4     .      .
i 111  32.9 .   .   5   10   0  3    .5    13    10000 .   5     5      5      5     .      .
i 111  33   .   -10 5   10   0  3    .5    13    10000 .   5     5      5      4     .      .

// PLUCK EXPLOSIONS
// P1     p2       p3       p4     p5      p6    p7   p8    p9     p10    p11   p12       p13      p14    p15      p16  p17     p18  p19
//inst strt dur amp frq ifrq fn meth parm1 atk dk  fco   res stfrq frqdur endfrq panfn rvbsnd fc2
i 110  0    5   -10 5   110  0  3    1     2   1   10000 1   5     5      5      9     .1     10000
i 110  4    5   .   5   <    0  3    1     1   1   <     <   5     5      5      8     <      <
i 110  8    7   .   5   100  0  3    1     .5  1   .     .   5     5      5      10    .      .
i 110  10   5   -20 5   330  0  3    1     1   .5  .     .   5     5      5      11    .      .
i 110  11   5   -10 5   90   0  3    0     .5  2.5 .     3   5     5      5      11    .      15000
i 110  14   5   -20 5   10   0  3    <     .5  2.5 .     5   5     5      5      12    .      500
i 110  16   11  -10 5   80   0  3    .     .1  2   .     3.5 6     5      5      4     .      10000
i 110  18   5   -20 5   9    0  3    .     .1  2   .     5   6     5      5      13    .      100
i 110  20   7   -10 5   70   0  3    .     .1  1   .     4   6     5      5      5     .7     10000
i 110  24   5   -35 5   60   0  3    .     .1  1   .     <   6     5      5      6     .9     300
i 110  24.5 5   -25 5   110  0  3    1     2   1   10000 1   5     5      5      6     .1     10000
i 110  24.5 5   -20 5   .    0  3    1     2   1   10000 1   5     5      5      7     .1     10000
i 110  28   5   -30 5   50   0  3    .     .1  1   .     .   6     5      5      7     .9     200
i 110  28.5 5   -20 5   220  0  3    1     2   1   10000 1   5     5      5      7     .1     10000
i 110  28.5 5   -15 5   .    0  3    1     2   1   10000 1   5     5      5      6     .1     10000
i 110  32   5   -25 5   40   0  3    .5    .1  1   .     .   7     5      5      6     .9     100
i 110  32.5 5   -15 5   330  0  3    1     2   1   10000 1   5     5      5      6     .1     10000
i 110  32.5 5   -10 5   .    0  3    1     2   1   10000 1   5     5      5      7     .1     10000
i 110  34   5   -15 5   30   0  6    0     .5  1.5 .     .   5.5   5      5      7     .8     .
i 110  38   5   -20 5   <    0  6    0     .9  .1  .     .   5.5   5      5      6     .85    .
i 110  42   5   -15 5   10   0  6    0     .1  1.9 5000  10  5.5   5      5      7     .9     5000
i 110  42   .   .   .   .    .  .    .     .   .   .     .   .     .      .      6     .      .

// GLOBAL REVERB
// p1        p2       p3       p4     p5
//    Sta Dur rvbtim hiatn
i 199 0   52  5      0

e
</CsScore>
</CsoundSynthesizer>
