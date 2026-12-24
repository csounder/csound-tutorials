<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-panorama-modern.csd: Panorama for Beginners
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // Sine wave

// Panorama examples
// Coded by Hans Mikelson
// October 9, 1999

// Simple Pan
instr 1

  dur:i = p3                                           // Duration
  iamp:i = p4                                          // Amplitude
  fqc:i = cpspch(p5)                                   // Convert pitch to frequency
  pani:i = p6                                          // Initial pan position
  panf:i = p7                                          // Final pan position
  iq:i = 0.9                                           // Resonance

  fco:k = expseg:k(500, 0.1, 10000, 0.4, 2000, dur - 0.5, 1000) // Frequency cut-off
  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Amplitude envelope

  kpan:k = linseg:k(pani, dur, panf)                   // Pan from left to right over note duration
  panl:k = kpan                                        // Left pan value
  panr:k = 1 - kpan                                    // Right pan value

  sig:a = vco(1, fqc, 1, 1, 1, 1)                      // Use vco to generate an analog style signal
  aout:a = moogvcf(sig, fco, iq)                       // Use moogvcf as an analog style filter

  outs aout * kamp * panl, aout * kamp * panr          // Scale, pan and output

endin

// Square Root Pan
instr 2

  dur:i = p3                                           // Duration
  iamp:i = p4                                          // Amplitude
  fqc:i = cpspch(p5)                                   // Convert pitch to frequency
  pani:i = p6                                          // Initial pan position
  panf:i = p7                                          // Final pan position
  iq:i = 0.9                                           // Resonance

  fco:k = expseg:k(500, 0.1, 10000, 0.4, 2000, dur - 0.5, 1000) // Frequency cut-off
  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Amplitude envelope

  kpan:k = linseg:k(pani, dur, panf)                   // Pan from left to right over note duration
  panl:k = sqrt(kpan)                                  // Left pan value
  panr:k = sqrt(1 - kpan)                              // Right pan value

  sig:a = vco(1, fqc, 1, 1, 1, 1)                      // Use vco to generate an analog style signal
  aout:a = moogvcf(sig, fco, iq)                       // Use moogvcf as an analog style filter

  outs aout * kamp * panl, aout * kamp * panr          // Scale, pan and output

endin

// Sine pan
instr 3

  dur:i = p3                                           // Duration
  iamp:i = p4                                          // Amplitude
  fqc:i = cpspch(p5)                                   // Convert pitch to frequency
  pani:i = p6                                          // Initial pan position
  panf:i = p7                                          // Final pan position
  iq:i = 0.9                                           // Resonance

  fco:k = expseg:k(500, 0.1, 10000, 0.4, 2000, dur - 0.5, 1000) // Frequency cut-off
  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Amplitude envelope

  kpan:k = linseg:k(pani, dur, panf)                   // Pan from left to right over note duration
  angle:k = kpan * 3.14159265359 * 0.5                 // Compute pan*pi/2
  panl:k = sin(angle)                                  // Left pan value
  panr:k = cos(angle)                                  // Right pan value

  sig:a = vco(1, fqc, 1, 1, 1, 1)                      // Use vco to generate an analog style signal
  aout:a = moogvcf(sig, fco, iq)                       // Use moogvcf as an analog style filter

  outs aout * kamp * panl, aout * kamp * panr          // Scale, pan and output

endin

// Equal power pan by Michael Gogins
instr 4

  dur:i = p3                                           // Duration
  iamp:i = p4                                          // Amplitude
  fqc:i = cpspch(p5)                                   // Convert pitch to frequency
  pani:i = p6                                          // Initial pan position
  panf:i = p7                                          // Final pan position
  iq:i = 0.9                                           // Resonance

  fco:k = expseg:k(500, 0.1, 10000, 0.4, 2000, dur - 0.5, 1000) // Frequency cut-off
  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Amplitude envelope

  kpan:k = linseg:k(pani, dur, panf)                   // Pan from left to right over note duration
  angle:k = (kpan - 0.5) * 3.14159265359               // Compute (pan-1/2)*pi
  panl:k = sqrt(2.0) / 2.0 * (cos(angle) + sin(angle)) // Left complicated equation
  panr:k = sqrt(2.0) / 2.0 * (cos(angle) - sin(angle)) // Right complicated equation

  sig:a = vco(1, fqc, 1, 1, 1, 1)                      // Use vco to generate an analog style signal
  aout:a = moogvcf(sig, fco, iq)                       // Use moogvcf as an analog style filter

  outs aout * kamp * panl, aout * kamp * panr          // Scale, pan and output

endin

// Delay and filtered panning
instr 5

  dur:i = p3                                           // Duration
  amp:i = p4                                           // Amplitude
  fqc:i = cpspch(p5)                                   // Convert pitch to frequency
  pani:i = p6                                          // Initial pan position
  panf:i = p7                                          // Final pan position
  iq:i = 0.9                                           // Resonance

  fco:k = expseg:k(500, 0.1, 10000, 0.4, 2000, dur - 0.5, 1000) // Frequency cut-off

  dclki:k = linseg:k(0, 0.002, 1, dur - 0.002, 1)      // Fade in envelope
  dclko:k = linseg:k(1, dur - 0.002, 1, 0.002, 0)      // Fade out envelope

  sig:a = vco(1, fqc, 1, 1, 1, 1)                      // Use vco to generate an analog style signal
  flt:a = moogvcf(sig, fco, iq)                        // Use moogvcf as an analog style filter

  kpan:k = linseg:k(pani, dur, panf)                   // Pan from left to right over note duration
  angle:k = kpan * 3.14159265359 * 0.5                 // Compute pan*pi/2
  panl:k = sin(angle)                                  // Left pan value
  panr:k = cos(angle)                                  // Right pan value

  kpl:k = panl * 0.5 + 0.5                             // Generate a value between .5 and 1
  kpr:k = panr * 0.5 + 0.5                             // Generate a value between .5 and 1

  dell:a = vdelay3(flt * dclki, panr * 0.7 + 0.05, 2)  // Delay left side .05 to .7 msec
  delr:a = vdelay3(flt * dclki, panl * 0.7 + 0.05, 2)  // Delay right side .05 to .7 msec

  fltl:a = butterlp(dell, 4000 + panl * 10000)         // Generate a low pass filtered signal
  fltr:a = butterlp(delr, 4000 + panr * 10000)         // Same for the right side

  outl:a = dell * kpan + fltl * (1 - kpan)             // Crossfade between delayed and filtered signal
  outr:a = delr * (1 - kpan) + fltr * kpan             // Same for the right side

  outs outl * amp * kpl * dclko, outr * amp * kpr * dclko // Declick and output

endin
</CsInstruments>
<CsScore>
// f4 0 65536 9 .25 1 0 ; The first quadrant of a sine for panning
//  Sta Dur Amp Pitch Pani Panf
i 1 0   1   .61 7.00  0    1
i 1 +   1   .61 6.08  1    0
i 1 .   1   .61 7.02  0    1
i 1 .   .5  .61 7.03  1    0
i 1 .   .5  .61 7.02  0    1
i 1 .   2   .61 7.00  1    0
s

//  Sta Dur Amp Pitch Pani Panf
i 2 0   1   .61 7.00  0    1
i 2 +   1   .61 6.08  1    0
i 2 .   1   .61 7.02  0    1
i 2 .   .5  .61 7.03  1    0
i 2 .   .5  .61 7.02  0    1
i 2 .   2   .61 7.00  1    0
s

//  Sta Dur Amp Pitch Pani Panf
i 3 0   1   .61 7.00  0    1
i 3 +   1   .61 6.08  1    0
i 3 .   1   .61 7.02  0    1
i 3 .   .5  .61 7.03  1    0
i 3 .   .5  .61 7.02  0    1
i 3 .   2   .61 7.00  1    0
s

//  Sta Dur Amp Pitch Pani Panf
i 4 0   1   .61 7.00  0    1
i 4 +   1   .61 6.08  1    0
i 4 .   1   .61 7.02  0    1
i 4 .   .5  .61 7.03  1    0
i 4 .   .5  .61 7.02  0    1
i 4 .   2   .61 7.00  1    0
s

//  Sta Dur Amp Pitch Pani Panf
i 5 0   1   .61 7.00  0    1
i 5 +   1   .61 6.08  1    0
i 5 .   1   .61 7.02  0    1
i 5 .   .5  .61 7.03  1    0
i 5 .   .5  .61 7.02  0    1
i 5 .   2   .61 7.00  1    0
s
</CsScore>
</CsoundSynthesizer>
