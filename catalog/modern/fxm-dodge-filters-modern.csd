<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-dodge-filters-modern.csd: The Filters of Dodge's Book
// Russell Pinkston. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// FILTDEMO Filter Demo Orchestra - from Dodge "Computer Music"
// Coded by Russell Pinkston, Director
// University of Texas at Austin Computer Music Studio
// NOTE:   To work correctly, the Recursive Filter Instruments
// (i7, i8 and i9) require kr = sr in this orchestra.

instr 1                              // playback instrument...
  igain:i = p4                       // ...unmodified...
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  axn:a = diskin:a("dl_break1.aif")  // ; ...for comparison
  // axn     rand    10000     ; ...FOR COMPARISON
  outall (axn * gate) * 0.85
endin

// Non-Recursive, All-Zero, Finite Impulse Response (FIR) Filters

instr 2                              // first-order low-pass
  igain:i = p4
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  axn:a = diskin:a("dl_break1.aif")
  // axn     rand    10000     ; ...FOR COMPARISON
  xnminus1:a = delay1(axn)           // signal delayed 1 sample
  ayn:a = (0.5 * axn) + (0.5 * xnminus1) // average 2 successive inputs
  outall (ayn * gate) * 0.85
endin

instr 3                              // first-order high-pass
  igain:i = p4
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  axn:a = diskin:a("dl_break1.aif")
  // axn     rand    10000     ; ...FOR COMPARISON
  xnminus1:a = delay1(axn)           // signal delayed 1 sample
  ayn:a = (0.5 * axn) - (0.5 * xnminus1) // difference of 2 inputs
  outall (ayn * gate) * 0.85
endin

instr 4                              // second-order notch
  igain:i = p4
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  axn:a = diskin:a("dl_break1.aif")  // ; x(n)
  // axn     rand    10000     ; ...FOR COMPARISON
  xnminus1:a = delay1(axn)           // x(n - 1)
  xnminus2:a = delay1(xnminus1)      // x(n - 2)
  ayn:a = (0.5 * axn) + (0.5 * xnminus2) // y(n) = .5x(n) + .5x(n - 2)
  outall (ayn * gate) * 0.85
endin

instr 5                              // second-order band-pass
  igain:i = p4
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  axn:a = diskin:a("dl_break1.aif")  // x(n)
  // axn     rand    10000     ; ...FOR COMPARISON
  xnminus1:a = delay1(axn)           // x(n - 1)
  xnminus2:a = delay1(xnminus1)      // x(n - 2)
  ayn:a = (0.5 * axn) - (0.5 * xnminus2) // y(n) = .5x(n) - .5x(n - 2)
  outall (ayn * gate) * 0.85
endin

instr 6                              // second-order all-zero band-reject
  igain:i = p4                       // page 206 figure, page 205 formula
  i2pi:i = 6.2831853
  ibw:i = p6                         // calculate coefficients...
  icf:i = p5                         // ...from center frq (p5)...
  ic2:i = exp(-i2pi * ibw / sr)      // ...and bandwidth (p6)
  ic1:i = (-4 * ic2 / (1 + ic2)) * cos(i2pi * icf / sr)
  iD:i = 1 + ic1 + ic2               // D is the scaler
  ia0:i = 1 / iD
  ia1:i = ic1 / iD
  ia2:i = ic2 / iD
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  axn:a = diskin:a("dl_break1.aif")  // ; x(n)
  // axn     rand    10000     ; ...FOR COMPARISON
  xnminus1:a = delay1(axn)           // x(n - 1)
  xnminus2:a = delay1(xnminus1)      // x(n - 2)

  // y(n)    =         a0x(n)   + a1x(n - 1) + a2x(n - 2)

  ayn:a = (ia0 * axn) + (ia1 * xnminus1) + (ia2 * xnminus2)
  outall (ayn * gate) * 0.85
endin

// Recursive, All-Pole, Infinite Impulse Response (IIR) Filters
instr 7                              // first-order recursive
  igain:i = p4                       // low-pass filter
  i2pi:i = 6.2831853                 // page 211 figure, p210 formula
  ifc:i = p5                         // calculate coefficients...
  ic:i = 2 - cos(i2pi * ifc / sr)    // ...for low-pass filter...
  ib:i = sqrt(ic * ic - 1) - ic      // ...from cutoff frq (p5)
  ia:i = 1 + ib
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  ynminus1:a init 0                  // init y(n - 1) to 0
  axn:a = diskin:a("dl_break1.aif")  // ; x(n)
  // y(n)    =         ia*x(n)   - ib*y(n - 1)
  ayn:a = (ia * axn) - (ib * ynminus1)
  ynminus1 = ayn
  outall (ayn * gate) * 0.85
endin

instr 8                              // first-order recursive
  igain:i = p4                       // high-pass filter
  i2pi:i = 6.2831853                 // page 210 formula - figure p209
  ifc:i = p5                         // calculate coefficients...
  ic:i = 2 + cos(i2pi * ifc / sr)    // ...for high-pass filter...
  ib:i = ic - sqrt(ic * ic - 1)      // ...from cutoff frq (p5)
  ia:i = 1 - ib
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  ynminus1:a init 0                  // init y(n - 1) to 0
  axn:a = soundin("dl_break1.aif", 0, 4) // x(n)
  // y(n)    =         ia*x(n)   - ib*y(n - 1)
  ayn:a = (ia * axn) - (ib * ynminus1)
  ynminus1 = ayn
  outall (ayn * gate) * 0.85
endin

instr 9                              // second-order all-pole
  igain:i = (p4 == 0 ? 1 : p8)       // band-pass filter
  i2pi:i = 6.2831853                 // Formula p.211 Figure page 213
  icf:i = p5                         // calculate coefficients...
  ibw:i = p6                         // ... for band-pass filter...
  ib2:i = exp(-i2pi * ibw / sr)      // ... from center frq(p5)
  ib1:i = -4 * ib2 / (1 + ib2) * cos(i2pi * icf / sr)
  b1sqrd:i = ib1 * ib1               // ... and bandwidth (p6)
  b2sqrd:i = (1 + ib2) * (1 + ib2)
  scl1:i = (1 - ib2) * sqrt(1 - b1sqrd / (4 * ib2))
  scl2:i = sqrt((b2sqrd - b1sqrd) * ((1 - ib2) / (1 + ib2)))
  scl:i = (p7 == 1 ? scl1 : scl2)    // 1 = pitch, 2 = noise
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  prev1:a init 0                     // init y(n - 1) to 0
  prev2:a init 0                     // init y(n - 2) to 0
  input:a = diskin:a("dl_break1.aif")
  // y(n)    =         a0x(n)   - b1y(n - 1) - b2y(n - 2)
  output:a = (scl * input) - (ib1 * prev1) - (ib2 * prev2)
  prev2 = prev1
  prev1 = output
  outall (output * gate) * 0.85
endin
</CsInstruments>
<CsScore>
// FILTERDEMO Score for Filter Demo Orchestra by Russell Pinkston

//  the original sound
i 1 0   2.15     1
s
//  first order lowpass
i 2 0     2.15  1
s
//  first order hipass
i 3 0     2.15  1
s
//  second order notch
i 4 0      2.15  1
s
//  second order bandpass
i 5 0      2.15  1
e

//  the original sound
i 1 0   2.15     1
s

s
//  second order notch p5(cf) p6(bw)
i 6 0      2.15  1     6300   2000
i 6 +      .     1     7500   1000
i 6 +      .     1     4200   600
i 6 +      .     1     2500   500
i 6 +      .     1     1500   400
i 6 +      .     .4    800    200
i 6 +      .     .4    500    100
e

//  the original sound
i 1 0   2.15     1
s

s
//first order recursive lowpass p5(cf)
i 7     0     2         1       5000
i 7     +     .         1       2000
i 7     +     .         1       1000
i 7     +     .         1       500
i 7     +     .         1       100
s

s
//  the original sound
i 1 0   2.15     1
s

s
//first order recursive hipass p5(cf)
i 8     0     2         1      18000
i 8     +     .         1      15000
i 8     +     .         1      10000
i 8     +     .         1      5000
i 8     +     .         1      500
s

s
//  the original sound
i 1 0   2.15     1
s

s
i 7 0 .5 1 1000 2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 >    2
i 7 + .  1 10   2
s

s
//  the original sound
i 1 0   2.15     1
s

s
i 8 0 .5 1 10    2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 >     2
i 8 + .  1 20000 2
e

//  the original sound
i 1 0   2.15     1
s

s
// Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth, p7 = scaling for pitch)
i 9 0 2.15 0 1000 200 1 1
s

s
// Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth), p7= scaling for noise)
i 9 0 2.15 1 1000 200 2 .5
s

s
// Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth, p7 = scaling for pitch)
i 9 0 .5 0 200  20  1 1
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . 5000 100 . .
s

s
//  The original sound
i 1 0   2.15     1
s

s
// Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth), p7= scaling for noise)
i 9 0 .5 1 200  20  2 .4
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . >    >   . .
i 9 + .  . 5000 100 . .
e

//  the original sound
i 1 0   2.15     1
s

s
t 0 320
// Second-Order All-Pole Filter (p5 = center freq, p6 = bandwidth, p7 = scaling for pitch)
i 9 0 .5 1 200   20  2 1.5
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . ~     ~   . .
i 9 + .  . 10000 100 . .
e
</CsScore>
</CsoundSynthesizer>
