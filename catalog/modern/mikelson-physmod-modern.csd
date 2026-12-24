<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-physmod-modern.csd: String, Bass and Reed
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, 1, 80, 1, 156, -1, 40, -1)
Tab2@global:i = ftgen(2, 0, 256, 7, 1, 80, 1, 156, -1, 40, -1)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)

// physical models 1
// coded:        1/22/97 hans mikelson

// karplus strong algorithm

instr 1

  // frequency

  fqc:i = cpspch(p5)

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  // initialize the delay line with noise
  initenv:k = linseg:k(1, 1 / fqc, 1, 0, 0, p3 - 1 / fqc, 0)
  arand:a = rand:a(1)
  dline:a delayr 1 / fqc

  // filter the delayed signal and feedback into the delay.
  filtr:a = tone(dline, 2000)
  delayw filtr + arand * initenv

  // scale and output
  outall filtr * ampenv

endin

// bass physical model
instr 2

  // initializations
  fqc:i = cpspch(p5)
  kcount:k init 0
  body1:a init 0
  body2:a init 0
  dline:a init 0

  // envelopes
  // filter envelope
  envflt:k = linseg:k(0, 0.01, 1, p3 - 0.11, 1, 0.1, 0)
  // this envelope loads the string with a triangle wave.
  envstr:k = linseg:k(0, 1 / fqc / 8, -p4 / 2, 1 / fqc / 4, p4 / 2, 1 / fqc / 8, 0, p3 - 1 / fqc, 0)
  // this envelope is for the body resonance
  envres:k = linseg:k(0, 0.1, 1, p3 - 0.1, 1)

  // delay line with filtered feedback
  filtr:a = tone(dline, fqc * fqc / 10)
  dline = delay(filtr + envstr, 1 / fqc)

  // resonance of the body
  body1 = reson(filtr, 160, 40)
  body2 = reson(filtr, 80, 20)

  aout:a = filtr + 0.0001 * envres * body1 + 0.00004 * envres * body2
  outall aout * envflt
endin

// perry cook's slide flute

instr 3

  flute1:a init 0
  fqc:i = cpspch(p5)
  press:i = p6
  breath:i = p7

  // flow setup
  env1:k = linseg:k(0, 0.1, press, p3 - 0.2, press, 0.1, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)

  // the values must be around -1 and 1 or the cubic will blow up.
  flow1:a = rand:a(1)
  flow1 = flow1 * env1

  // .0356 can be used to adjust the "breath" level.
  sum1:a = breath * flow1 + env1
  sum2:a = sum1 + flute1 * 0.4

  // embouchure delay should be 1/2 the bore delay

  ax:a = delay(sum2, 1 / fqc / 2 - 15 / sr)

  poly:a = ax - ax * ax * ax
  sum3:a = poly + flute1 * 0.4

  value:a = tone(sum3, 2000)

  // bore the bore length determines pitch.  shorter is higher.
  flute1 = delay(value, 1 / fqc - 15 / sr)

  outall value * p4 * env2

endin

// julius smith's single reed instrument

instr 4
  reedbell:a init 0
  fqc:i = cpspch(p5)
  fco:i = p7

  // i got the envelope from perry cooke's clarinet.
  env1:k = linseg:k(0, 0.005, 0.55 + 0.3 * p6, p3 - 0.015, 0.55 + 0.3 * p6, 0.01, 0)
  envibr:k = linseg:k(0, 0.1, 0, 0.9, 1, p3 - 1, 1)  // Vibrato envelope

  // supposedly has something to do with reed stiffness?
  emboff:k = p8

  // breath pressure
  avibr:a = oscil:a(0.1 * envibr, 5, 3)
  pressm:a = env1 + avibr

  // reflection filter from the bell is lowpass.
  refilt:a = tone(reedbell, fco)

  // the delay from bell to reed.
  bellreed:a = delay(refilt, 1 / fqc - 15 / sr)

  // back pressure and reed table look up.
  sum2:a = -pressm - 0.95 * refilt - emboff
  reedtab:a = tablei:a(sum2 / 4 + 0.34, p9, 1, 0.5)
  mult1:a = sum2 * reedtab

  // forward pressure
  sum1:a = pressm + mult1

  reedbell = delay(sum1, 1 / fqc - 14 / sr)

  ofilt:a = atone(reedbell, fco)

  outall ofilt * p4

endin

// perry cook's clarinet
instr 5
  sum2:a init 0
  bellreed:a init 0
  aout:a init 0
  env1:k = linseg:k(0, 0.005, 0.55 + 0.3 * p4, p3 - 0.015, 0.55 + 0.3 * p4, 0.01, 0)

  // reed section
  pressm:a = env1
  refilt:a = tone(bellreed, 1500)
  sum2 = (-0.95) * refilt - pressm
  reedtab:a = tablei:a(sum2 / 4 + 0.34, 1, 1, 0.5)

  bellreed delayr 1 / p5 / 2
  delayw aout
  aout delayr 1 / p5 / 2
  delayw pressm + reedtab * sum2

  outall aout * 0.305
endin
</CsInstruments>
<CsScore>
// TABLE FOR REED PHYSICAL MODEL

// TABLE FOR VIOLIN
// f4 0 256 7 0 40 0 50 1 76 1 50 0 40 0

// f4 0 1024 10 1 1 1 1 1 1

t 0 800

// PLUCKED STRING
//  START DUR AMP  PITCH
i 1 0     2   .916 7.11
i 1 +     .   .916 7.11
i 1 .     .   .916 7.06
i 1 .     .   .916 7.11
i 1 .     .   .916 7.06
i 1 .     .   .916 7.06
i 1 .     .   .916 7.11
i 1 .     4   .916 7.06

// PLUCKED BASS
//  START DUR AMP  PITCH
i 2 18    6   1.43 5.11
i 2 +     4   1.31 6.11
i 2 .     2   1.37 6.06
i 2 .     6   1.16 5.11
i 2 .     6   .    5.06
i 2 .     6   .    5.09
i 2 .     6   .    5.11
i 2 .     6   1.43 6.02

// CLARINET
//    start  dur    amp      pitch   press  filter     embouchure  reed table
// (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
i 4 60 30 .244 8.11 1.8 1000 .2 1
i 4 +  6  .244 7.11 1.8 1000 .2 1
i 4 .  6  .244 9.02 1.8 1000 .2 1

// SLIDE FLUTE
//   start  dur  amplitude pitch  pressure  breath
// I3  0      4    10000     8.00    1        .05
// i3 + . < 8.02 < .
// i3 . . < 8.04 < .
// i3 . . < 8.05 < .
// i3 . . < 8.07 < .
// I3  .      .   10000      8.09    1.2       .
</CsScore>
</CsoundSynthesizer>
