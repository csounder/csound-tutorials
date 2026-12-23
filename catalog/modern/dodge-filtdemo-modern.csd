<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-filtdemo-modern.csd: Recursive Filters, One after Another
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// This orc implements some of the example filters given in Dodge
// Note that the kr = sr in this orchestra.  This is necessary because none of
// the recursive filters (instrs 7, 8, and 9) will work otherwise.  RFP
instr 1                              // unmodified playback instrment for comparison
  gate:k = expseg:k(1, p3 * 0.9, 1, p3 * 0.1, 0.001)
  input:a = soundin("perotin.aif")
  outall input * gate
endin

// Non-recursive, all-zero, Finite Impulse Response (FIR) filters:

instr 2                              // 1st-ORDER LOW-PASS FILTER FROM DODGE SECOND EDITION p.201
  igain:i = (p5 != 0 ? p5 : 1)
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  input:a = soundin("perotin.aif")
  prev:a = delay1(input)             // noise signal delayed 1 sample
  signal:a = 0.5 * input + 0.5 * prev // average 2 successive inputs
  outall signal * gate
endin

instr 3                              // 1st-ORDER HIGH-PASS FILTER - DODGE SECOND EDITION p.202
  igain:i = (p5 != 0 ? p5 : 1)
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  input:a = soundin("perotin.aif")
  prev:a = delay1(input)             // noise signal delayed 1 sample
  signal:a = 0.5 * input - 0.5 * prev // difference of 2 inputs
  outall signal * gate
endin

instr 4                              // 2nd-ORDER NOTCH FILTER - DODGE SECOND EDITION p.202
  igain:i = (p5 != 0 ? p5 : 1)
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  input:a = soundin("perotin.aif")   // x(n)
  prev1:a = delay1(input)            // x(n-1)
  prev2:a = delay1(prev1)            // x(n-2)
  signal:a = 0.5 * input + 0.5 * prev2 // y(n) = .5x(n) - .5x(n-2)
  outall signal * gate
endin

instr 5                              // 2nd-ORDER BAND-PASS FILTER - DODGE SECOND EDITION p.203
  igain:i = (p5 != 0 ? p5 : 1)
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  input:a = soundin("perotin.aif")   // x(n)
  prev1:a = delay1(input)            // x(n-1)
  prev2:a = delay1(prev1)            // x(n-2)
  signal:a = 0.5 * input - 0.5 * prev2 // y(n) = .5x(n) - .5x(n-2)
  outall signal * gate
endin

instr 6                              // 2nd-ORDER ALL-ZERO BR FILTER - DODGE SECOND EDITION p.203-205
  igain:i = (p7 != 0 ? p7 : 1)
  // CALCULATE THE COEFFICIENTS FROM cf AND bw IN p5 AND p6
  i2pi:i = 6.2831853
  ibw:i = p6
  icf:i = p5
  ic2:i = exp(-i2pi * ibw / sr)
  ic1:i = (-4 * ic2 / (1 + ic2)) * cos(i2pi * icf / sr)
  scl:i = 1 + ic1 + ic2
  ia0:i = 1 / scl
  ia1:i = ic1 / scl
  ia2:i = ic2 / scl
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  input:a = soundin("perotin.aif")   // x(n)
  prev1:a = delay1(input)            // x(n-1)
  prev2:a = delay1(prev1)            // x(n-2)
  // y(n) = a0x(n) + a1x(n-1) + a2x(n-2)
  signal:a = ia0 * input + ia1 * prev1 + ia2 * prev2
  outall signal * gate
endin

// Recursive, all-pole, Infinite Impulse Response (IIR) filters:

instr 7                              // 1st-ORDER RECURSIVE FILTER - DODGE SECOND EDITION p.209-211
  igain:i = (p6 != 0 ? p6 : 1)
  // calculate the coefficients for low-pass filter from the cutoff freq (p5):
  i2pi:i = 6.2831853
  ifc:i = p5
  ic:i = 2 - cos(i2pi * ifc / sr)
  ib:i = sqrt(ic * ic - 1) - ic
  ia:i = 1 + ib
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  output:a init 0                    // init y(n-1) to 0
  input:a = soundin("perotin.aif")   // x(n)
  output = ia * input - ib * output  // y(n) = ia*x(n) - ib*y(n-1)
  outall output * gate
endin

instr 8
  igain:i = (p6 != 0 ? p6 : 1)
  // calculate the coefficients for high-pass filter from the cutoff freq (p5):
  i2pi:i = 6.2831853
  ifc:i = p5
  ic:i = 2 - cos(i2pi * ifc / sr)
  ib:i = ic - sqrt(ic * ic - 1)
  ia:i = 1 - ib
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  output:a init 0                    // init y(n-1) to 0
  input:a = soundin("perotin.aif")   // x(n)
  output = ia * input - ib * output  // y(n) = ia*x(n) - ib*y(n-1)
  outall output * gate
endin

instr 9                              // 2nd-ORDER ALL-POLE FILTER - DODGE SECOND EDITION p. 211-212
  igain:i = (p8 == 0 ? 1 : p8)
  // CALCULATE THE COEFFICIENTS FOR BAND-BASS FILTER FROM cf AND bw IN p5, p6:
  i2pi:i = 6.2831853
  icf:i = p5
  ibw:i = p6
  ib2:i = exp(-i2pi * ibw / sr)
  ib1:i = -4 * ib2 / (1 + ib2) * cos(i2pi * icf / sr)
  b1sqrd:i = ib1 * ib1
  b2sqrd:i = (1 + ib2) * (1 + ib2)
  scl1:i = (1 - ib2) * sqrt(1 - b1sqrd / (4 * ib2))
  scl2:i = sqrt((b2sqrd - b1sqrd) * ((1 - ib2) / (1 + ib2)))
  scl:i = (p7 == 1 ? scl1 : scl2)    // 1 = pitch, 2 = noise
  gate:k = expseg:k(igain, p3 * 0.9, igain, p3 * 0.1, 0.001)
  prev1:a init 0                     // init y(n-1) to 0
  prev2:a init 0                     // init y(n-2) to 0
  input:a = soundin("perotin.aif")   // x(n)
  // y(n) = a0x(n) - b1y(n-1) - b2y(n-2)
  output:a = scl * input - ib1 * prev1 - ib2 * prev2
  prev2 = prev1
  prev1 = output
  outall output * gate
endin
</CsInstruments>
<CsScore>
// Demo score for filtdemo.orc
//  The original sound
i 1 0   1.13     1  // soundin 1
// Simple moving average filter (low-pass with Fc at SR/4)
i 2 1.5 1.13 1 0
// Simple difference filter (high-pass with Fc at SR/4)
i 3 3 1.13 1 15
// Second-order notch filter (null at SR/4, flat at 0 & Nyquist)
i 4 4.5 1.13 1 .75
// Second-order band-pass filter
i 5 6 1.13 1 10
// Second-order notch with variable cf and bw
i 6 7.5 1.13 1 1000 100 1
// First-order recursive filter with lowpass characteristic (p5 = cutoff)
i 7 9 1.13 1 100 2
// First-order recursive filter with highpass characteristic (p5 = cutoff)
i 8 10.5 1.13 1 500 10
// Second-order all-pole filter (p5 = cf, p6 = bw)
i 9 12 1.13 1 300 30 1 4
f 0 14
s
//  The original sound
i 1 0   1.13     2  // soundin 2
// Simple moving average filter (low-pass with Fc at SR/4)
i 2 1.5 1.13 2 0
// Simple difference filter (high-pass with Fc at SR/4)
i 3 3 1.13 2 7
// Second-order notch filter (null at SR/4, flat at 0 & Nyquist)
i 4 4.5 1.13 2 0
// Second-order band-pass filter
i 5 6 1.13 2 5
// Second-order notch with variable cf and bw
i 6 7.5 1.13 2 1000 100 .5
// First-order recursive filter with lowpass characteristic (p5 = cutoff)
i 7 9 1.13 2 100 3
// First-order recursive filter with highpass characteristic (p5 = cutoff)
i 8 10.5 1.13 2 500 10
// Second-order all-pole filter (p5 = cf, p6 = bw)
i 9 12 1.13 2 500 50 1 2
f 0 14
s
//  The original sound
i 1 0   1.13     3  // soundin 3
// Simple moving average filter (low-pass with Fc at SR/4)
i 2 1.5 1.13 3 0
// Simple difference filter (high-pass with Fc at SR/4)
i 3 3 1.13 3 1
// Second-order notch filter (null at SR/4, flat at 0 & Nyquist)
i 4 4.5 1.13 3 1
// Second-order band-pass filter
i 5 6 1.13 3 1
// Second-order notch with variable cf and bw
i 6 7.5 1.13 3 1000 100 .025
// First-order recursive filter with lowpass characteristic (p5 = cutoff)
i 7 9 1.13 3 100 5
// First-order recursive filter with highpass characteristic (p5 = cutoff)
i 8 10.5 1.13 3 500 3
// Second-order all-pole filter (p5 = cf, p6 = bw)
i 9 12 1.13 3 500 100 2 .75
e
</CsScore>
</CsoundSynthesizer>
