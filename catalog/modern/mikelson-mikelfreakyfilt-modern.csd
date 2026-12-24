<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-mikelfreakyfilt-modern.csd: Freaky Filter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 1, 1024, 1)  // Constant

// orchestra
// Runge-Kutta Filters
// Coded by Hans Mikelson June, 2000
zakinit 50, 50

// Envelope (Knob twisting simulation)
instr 1
  setksmps 1
  dur:i = p3                                      // Duration
  amp:i = p4                                      // Amplitude
  lps:i = p5                                      // Loops
  ofst:i = p6                                     // Offset
  tabl:i = p7                                     // Table
  ioutch:i = p8                                   // Output channel
  phase:i = p9                                    // Phase

  kout:k = oscili:k(amp, lps / dur, tabl, phase)  // Create the envelope
  zkw kout + ofst, ioutch                         // Send out to the zak channel
endin

// Runge-Kutta Freaky Filter
instr 7
  setksmps 1

  dur:i = p3                                      // Duration
  amp:i = p4                                      // Amplitude
  fco2:k = zkr(p5)                                // Filter cutoff
  kq1:k = zkr(p6)                                 // Q
  ih:i = 0.001                                    // Diff eq step size
  panl:i = sqrt(p8)                               // Pan left
  panr:i = sqrt(1 - p8)                           // Pan right
  fqc:i = cpspch(p9)                              // Pitch to frequency
  kpb:k = zkr(p10)                                // Pentic bounce frequency
  kpa:k = zkr(p11)                                // Pentic bounce amount
  asym:k = zkr(p12)                               // Q assymmetry amount
  asep:k = zkr(p13)                               // Q asymmetry separation

  dclck:k = linseg:k(0, 0.02, 1, dur - 0.04, 1, 0.02, 0) // Declick envelope
  fco1:k = expseg:k(1, dur, 0.1)
  fco:k = fco1 * fco2
  kq:k = kq1 * fco^1.2 * 0.1
  kfc:k = fco / 8 / sr * 44100

  ay:a init 0
  ay1:a init 0
  ay2:a init 0
  ay3:a init 0
  axs:a init 0
  vxs:a init 0
  ax:a = vco(1, fqc, 2, 1, 1, 1)                  // Square wave

  // R-K Section 1
  fdbk:a = kq * ay / (1 + exp(-ay * 3 * asep) * asym) // Only oscillate in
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

  // Pentic bounce equation
  ax3:a = -0.1 * ay * kpb
  axs:a = (ax3 * ax3 * ax3 * ax3 * ax3 + ay2) * 1000 * kpa // Update acceleration

  // R-K Section 3
  k13:a = ih * ((ay2 - ay3) * kfc + axs)
  k23:a = ih * ((ay2 - (ay3 + 0.5 * k13)) * kfc + axs)
  k33:a = ih * ((ay2 - (ay3 + 0.5 * k23)) * kfc + axs)
  k43:a = ih * ((ay2 - (ay3 + k33)) * kfc + axs)
  ay3 = ay3 + (k13 + 2 * k23 + 2 * k33 + k43) / 6

  // R-K Section 4
  k14:a = ih * ((ay3 - ay) * kfc)
  k24:a = ih * ((ay3 - (ay + 0.5 * k14)) * kfc)
  k34:a = ih * ((ay3 - (ay + 0.5 * k24)) * kfc)
  k44:a = ih * ((ay3 - (ay + k34)) * kfc)
  ay = ay + (k14 + 2 * k24 + 2 * k34 + k44) / 6

  aout:a = ay * amp * dclck * 0.07                // Apply amp envelope and declick

  outs (aout * panl) / 32768, (aout * panr) / 32768 // Output the sound

endin
</CsInstruments>
<CsScore>
// SCORE

// Envelope
//  Sta Dur  Amp  Loops Offset Table OutCh Phase
i 1 0   10.7 4000 1     6000   1     1     .75  // Fco
i 1 0   .    1    .5    1.01   1     2     .  // Q
i 1 0   .    .2   .6    1      1     3     .  // Bounce Fqc
i 1 0   .    .2   .7    1      1     4     .  // Bounce Amp
i 1 0   .    .8   .8    1      1     5     .  // Assym Amt
i 1 0   .    .5   .9    1      1     6     .  // Assym Sep

// Filter Number 7
// Penta-Bounce Assymetry
//  Sta   Dur Amp   Fco Q h    Pan Pitch Fqc Amp Amt Sep
i 7 0.000 .2  30000 1   2 .001 .5  5.00  3   4   5   6
i . +     .   .     .   . .    .   5.03  .   .   .   .
i . .     .   .     .   . .    .   7.00  .   .   .   .
i . .     .1  .     .   . .    .   5.07  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   6.02  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .2  .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   6.00  .   .   .   .
i . .     .   .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .1  .     .   . .    .   7.02  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   7.00  .   .   .   .
i . .     .1  .     .   . .    .   5.07  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   6.02  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .2  .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   6.00  .   .   .   .
i . .     .   .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .1  .     .   . .    .   7.02  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   7.00  .   .   .   .
i . .     .1  .     .   . .    .   5.07  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   6.02  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .2  .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   6.00  .   .   .   .
i . .     .   .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .1  .     .   . .    .   7.02  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   7.00  .   .   .   .
i . .     .1  .     .   . .    .   5.07  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   6.02  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .2  .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   6.00  .   .   .   .
i . .     .   .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   7.02  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .1  .     .   . .    .   7.00  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .   .     .   . .    .   7.00  .   .   .   .
i . .     .1  .     .   . .    .   5.07  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
i . .     .   .     .   . .    .   6.02  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .2  .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   6.01  .   .   .   .
i . .     .   .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   7.06  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .1  .     .   . .    .   7.02  .   .   .   .
i . .     .   .     .   . .    .   5.06  .   .   .   .
i . .     .   .     .   . .    .   7.00  .   .   .   .
i . .     .1  .     .   . .    .   5.01  .   .   .   .
i . .     .   .     .   . .    .   5.06  .   .   .   .
i . .     .   .     .   . .    .   6.02  .   .   .   .
i . .     .   .     .   . .    .   5.03  .   .   .   .
i . .     .2  .     .   . .    .   7.05  .   .   .   .
i . .     .   .     .   . .    .   6.00  .   .   .   .
i . .     .   .     .   . .    .   5.05  .   .   .   .
i . .     .   .     .   . .    .   5.10  .   .   .   .
i . .     .   .     .   . .    .   7.03  .   .   .   .
i . .     .1  .     .   . .    .   7.02  .   .   .   .
i . .     .   .     .   . .    .   5.00  .   .   .   .
</CsScore>
</CsoundSynthesizer>
