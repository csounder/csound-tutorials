<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-distortion-modern.csd: Distorted Pluck
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)
Tab5@global:i = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)

gsig@global:a init 0

// pluck
instr 2

  iamp:i = p4 * 4
  fqc:i = cpspch(p5)
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)

  sin1:a = pluck(kamp, fqc, fqc, p6, p7)
  gsig = gsig + sin1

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
  aclip = gainf * aclip * 10000       // distortion.

  // tube amplifiers show a shifted duty cycle which i try to emulate with
  // a delay line. the slope bit is just something goofy i thought i would add.

  temp:a delayr 0.1
  del1:a = deltapi((1 - duty * sig) / 3000 + (1 + slope * (sig - old)) / 3000)
  delayw aclip

  outall (del1 * amp) / 32768

  gsig = 0

endin
</CsInstruments>
<CsScore>
// Sine Wave
// Triangle Wave

// Distortion Tables
// Heavy Distortion
// F5 0 8192 8 -.8 336 -.76 3000 -.7 1520 .7 3000 .76 336 .8
// Slight Distortion
// f5 0 8192 8 -.8 336 -.78 800 -.7 5920 .7 800 .78 336 .8 ; Tube Distortion
// Light
// F5 0 8192 7 -.8 834 -.79 834 -.77 834 -.64 834 -.48 1520 .47 2000 .48 1336 .48
// Heavy

// Tube Amp
// Sta Dur PreGain PostGain DutyOffset SlopeShift

i 10 0 1.5 2 1 1 0

// Pluck
//  Sta Dur Amp  Fqc  Func Meth
i 2 0.0 1.6 4000 7.00 0    1
i 2 0.2 1.4 3000 7.05 .    .
i 2 0.4 1.2 2600 8.00 .    .
i 2 0.6 1.0 3000 8.05 .    .
i 2 0.8 0.8 4000 7.00 0    1
i 2 1.0 0.6 3000 7.05 .    .
i 2 1.2 0.4 2600 8.00 .    .
i 2 1.4 0.2 3000 8.05 .    .
</CsScore>
</CsoundSynthesizer>
