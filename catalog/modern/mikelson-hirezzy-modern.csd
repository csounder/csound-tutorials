<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-hirezzy-modern.csd: Rezzy as a High-Pass Filter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine

// orchestra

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
//   Sta Dur Amp  Pitch Fco  Rez
i 15 0.0 2   1.22 7.05  1000 10
i 15 +   .   1.22 6.03  2000 20
i 15 .   .   1.22 6.10  4000 40
i 15 .   .   1.22 7.05  8000 80
</CsScore>
</CsoundSynthesizer>
