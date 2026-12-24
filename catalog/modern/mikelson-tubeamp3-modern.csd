<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tubeamp3-modern.csd: Tube Amplifier, S-Curve
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 256, 1, 256, -1, 512, 0, 7168, 0)
Tab3@global:i = ftgen(3, 0, 8192, 7, .001, 4096, 1, 4096, .001)
Tab5@global:i = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)

gsig@global:a init 0

// simple sin
instr 1

  iamp:i = p4
  fqc:i = p5
  kamp:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  sin1:a = oscil:a(kamp, fqc, 1)
  // out       asin1
  gsig = gsig + sin1

endin

// pluck
instr 2

  fqc:i = cpspch(p5)
  amp:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4 / 2, 0.01, 0)

  sin1:a = pluck(amp, fqc, fqc, p6, p7)
  sig1:a = butterhp(sin1, 10)
  sig:a = butterlp(sig1, 5000)
  // out         asig
  gsig = gsig + sig

endin

// tube amp
instr 10

  sig:a init 0
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  gaini:i = p4
  gainf:i = p5
  duty:i = p6
  slope:i = p7

  old:a = sig
  sig = gaini * gsig / 40000          // distortion effect using waveshaping.
  aclip:a = tablei:a(sig, 5, 1, 0.5)  // a lazy "s" curve, use table 6 for increased
  // aclip         =         asig
  aclip = gainf * aclip * 10000       // distortion.

  // tube amplifiers show a shifted duty cycle which i try to emulate with
  // a delay line.  the slope bit is just something goofy i thought i would add.
  temp:a delayr 0.1
  del1:a = deltapi((1 - duty * sig) / 1500 + (1 + slope * (sig - old)) / 1500)
  delayw aclip

  outall (del1 * amp) / 32768

  gsig = 0

endin
</CsInstruments>
<CsScore>
// An attempt at emulating tube distortion.

// SINE WAVE
// TRIANGLE WAVE
// EXP WAVE

// DISTORTION TABLES
// HEAVY DISTORTION
// F5 0 8192   8 -.8 336 -.76 3000 -.7 1520 .7 3000 .76 336 .8
// SLIGHT DISTORTION
// F5 0 8192   8 -.8 336 -.78  800 -.7 5920 .7  800 .78 336 .8
// TUBE DISTORTION
// LIGHT
// F5 0 8192 7 -.8 834 -.79 834 -.77 834 -.64 834 -.48 1520 .47 2000 .48 1336 .48
// HEAVY

//    Sta  Dur  Amp    Fqc
// i1  0    .4   5000   1000
// i1  .2   .2   5000   1500

// TUBE AMP
//   Sta Dur PreGain PostGain DutyOffset SlopeShift
i 10 0   3.2 2       2        2          10

// PLUCK USE FUNC 2 FOR DISTORTION
//  Sta Dur Amp  Fqc  Func Meth
i 2 0.0 1.6 8000 7.00 0    1
i 2 0.2 1.4 6000 7.05 .    .
i 2 0.4 1.2 5200 8.00 .    .
i 2 0.6 1.0 6000 8.05 .    .
i 2 0.8 0.8 8000 7.00 .    .
i 2 1.0 0.6 6000 7.05 .    .
i 2 1.2 0.4 5200 8.00 .    .
i 2 1.4 0.2 6000 8.05 .    .

i 2 1.6 0.8 8000 9.00 . .
i 2 2.4 0.8 8000 8.10 . .

// i2  1.6  1.6  2200  8.07   .     .
// i2  1.8  1.4  6000  8.05   .     .
// i2  2.0  1.2  4000  8.00   .     .
// i2  2.2  1.0  3000  7.05   .     .
// i2  2.4  0.8  2200  8.07   .     .
// i2  2.6  0.6  6000  8.05   .     .
// i2  2.8  0.4  4000  8.00   .     .
// i2  3.0  0.2  3000  7.05   .     .

// i2  3.2  1.6  2500  7.00   .     .
// i2  3.21 1.8  3000  7.05   .     .

// i2  1.8  1.6  2600  8.00   .     .
// i2  1.8  1.6  3000  8.05   .     .
// i2  2.0  1.4  2200  8.07   .     .
// i2  2.2  2    6000  8.05   .     .
// i2  2.4  1.8  4000  8.00   .     .
// i2  2.6  1.6  3000  7.05   .     .
// i2  2.8  1.4  2500  7.00   .     .

// i2  3.0  1.8  3000  7.05   .     .
// i2  3.2  1.6  2600  8.00   .     .
// i2  3.4  1.6  3000  8.05   .     .
// i2  3.6  1.4  2200  8.07   .     .
// i2  3.8  2    6000  8.05   .     .
// i2  4.0  1.8  4000  8.00   .     .
// i2  4.2  1.6  3000  7.05   .     .
// i2  4.4  1.4  2500  7.00   .     .

// PLUCK
//    Sta  Dur  Amp   Fqc   Func  Meth
// i2  4.0  2    4000  250   2     1
// i2  4.2  1.8  3000  375   .     1
// i2  4.4  1.6  2600  500   .     1
// i2  4.6  1.4  2200  1000  .     1
// i2  6    2    6000  250   .     1
// i2  6.05 1.95 4000  375   .     1
// i2  6.1  1.9  3000  500   .     1
// i2  6.15 1.85 2500  1000  .     1

// PLUCK
//    Sta   Dur  Amp   Fqc   Func  Meth
// i2  8.0   2    2000  250   2     1
// i2  8.2   1.8  1500  375   .     1
// i2  8.4   1.6  1300  500   .     1
// i2  8.6   1.4  1100  1000  .     1
// i2  10    2    3000  250   .     1
// i2  10.05 1.95 2000  375   .     1
// i2  10.1  1.9  1500  500   .     1
// i2  10.15 1.85 1250  1000  .     1
</CsScore>
</CsoundSynthesizer>
