<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-pitch-time-modern.csd: Change Pitch and Time by Hand
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 9, 1, 1, 270)  // Sinusoid with 270 degree phase shift
Tab2@global:i = ftgen(2, 0, 262144, -1, "limit.wav", 0, 0, 0)  // 204164 samples
Tab3@global:i = ftgen(3, 0, 65536, 20, 2)  // Hanning window

// Pitch Shifter Time Stretcher
// by Hans Mikelson March 2000

// Pitch and Time Scaling
instr 11

  dur:i = p3                                   // Duration
  amp:i = p4                                   // Amplitude
  pshft:i = p5                                 // Pitch scaling factor
  tstr:i = p6                                  // Time scaling factor
  aph:i = p7 * sr                              // Amplitude of the phasor in seconds converted to samples
  itab:i = p8                                  // Sample
  smth:i = p9                                  // Smoothing factor

  pval:i = (pshft - 1)                         // Setup for pitch shifting
  fph:i = sr / aph * ((tstr - 1) / tstr + pval) // Frequency for phasor

  phas1:a = phasor:a(fph)                      // Phasor 1
  phas2:a = phasor:a(fph, 0.5)                 // Phasor 2 shifted by 180 degrees
  pos:a = linseg:a(0, dur, dur / tstr * sr)    // Scan this many samples of the table.

  dclk1:k = oscil:k(1, fph, 1)                 // Declick envelope matches phasor frequency
  dclk2:k = oscil:k(1, fph, 1, 0.5)            // Another one shifted by 180 degrees

  dclk1 = (tanh(dclk1 * smth) + 1) * 0.5       // Flatten the sine waves and offset
  dclk2 = (tanh(dclk2 * smth) + 1) * 0.5       // Same for other stream

  shft1:a = table3:a(aph * phas1 + pos, itab)  // Scan the table with cubic interpolation
  shft2:a = table3:a(aph * phas2 + pos, itab)  // second stream

  aout:a = shft1 * dclk1 + shft2 * dclk2       // Combine the two streams with declicking

  outs aout * amp, aout * amp                  // Output the result

endin
</CsInstruments>
<CsScore>
// Pitch Shifter Time Stretcher
// Coded by Hans Mikelson

//   Sta Dur Amp PShift TStretch WindowTime Table Smooth OvrLap
i 11 0   2.3 1   .6     1        .1         2     2      1
i .  +   .   1   .8     1        .          2     .      .
i .  .   .   1   1.0    1        .          2     .      .
i .  .   .   1   1.2    1        .          2     .      .
i .  .   .   1   1.4    1        .          2     .      .
i .  .   .   1   2.0    1        .          2     .      .
s

//   Sta Dur Amp PShift TStretch WindowTime Table Smooth OvrLap
i 11 0   1.2 1   1      .5       .1         2     2      1
i .  +   2.3 1   1      1        .          2     .      .
i .  .   4.6 1   1      2        .          2     .      .
i .  .   4.6 1   2      2        .          2     .      .
i .  .   1.2 1   .5     .5       .          2     .      .
</CsScore>
</CsoundSynthesizer>
