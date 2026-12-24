<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-envelop-modern.csd: Four Envelopes
// Hans Mikelson. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1, .5, .2, .1, .07, .04, .025, .02, .018, .01, .02, .03)

// simple envelopes
// coded by hans mikelson june 25, 1999

// amplitude envelope example
instr 1

  dur:i = p3                         // Duration
  amp:i = p4                         // Amplitude
  fqc:i = cpspch(p5)                 // Convert pitch to frequency
  itable:i = p6                      // Waveform table
  attack:i = p7                      // Attack time
  decay:i = p8                       // Decay time
  sustain:i = p9                     // Sustain level
  irelease:i = p10                   // Release time

  // the following code defines the amplitude envelope
  env:a = linseg:a(0, attack, amp, decay, sustain * amp, dur - attack - decay - irelease, sustain * amp, irelease, 0)

  sig:a = oscil:a(env, fqc, itable)  // Generate the audio signal

  outs sig, sig                      // Output the result

endin

// amplitude envelope example
instr 2

  dur:i = p3                         // Duration
  amp:i = p4                         // Amplitude
  fqc:i = cpspch(p5)                 // Convert pitch to frequency
  itable:i = p6                      // Waveform table
  attack:i = p7                      // Attack time
  decay:i = p8                       // Decay time
  sustain:i = p9                     // Sustain level
  irelease:i = p10                   // Release time

  p3 = p3 + irelease                 // The p3 time is extended by the release time so that the release will
  // take place after the note has ended.

  // the following code defines the amplitude envelope

  env:a = linseg:a(0, attack, amp, decay, sustain * amp, dur - attack - decay, sustain * amp, irelease, 0)
  declick:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)

  sig:a = oscil:a(env, fqc, itable)  // Generate the audio signal

  outs sig * declick, sig * declick  // Output the result

endin

// pitch envelope example
instr 3

  dur:i = p3                         // Duration
  amp:i = p4                         // Amplitude
  ifqc:i = cpspch(p5)                // Convert pitch to frequency
  itable:i = p6                      // Waveform table

  // the following code defines the amplitude envelope
  declick:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)

  afqc:a = expseg:a(100, 0.1, ifqc, dur - 0.2, ifqc, 0.1, 200)

  sig:a = oscil:a(amp, afqc, itable) // Generate the audio signal

  outs sig * declick, sig * declick  // Output the result

endin

// fco envelope example
instr 4

  dur:i = p3                         // Duration
  amp:i = p4                         // Amplitude
  fqc:i = cpspch(p5)                 // Convert pitch to frequency
  itable:i = p6                      // Waveform table

  // the following code defines the amplitude envelope

  declick:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0)

  fco:k = expseg:k(400, 0.1, 2000, 0.2, 1500, dur - 0.4, 1000, 0.1, 400) // Filter cut off frequency

  sig:a = oscil:a(amp, fqc, itable)  // Generate the audio signal
  flt:a = rezzy(sig, fco, 10)

  outs flt * declick, flt * declick  // Output the result

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp Pitch Waveform Attack Decay Sustain Release
i 1 0   0.5 .61 7.00  1        .01    .3    .3      .01
i 1 +   .   .   7.04  1        .      .     .       .
i 1 .   .   .   7.05  1        .      .     .       .
i 1 .   .   .   7.07  1        .      .     .       .
i 1 .   .   .   7.00  1        .      .     .       .
i 1 .   .   .   7.05  1        .      .     .       .
i 1 .   1.0 .   7.00  1        .      .     .       .

i 1 4.5 0.5 .61 7.00 1 .1 .2 .7 .1
i 1 +   .   .   7.07 1 .  .  .  .
i 1 .   .   .   7.00 1 .  .  .  .
i 1 .   .   .   7.07 1 .  .  .  .
i 1 .   .   .   7.00 1 .  .  .  .
i 1 .   .   .   7.07 1 .  .  .  .
i 1 .   1.0 .   7.00 1 .  .  .  .

i 2 9 0.5 .61 7.00 1 .1 .2 .7 .1
i 2 + .   .   7.03 1 .  .  .  .
i 2 . .   .   7.05 1 .  .  .  .
i 2 . .   .   7.07 1 .  .  .  .
i 2 . .   .   7.00 1 .  .  .  .
i 2 . .   .   7.05 1 .  .  .  .
i 2 . 1.0 .   7.00 1 .  .  .  .

i 3 13.5 0.5 .61 7.00 1
i 3 +    .   .   7.02 1
i 3 .    .   .   7.03 1
i 3 .    .   .   7.05 1
i 3 .    .   .   7.07 1
i 3 .    .   .   7.05 1
i 3 .    1.0 .   7.03 1

i 4 18 0.5 .61 7.00 1
i 4 +  .   .   7.02 1
i 4 .  .   .   7.06 1
i 4 .  .   .   7.07 1
i 4 .  .   .   7.06 1
i 4 .  .   .   7.02 1
i 4 .  1.0 .   7.00 1
</CsScore>
</CsoundSynthesizer>
