<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-tossamoog-modern.csd: Acid Bass with a Moog Filter
// Timo Tossavainen. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 1, 4096, -1)

// moog.orc
// Code by
// Timo Tossavainen

// analoguish bassline synth using the moog VCF
instr 1
  // p2      =         start
  // p3      =         duration
  // p4      =         pitch
  // p5      =         vel
  // p6      =         cutoff (0..1)
  // p7      =         resonance (0..4)
  // p6      =         env to cutoff

  imax:i = ampdb(90)

  // controllers

  dur:i = p3
  pit:k = p4
  vel:k = p5
  cut:k = p6
  rez:k = p7
  envtof:k = p8

  kf:k init 0
  kfb:k init 0
  kscale:k init 0

  out1:a init 0                               // moog VCF vars
  out2:a init 0
  out3:a init 0
  out4:a init 0
  aout:a init 0
  in1:a init 0
  in2:a init 0
  in3:a init 0
  in4:a init 0

  // k update

  env:k = expon:k(1, dur, 0.1)                // envelope to cutoff and amp
  kf = 1.16 * (cut + env * envtof)            // cutoff
  kf = (kf > 1.16 ? 1.16 : kf)                // (limit <= 1.16)
  kfb = rez * (1.0 - 0.15 * kf * kf)          // resonance
  kscale = kf / 1.3                           // onepole scaling coeff

  // a update

  osc:a = oscili:a(imax, cpspch(pit), 1)

  // the moog VCF

  api:a = osc - (kfb * out4)

  at1:a = kscale * api
  out1 = at1 + 0.3 * in1 + (1.0 - kf) * out1  // pole 1
  in1 = at1
  at2:a = kscale * out1
  out2 = at2 + 0.3 * in2 + (1.0 - kf) * out2  // pole 2
  in2 = at2
  at3:a = kscale * out2
  out3 = at3 + 0.3 * in3 + (1.0 - kf) * out3  // pole 3
  in3 = at3
  at4:a = kscale * out3
  out4 = at4 + 0.3 * in4 + (1.0 - kf) * out4  // pole 4
  in4 = at4

  aout = out4 * env

  outall aout / 52013
endin
</CsInstruments>
<CsScore>
// moog.sco
// by Timo Tossavainen,
// saw table

t 0 160

// score
//ins beg dur pit  vel cut  rez env
i 1   0.0 0.6 7.03 0.9 0.02 3.6 0.01
i 1   0.5 0.6 6.07 .   .    .   .
i 1   1.0 0.6 7.00 .   .    .   .
i 1   1.5 0.6 7.03 .   .    .   0.02
i 1   2.0 0.6 7.03 .   .    .   .
i 1   2.5 0.6 6.07 .   .    .   .
i 1   3.0 0.6 7.00 .   0.02 .   0.03
i 1   3.5 0.6 7.03 .   .    .   .

i 1 4.0 0.6 7.03 0.9 0.02 3.6 0.04
i 1 4.5 0.6 6.08 .   .    .   .
i 1 5.0 0.6 7.00 .   0.03 .   .
i 1 5.5 0.6 7.03 .   .    .   .
i 1 6.0 0.6 7.03 .   0.05 .   .
i 1 6.5 0.6 6.08 .   .    .   .
i 1 7.0 0.6 7.00 .   0.07 .   .
i 1 7.5 0.6 7.03 .   .    .   .

i 1 8.0  0.6 7.05 0.9 0.1  3.6 0.08
i 1 8.5  0.6 6.08 .   0.11 .   .
i 1 9.0  0.6 7.00 .   0.12 .   0.1
i 1 9.5  0.6 7.05 .   0.13 .   .
i 1 10.0 0.6 7.05 .   0.15 .   0.15
i 1 10.5 0.6 6.08 .   0.16 .   .
i 1 11.0 0.6 7.00 .   0.17 .   0.2
i 1 11.5 0.6 7.05 .   0.18 .   .

i 1 12.0 0.6 7.03 0.9 0.2  3.6  0.3
i 1 12.5 0.6 6.08 .   .    .    .
i 1 13.0 0.6 7.00 .   .    .    .
i 1 13.5 0.6 7.03 .   0.4  3.65 .
i 1 14.0 0.6 7.02 .   .    .    .
i 1 14.5 0.6 6.07 .   0.45 .    .
i 1 15.0 0.6 6.10 .   .    3.7  .
i 1 15.5 0.6 7.02 .   0.6  3.8  .

i 1 16.0 0.6 7.03 0.9 0.7  3.9 0.3
i 1 16.5 0.6 6.07 .   .    .   .
i 1 17.0 0.6 7.00 .   .    .   .
i 1 17.5 0.6 7.03 .   .    .   .
i 1 18.0 0.6 7.03 .   .    .   .
i 1 18.5 0.6 6.07 .   0.6  .   .
i 1 19.0 0.6 7.00 .   0.55 .   .
i 1 19.5 0.6 7.03 .   0.50 .   .

i 1 20.0 0.6 7.03 0.9 0.45 3.95 0.3
i 1 20.5 0.6 6.08 .   0.40 .    .
i 1 21.0 0.6 7.00 .   0.37 .    .
i 1 21.5 0.6 7.03 .   0.34 .    .
i 1 22.0 0.6 7.03 .   0.30 .    .
i 1 22.5 0.6 6.08 .   0.27 .    .
i 1 23.0 0.6 7.00 .   0.24 .    .
i 1 23.5 0.6 7.03 .   0.20 .    .

i 1 24.0 0.6 7.05 0.9 0.19 4.0 0.3
i 1 24.5 0.6 6.08 .   0.17 .   .
i 1 25.0 0.6 7.00 .   0.16 .   .
i 1 25.5 0.6 7.05 .   0.15 .   0.25
i 1 26.0 0.6 7.05 .   0.14 .   .
i 1 26.5 0.6 6.08 .   0.13 .   .
i 1 27.0 0.6 7.00 .   0.12 .   0.1
i 1 27.5 0.6 7.05 .   0.11 .   .

i 1 28.0 0.6 7.03 0.9 0.10 3.9 0.1
i 1 28.5 0.6 6.08 .   0.09 .   0.08
i 1 29.0 0.6 7.00 .   0.08 .   0.06
i 1 29.5 0.6 7.03 .   0.07 .   0.05
i 1 30.0 0.6 7.02 .   0.06 .   0.04
i 1 30.5 0.6 6.07 .   0.05 .   .
i 1 31.0 0.6 6.10 .   .    .   .
i 1 31.5 0.6 6.02 .   .    .   .

i 1 32.0 5.0 6.00 0.9 0.06 . 0.04
e
</CsScore>
</CsoundSynthesizer>
