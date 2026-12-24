<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-test2-modern.csd: Moog Filter, Four Sweeps
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine

// a set of band limited instruments with resonant filter
// by hans mikelson 11/20/97
// partially derived from code by josep m comajuncosas-csound & tim stilson-ccrma
zakinit 30, 30

// saw with mikelson rezzy filter
instr 10

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5) * 1.33
  ifco:i = p6
  ia2:i = 1
  rez:k init p7

  kfco:k = expseg:k(100 + 0.01 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.1 + 100, 0.3 * dur, 0.001 * ifco + 100)
  kamp:k = linseg:k(0, 0.002, iamp, 0.2, iamp * 0.8, p3 - 0.222, iamp * 0.5, 0.02, 0)

  axn:a = vco(ia2, fqc, 1, 0.5, 1, 1)
  ayn:a = rezzy(axn, kfco, rez)

  outs ayn * kamp, ayn * kamp
endin

// saw with stilson/smith/comajuncosas moog filter
instr 11

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  ifco:i = p6
  rez:k init p7

  kfco:k = linseg:k(100 + 0.01 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.1 + 100, 0.3 * dur, 0.01 * ifco + 100)

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)           // avoid aliasing
  saw:a = integ:a(pulse1)
  ax:a = (saw - 0.5) * 2
  ayn:a = moogvcf(ax, kfco, rez, 1)

  outs ayn * amp, ayn * amp
endin

// saw with chamberlin rezzy filter
instr 14

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  ifco:i = p6
  rez:k init p7

  kfco:k = expseg:k(100 + 0.01 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.1 + 100, 0.3 * dur, 0.001 * ifco + 100)

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)           // avoid aliasing
  saw:a = integ:a(pulse1)
  axn:a = saw - 0.5

  fcon:k = 2 * 3.14159265 * kfco / sr

  alpha:k = 1 - 2 * rez * cos(fcon) * cos(fcon) + rez * rez * cos(2 * fcon)
  beta:k = rez * rez * sin(2 * fcon) - 2 * rez * cos(fcon) * sin(fcon)
  gama:k = 1 + cos(fcon)
  km1:k = alpha * gama + beta * sin(fcon)
  km2:k = alpha * gama - beta * sin(fcon)
  den:k = sqrt(km1 * km1 + km2 * km2)

  kb0:k = 1.5 * (alpha * alpha + beta * beta) / den
  kb1:k = kb0
  kb2:k = 0

  ka0:k = 1
  ka1:k = -2 * rez * cos(fcon)
  ka2:k = rez * rez

  ayn:a = biquad(axn, kb0, kb1, kb2, ka0, ka1, ka2)

  outs ayn * amp / 2, ayn * amp / 2
endin

// saw with mikelson rezzy filter
instr 15

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5) * 1.33
  ifco:i = p6
  ia2:i = 1
  rez:k init p7

  kfco:k = expseg:k(100 + 0.01 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.1 + 100, 0.3 * dur, 0.001 * ifco + 100)
  kamp:k = linseg:k(0, 0.002, iamp, 0.2, iamp * 0.8, p3 - 0.222, iamp * 0.5, 0.02, 0)

  // axn     moogvco   ia2, ifqc, 1, 1
  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1)            // avoid aliasing
  saw:a = biquad(pulse, 1, 0, 0, 1, -0.999, 0)       // biquad used as a leaky integrator

  // set up for high pass version of rezzy.
  kt:k = 0.75 / sqrt(1 + rez)
  kc:k = sr / kfco / 2 / 3.14159265
  kq:k = rez / (1 + sqrt(sqrt(1 / kc)))
  kb0:k = (kc / kq + kc * kc) * kt
  kb1:k = (-kc / kq - 2 * kc * kc) * kt
  kb2:k = kc * kc * kt
  ka0:k = kc / kq + kc * kc
  ka1:k = -kc / kq - 2 * kc * kc + 1
  ka2:k = kc * kc

  ayn:a = biquad(saw, kb0, kb1, kb2, ka0, ka1, ka2)  // biquad used for high pass rezzy

  outs ayn * kamp, ayn * kamp
endin
</CsInstruments>
<CsScore>
// SAW MIKELSON
//     Sta  Dur  Amp    Pitch  Fco   Rez
// i15  0.0  2    40000  7.05   1000  10
// i15  +    .    40000  6.03   2000  20
// i15  .    .    40000  6.10   4000  40
// i15  .    .    40000  7.05   8000  80

// SAW MOOG/SMITH/STILSON C
//   Sta Dur Amp Pitch Fco  Rez
i 11 0.0 1.0 .61 6.00  1000 .7
i 11 +   1.0 .61 6.03  2000 .8
i 11 .   1.0 .61 6.10  3000 .98
i 11 .   1.0 .61 7.05  4000 2

// SAW CHAMBERLIN BIQUAD
//     Sta  Dur  Amp    Pitch  Fco   Rez
// i14  8.0  1.0  20000  6.00   1000  .8
// i14  +    1.0  20000  6.03   2000  .95
// i14  .    1.0  20000  6.10   3000  .98
// i14  .    1.0  20000  7.05   4000  .99
</CsScore>
</CsoundSynthesizer>
