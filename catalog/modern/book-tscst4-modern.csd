<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst4-modern.csd: Spectrum That Breathes
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab11@global:i = ftgen(11, 0, 1024, 9, 0.5, 1, 55, 1.3, 2.3, 40, 2.6, 1.32, 35, 3.45, 3, 20)  // AMPLITUDE
Tab12@global:i = ftgen(12, 0, 1024, 9, 1, 1, 90, 1.3, 2.3, 84, 1.6, 1.32, 75, 2.45, 3, 60)  // FREQUENCY
Tab21@global:i = ftgen(21, 0, 1024, 9, 0.7, 3, 66, 1.63, 2.2, 37, 3.36, 4.32, 16, 1.45, 3, 12)  // AMPLITUDE
Tab22@global:i = ftgen(22, 0, 1024, 9, 1, 1, 10, 2.6, 1.13, 84, .8, 2.46, 75, 4.9, 1.5, 60)  // FREQUENCY
Tab31@global:i = ftgen(31, 0, 1024, 9, 2.1, 1, 22, 4.18, 6.6, 111, 1.12, 1.1, 5, 5.15, 9, 36)  // AMPLITUDE
Tab32@global:i = ftgen(32, 0, 1024, 9, 1, 1, 79, 2.6, 1.13, 84, .8, 2.46, 75, 4.9, 1.5, 60)  // FREQUENCY
Tab41@global:i = ftgen(41, 0, 1024, 9, 6.62, 2.5, 44, 7.1, 2.2, 48, 2.89, 3.5, 1)  // AMPLITUDE
Tab42@global:i = ftgen(42, 0, 1024, 9, 0.2, 1.6, 179, 2.55, 1.2, 4, .16, 4.12, 123)  // FREQUENCY
Tab51@global:i = ftgen(51, 0, 1024, 9, 8.4, 0.25, 188, 1.02, 9.9, 8, 4.48, 4.4, 100, 1.37, 2.25, 90)  // AMPLITUDE
Tab52@global:i = ftgen(52, 0, 1024, 9, 0.25, 4, 79, 5.4, .42, 184, .8, 9.12, 57, 1.24, 6, 6)  // FREQUENCY
Tab61@global:i = ftgen(61, 0, 1024, 9, 1.62, .25, 8, 5.1, 9.9, 180, .89, 4.4, 1, 3, 2.4, 30, 6.85, 2.25, 270)  // AMPLITUDE
Tab62@global:i = ftgen(62, 0, 1024, 9, 1.25, 4, 79, 2.55, 2.1, 48, .16, 9.12, 37, 2.4, 3, 7, 5.96, 6, 160)  // FREQUENCY
Tab71@global:i = ftgen(71, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab72@global:i = ftgen(72, 0, 1024, 10, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1)
Tab73@global:i = ftgen(73, 0, 1024, 9, 1.5, 0.8, 180, 2.4, 0.78, 170, 3.5, 0.8, 160, 4.6, 0.65, 140)
Tab74@global:i = ftgen(74, 0, 1024, 9, 1.3, 0.5, 170, 3.34, 0.6, 190, 4.7, 0.7, 140, 5.33, 0.35, 200)

// TSCST4.orc  dynamic spectrum instrument
// (c) Rajmil Fischman, 1997

instr 4
  // ; parameter list
  // p4         : overall amplitude
  // p5         : reference frequency (fundamental if spectrum is harmonic)
  // p6         : attack
  // p7         : decay
  // p8         : maximum amplitude deviation (% of each component amplitude)
  // p9         : maximum frequency deviation (% of each component frequency)
  // p10,p14,p18,p22,p26,p30     : relative amplitudes of components
  // p11,p15,p19,p23,p27,p31     : relative frequencies of components
  // p12,p16,p20,p24,p28,p32     : function for amplitude fluctuation of each component
  // p13,p17,p21,p25,p29,p33     : function for frequency fluctuation of each component
  // p34         : pan function
  // ; initialization block
  dur:i = p3                                 // duration
  amp:i = p4                                 // overall amplitude
  freq:i = p5                                // reference frequency
  att:i = p6                                 // attack
  dec:i = p7                                 // decay
  maxaf:i = p8 / 100.00                      // maximum amplitude fluctuation
  maxff:i = p9 / 100.00                      // maximum frequency fluctuation
  sr2:i = sqrt(2.0)                          // square root of 2
  sr2b2:i = sr2 / 2.0                        // half of square root of 2
  maxpan:i = 2                               // maximum pan
  panfunc:i = p34                            // pan function table
  env:k = linen:k(amp, att, dur, dec)        // overall envelope
  // ; panning
  kpan:k = oscil1(0, maxpan, dur, panfunc)   // panning trajectory
  if kpan < -1 kgoto beyondl                 // check for pan beyond left speaker
  if kpan > 1 kgoto beyondr                  // check for pan beyond right speaker
  // ; pan between speakers
  temp:k = sqrt(1 + kpan * kpan)
  pleft:k = sr2b2 * (1 - kpan) / temp
  pright:k = sr2b2 * (1 + kpan) / temp
  kgoto donepan
beyondl:                                     // pan beyond left speaker
  pleft = 2.0 / (1 + kpan * kpan)
  pright = 0
  kgoto donepan
beyondr:                                     // pan beyond right speaker
  pleft = 0
  pright = 2.0 / (1 + kpan * kpan)
donepan:
  // ; first component
  ramp1:i = p10                              // relative amplitude
  maxaf1:i = ramp1 * maxaf                   // maximum amplitude fluctuation
  afunc1:i = p12                             // amplitude fluctuation function
  freq1:i = p11 * freq                       // frequency
  maxff1:i = freq1 * maxff                   // maximum frequency fluctuation
  ffunc1:i = p13                             // frequency fluctuation function
  ampf1:k = oscil1(0, maxaf1, dur, afunc1)   // amplitude control
  freqf1:k = oscil1(0, maxff1, dur, ffunc1)  // frequency control
  a1:a = oscili:a(ramp1 + ampf1, freq1 + freqf1, 1) // oscillator
  // ; second component
  ramp2:i = p14                              // relative amplitude
  maxaf2:i = ramp2 * maxaf                   // maximum amplitude fluctuation
  afunc2:i = p16                             // amplitude fluctuation function
  freq2:i = p15 * freq                       // frequency
  maxff2:i = freq2 * maxff                   // maximum frequency fluctuation
  ffunc2:i = p17                             // frequency fluctuation function
  ampf2:k = oscil1(0, maxaf2, dur, afunc2)   // amplitude control
  freqf2:k = oscil1(0, maxff2, dur, ffunc2)  // frequency control
  a2:a = oscili:a(ramp2 + ampf2, freq2 + freqf2, 1) // oscillator
  // ; third component
  ramp3:i = p18                              // relative amplitude
  maxaf3:i = ramp3 * maxaf                   // maximum amplitude fluctuation
  afunc3:i = p20                             // amplitude fluctuation function
  freq3:i = p19 * freq                       // frequency
  maxff3:i = freq3 * maxff                   // maximum frequency fluctuation
  ffunc3:i = p21                             // frequency fluctuation function
  ampf3:k = oscil1(0, maxaf3, dur, afunc3)   // amplitude control
  freqf3:k = oscil1(0, maxff3, dur, ffunc3)  // frequency control
  a3:a = oscili:a(ramp3 + ampf3, freq3 + freqf3, 1) // oscillator
  // ; fourth component
  ramp4:i = p22                              // relative amplitude
  maxaf4:i = ramp4 * maxaf                   // maximum amplitude fluctuation
  afunc4:i = p24                             // amplitude fluctuation function
  freq4:i = p23 * freq                       // frequency
  maxff4:i = freq4 * maxff                   // maximum frequency fluctuation
  ffunc4:i = p25                             // frequency fluctuation function
  ampf4:k = oscil1(0, maxaf4, dur, afunc4)   // amplitude control
  freqf4:k = oscil1(0, maxff4, dur, ffunc4)  // frequency control
  a4:a = oscili:a(ramp4 + ampf4, freq4 + freqf4, 1) // oscillator
  // ; fifth component
  ramp5:i = p26                              // relative amplitude
  maxaf5:i = ramp5 * maxaf                   // maximum amplitude fluctuation
  afunc5:i = p28                             // amplitude fluctuation function
  freq5:i = p27 * freq                       // frequency
  maxff5:i = freq5 * maxff                   // maximum frequency fluctuation
  ffunc5:i = p29                             // frequency fluctuation function
  ampf5:k = oscil1(0, maxaf5, dur, afunc5)   // amplitude control
  freqf5:k = oscil1(0, maxff5, dur, ffunc5)  // frequency control
  a5:a = oscili:a(ramp5 + ampf5, freq5 + freqf5, 1) // oscillator
  // ; sixth component
  ramp6:i = p30                              // relative amplitude
  maxaf6:i = ramp6 * maxaf                   // maximum amplitude fluctuation
  afunc6:i = p32                             // amplitude fluctuation function
  freq6:i = p31 * freq                       // frequency
  maxff6:i = freq6 * maxff                   // maximum frequency fluctuation
  ffunc6:i = p33                             // frequency fluctuation function
  ampf6:k = oscil1(0, maxaf6, dur, afunc6)   // amplitude control
  freqf6:k = oscil1(0, maxff6, dur, ffunc6)  // frequency control
  a6:a = oscili:a(ramp6 + ampf6, freq6 + freqf6, 1) // oscillator
  // ; mix
  ampsum:i = ramp1 + ramp2 + ramp3 + ramp4 + ramp5 + ramp6 // maximum amplitude
  aout:a = env * (a1 + a2 + a3 + a4 + a5 + a6) / (ampsum) // balanced mix
  outs pleft * aout, pright * aout           // output
endin
</CsInstruments>
<CsScore>
//  TSCST4.SCO  PRODUCES DYNAMIC SPECTRUM
// (c) Rajmil Fischman, 1997
// SINEWAVE

// FIRST COMPONENT
// SECOND COMPONENT
// THIRD COMPONENT
// FOURTH COMPONENT
// FIFTH COMPONENT
// SIXTH COMPONENT
// PANNING FUNCTIONS
//        p3    p4     p5   p6   p7    p8    p9    p10..  p11..  p12..  p13..  p34
//                                                 p30    p31    p32    p33
//   stt  dur   amp    ref  att  dec   max   max   rel    rel    amp    freq   pan
//                     freq            amp   freq  amp    freq   func   func   func
//                                     fluc  fluc
i 4 0     5    .214  100  1    1.5  20 5  1    1 11 12 0.86 2.01 21 22 0.77 3.02 31 32 0.68 4.03 41
    42 0.59 5.04 51 52 0.5  6.05 61 62 11
i 4 2     7    .336  107  2    1.5  20 10 0.05 1 12 11 0.68 1.35 22 21 0.79 1.78 32 31 0.67 2.13 42
    41 0.59 2.55 52 51 0.82 3.23 62 61 74
i 4 5     7    .336  222  2    1.5  20 10 0.7  1 12 11 0.68 1.35 22 21 0.79 1.78 32 31 0.67 2.13 42
    41 0.59 2.55 52 51 0.82 3.23 62 61 22
i 4 5.59  4.35 .122  4316 1.5  2    30 8  0.8  1 12 11 0.7  1.35 61 62 0.6  1.78 52 52 0.5  1.13 22
    22 0.55 1.55 41 42 0.76 1.23 32 31 73
i 4 5.6   10.3 .336  62   3.5  3    20 10 0.97 1 12 11 0.79 1.23 32 31 0.68 1.34 22 21 0.59 2.45 52
    51 0.67 2.63 42 41 0.82 3.76 62 61 71
i 4 6.1   3.25 .0916 5555 1.5  1.5  30 8  0.8  1 32 21 0.7  1.35 42 51 0.6  1.78 12 61 0.5  1.13 62
    11 0.55 1.55 51 42 0.76 1.23 22 31 41
i 4 6.5   1.3  .366  250  1    0.05 20 5  0.8  1 62 61 0.7  2.35 52 51 0.6  3.78 42 41 0.5  4.13 32
    31 0.55 5.55 22 21 0.76 6.23 12 11 71
i 4 7.2   0.95 .366  324  0.6  0.05 30 8  0.8  1 22 21 0.7  2.35 52 51 0.6  3.78 62 61 0.5  4.13 11
    12 0.55 5.55 41 42 0.76 6.23 31 32 72
i 4 7.5   8    .0763 1000 2.5  3.5  15 2  1    1 11 12 0.86 2.01 21 22 0.77 3.02 31 32 0.68 4.03 41
    42 0.59 5.04 51 52 0.5  6.05 61 62 73
i 4 7.65  8    .0763 993  1.5  3.5  15 2  1    1 12 11 0.86 2.01 21 22 0.77 3.02 32 31 0.68 4.03 41
    42 0.59 5.04 52 51 0.5  6.05 61 62 11
i 4 9.35  0.6  .214  850  0.05 0.15 20 5  0.8  1 22 11 0.7  2.35 32 61 0.6  3.78 52 51 0.5  4.13 42
    21 0.55 5.55 62 41 0.76 6.23 12 31 74
i 4 9.55  6    .275  666  0.15 3    20 5  0.8  1 51 32 0.7  2.35 31 12 0.6  3.78 41 42 0.5  4.13 11
    22 0.55 5.55 61 62 0.76 6.23 21 32 72
i 4 10.66 1.45 .0916 6200 1.2  0.05 30 8  0.8  1 22 21 0.7  1.35 52 51 0.6  1.78 62 61 0.5  1.13 12
    11 0.55 1.55 41 42 0.76 1.23 32 31 73
i 4 11.87 1.5  .183  1050 0.1  1.05 30 8  0.8  1 22 21 0.7  1.35 52 51 0.6  1.78 62 61 0.5  1.13 12
    11 0.55 1.55 41 42 0.76 1.23 32 31 74
i 4 12    3.85 .153  7733 0.05 2.05 30 8  0.8  1 22 21 0.7  1.35 52 51 0.6  1.78 62 61 0.5  1.13 12
    11 0.55 1.55 41 42 0.76 1.23 32 31 72
i 4 12.05 4.75 .0916 9987 1    2    30 8  0.8  1 22 21 0.7  1.35 52 51 0.6  1.78 62 61 0.5  1.13 12
    11 0.55 1.55 41 42 0.76 1.23 32 31 41
e
</CsScore>
</CsoundSynthesizer>
