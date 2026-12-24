<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-mikelruttamoog-modern.csd: Moog Filter by Runge-Kutta
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// orchestra
// Runge-Kutta Mass Spring Stimulated by an oscillator
// Coded by Hans Mikelson April, 2000

// Runge-Kutta Implementation of Moog VCF
instr 6
  setksmps 1

  dur:i = p3                                  // Duration
  amp:i = p4                                  // Amplitude
  ifco:i = p5                                 // Spring/Mass constant
  iq:i = p6                                   // Damping factor
  ih:i = p7                                   // Diff eq step size
  panl:i = sqrt(p8)                           // Pan left
  panr:i = sqrt(1 - p8)                       // Pan right
  fqc:i = cpspch(p9)                          // Pitch to frequency

  dclck:k = linseg:k(0, 0.02, 1, dur - 0.04, 1, 0.02, 0) // Declick envelope
  kfco:k = expseg:k(ifco, dur, ifco * 0.1)
  kq:k = iq * kfco^1.2 * 0.1
  kfc:k = kfco / 8 / sr * 44100

  ay:a init 0
  ay1:a init 0
  ay2:a init 0
  ay3:a init 0                                // No history to start with
  ax:a = vco(1, fqc, 2, 1, 1, 1)              // Square wave

  // R-K Section 1
  fdbk:a = kq * tanh(ay)
  k11:a = ih * ((ax - ay1) * kfc - fdbk)
  k21:a = ih * ((ax - (ay1 + 0.5 * k11)) * kfc - fdbk)
  k31:a = ih * ((ax - (ay1 + 0.5 * k21)) * kfc - fdbk)
  k41:a = ih * ((ax - (ay1 + k31)) * kfc - fdbk)
  ay1 = ay1 + (k11 + 2 * k21 + 2 * k31 + k41) / 6

  // R-K Section 2
  k12:a = ih * ((ay1 - ay2) * kfc)
  k22:a = ih * ((ay1 - (ay2 + 0.5 * k12)) * kfc)
  k32:a = ih * ((ay1 - (ay2 + 0.5 * k22)) * kfc)
  k42:a = ih * ((ay1 - (ay2 + k32)) * kfc)
  ay2 = ay2 + (k12 + 2 * k22 + 2 * k32 + k42) / 6

  // R-K Section 3
  k13:a = ih * ((ay2 - ay3) * kfc)
  k23:a = ih * ((ay2 - (ay3 + 0.5 * k13)) * kfc)
  k33:a = ih * ((ay2 - (ay3 + 0.5 * k23)) * kfc)
  k43:a = ih * ((ay2 - (ay3 + k33)) * kfc)
  ay3 = ay3 + (k13 + 2 * k23 + 2 * k33 + k43) / 6

  // R-K Section 4
  k14:a = ih * ((ay3 - ay) * kfc)
  k24:a = ih * ((ay3 - (ay + 0.5 * k14)) * kfc)
  k34:a = ih * ((ay3 - (ay + 0.5 * k24)) * kfc)
  k44:a = ih * ((ay3 - (ay + k34)) * kfc)
  ay = ay + (k14 + 2 * k24 + 2 * k34 + k44) / 6

  aout:a = ay * amp * dclck * 1.5 / (1 + iq)  // Apply amp envelope and declick

  outs (aout * panl) / 32768, (aout * panr) / 32768 // Output the sound

endin

// Runge-Kutta Modified Moog VCF to only oscillate positive
instr 7
  setksmps 1

  dur:i = p3                                  // Duration
  amp:i = p4                                  // Amplitude
  ifco:i = p5                                 // Spring/Mass constant
  iq:i = p6                                   // Damping factor
  ih:i = p7                                   // Diff eq step size
  panl:i = sqrt(p8)                           // Pan left
  panr:i = sqrt(1 - p8)                       // Pan right
  fqc:i = cpspch(p9)                          // Pitch to frequency

  dclck:k = linseg:k(0, 0.02, 1, dur - 0.04, 1, 0.02, 0) // Declick envelope
  kfco:k = expseg:k(ifco, dur, ifco * 0.1)
  kq:k = iq * kfco^1.2 * 0.1
  kfc:k = kfco / 8 / sr * 44100

  ay:a init 0
  ay1:a init 0
  ay2:a init 0
  ay3:a init 0                                // No history to start with
  ax:a = vco(1, fqc, 2, 1, 1, 1)              // Square wave

  // R-K Section 1
  fdbk:a = kq * ay / (1 + exp(-ay * 3))       // Only oscillate in
  // one direction
  k11:a = ih * ((ax - ay1) * kfc - fdbk)
  k21:a = ih * ((ax - (ay1 + 0.5 * k11)) * kfc - fdbk)
  k31:a = ih * ((ax - (ay1 + 0.5 * k21)) * kfc - fdbk)
  k41:a = ih * ((ax - (ay1 + k31)) * kfc - fdbk)
  ay1 = ay1 + (k11 + 2 * k21 + 2 * k31 + k41) / 6

  // R-K Section 2
  k12:a = ih * ((ay1 - ay2) * kfc)
  k22:a = ih * ((ay1 - (ay2 + 0.5 * k12)) * kfc)
  k32:a = ih * ((ay1 - (ay2 + 0.5 * k22)) * kfc)
  k42:a = ih * ((ay1 - (ay2 + k32)) * kfc)
  ay2 = ay2 + (k12 + 2 * k22 + 2 * k32 + k42) / 6

  // R-K Section 3
  k13:a = ih * ((ay2 - ay3) * kfc)
  k23:a = ih * ((ay2 - (ay3 + 0.5 * k13)) * kfc)
  k33:a = ih * ((ay2 - (ay3 + 0.5 * k23)) * kfc)
  k43:a = ih * ((ay2 - (ay3 + k33)) * kfc)
  ay3 = ay3 + (k13 + 2 * k23 + 2 * k33 + k43) / 6

  // R-K Section 4
  k14:a = ih * ((ay3 - ay) * kfc)
  k24:a = ih * ((ay3 - (ay + 0.5 * k14)) * kfc)
  k34:a = ih * ((ay3 - (ay + 0.5 * k24)) * kfc)
  k44:a = ih * ((ay3 - (ay + k34)) * kfc)
  ay = ay + (k14 + 2 * k24 + 2 * k34 + k44) / 6

  aout:a = ay * amp * dclck * 1.5             // Apply amp envelope and declick

  outs (aout * panl) / 32768, (aout * panr) / 32768 // Output the sound

endin
</CsInstruments>
<CsScore>
// SCORE

// Runge-Kutta Implementation of Moog VCF
//  Sta   Dur Amp   Fco  Q h    Pan Pitch
i 6 0.000 .5  30000 1000 1 .001 .5  6.00
i . +     .   .     2000 . .    .   .
i . .     .   .     4000 . .    .   .
i . .     .   .     8000 . .    .   .
i . .     .   .     1000 2 .    .   .
i . .     .   .     2000 . .    .   .
i . .     .   .     4000 . .    .   .
i . .     .   .     8000 . .    .   .
s
//  Sta   Dur Amp   Fco  Q h    Pan Pitch
i 7 0.000 .5  30000 1000 1 .001 .5  6.00
i . +     .   .     2000 . .    .   .
i . .     .   .     4000 . .    .   .
i . .     .   .     8000 . .    .   .
i . .     .   .     1000 2 .    .   .
i . .     .   .     2000 . .    .   .
i . .     .   .     4000 . .    .   .
i . .     .   .     8000 . .    .   .
</CsScore>
</CsoundSynthesizer>
