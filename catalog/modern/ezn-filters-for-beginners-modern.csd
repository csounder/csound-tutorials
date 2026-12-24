<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-filters-for-beginners-modern.csd: Filters for Beginners
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Filters
// Coded by Hans Mikelson April 2000

// Low pass filtered noise
instr 10

  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  fc1:i = p5                       // Frequency 1
  fc2:i = p6                       // Frequency 2

  // Declick envelope
  dclk:k = linseg:k(0, 0.2, 1, dur - 0.4, 1, 0.2, 0)
  fco:k = expseg:k(fc1, dur, fc2)  // Freq sweep

  arnd:a = rand:a(1)               // White noise

  aout:a = butterlp(arnd, fco)     // Low pass filter
  aout = aout * amp * dclk         // Amplify

  outs aout / 32768, aout / 32768  // Output the sound

endin

// High pass filtered noise
instr 11

  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  fc1:i = p5                       // Frequency 1
  fc2:i = p6                       // Frequency 2

  // Declick envelope
  dclk:k = linseg:k(0, 0.2, 1, dur - 0.4, 1, 0.2, 0)
  fco:k = expseg:k(fc1, dur, fc2)  // Freq sweep

  arnd:a = rand:a(1)               // White noise

  aout:a = butterhp(arnd, fco)     // High pass filter
  aout = aout * amp * dclk * 0.5   // Amplify

  outs aout / 32768, aout / 32768  // Output the sound

endin

// Band pass filtered noise
instr 12

  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  fc1:i = p5                       // Frequency 1
  fc2:i = p6                       // Frequency 2

  // Declick envelope
  dclk:k = linseg:k(0, 0.2, 1, dur - 0.4, 1, 0.2, 0)
  fco:k = expseg:k(fc1, dur, fc2)  // Freq sweep

  arnd:a = rand:a(1)               // White noise

  aout:a = butterbp(arnd, fco, fco / 4) // Band pass filter
  aout = aout * amp * dclk         // Amplify

  outs aout / 32768, aout / 32768  // Output the sound

endin

// Band pass filtered noise
instr 13

  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  fc1:i = p5                       // Frequency 1
  fc2:i = p6                       // Frequency 2

  // Declick envelope
  dclk:k = linseg:k(0, 0.2, 1, dur - 0.4, 1, 0.2, 0)
  fco:k = expseg:k(fc1, dur, fc2)  // Freq sweep

  arnd:a = rand:a(1)               // White noise

  aout:a = butterbr(arnd, fco, fco / 4) // Band reject filter
  aout = aout * amp * dclk * 0.5   // Amplify

  outs aout / 32768, aout / 32768  // Output the sound

endin

// Low pass filtered sample
instr 20

  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  samp:i = p5                      // Sample
  ifc:i = p6                       // Frequency 1

  // Declick envelope
  dclk:k = linseg:k(0, 0.2, 1, dur - 0.4, 1, 0.2, 0)

  sig:a = diskin:a(samp, 1)        // Read sample from disk
  sig = sig * 32768

  aout:a = butterlp(sig, ifc)      // Low pass filter
  aout = aout * amp * dclk         // Amplify

  outs aout / 32768, aout / 32768  // Output the sound

endin

// High pass filtered sample
instr 21

  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  samp:i = p5                      // Sample
  ifc:i = p6                       // Frequency 1

  // Declick envelope
  dclk:k = linseg:k(0, 0.2, 1, dur - 0.4, 1, 0.2, 0)

  sig:a = diskin:a(samp, 1)        // Read sample from disk
  sig = sig * 32768

  aout:a = butterhp(sig, ifc)      // High pass filter
  aout = aout * amp * dclk         // Amplify

  outs aout / 32768, aout / 32768  // Output the sound

endin

// Band pass filtered sample
instr 22

  dur:i = p3                       // Duration
  amp:i = p4                       // Amplitude
  samp:i = p5                      // Sample
  if1:i = p6                       // Frequency 1
  if2:i = p7                       // Frequency 1
  if3:i = p8                       // Frequency 1

  // Declick envelope
  dclk:k = linseg:k(0, 0.2, 1, dur - 0.4, 1, 0.2, 0)

  sig:a = diskin:a(samp, 1)        // Read sample from disk
  sig = sig * 32768

  af1:a = butterbp(sig, if1, if1 / 8) // Band pass filter
  af2:a = butterbp(sig, if2, if2 / 8) // Band pass filter
  af3:a = butterbp(sig, if3, if3 / 8) // Band pass filter

  aout:a = (af1 + af2 + af3) * amp * dclk // Amplify

  outs aout / 32768, aout / 32768  // Output the sound

endin
</CsInstruments>
<CsScore>
// Filters
// Coded by Hans Mikelson April 2000

//   Sta Dur Amp   Fco1 Fco2
i 10 0   10  30000 5000 100
i 11 10  10  30000 100  5000
i 12 20  5   30000 100  5000
i 12 25  5   30000 5000 100
i 13 30  5   30000 100  5000
i 13 35  5   30000 5000 100
s

//     Sta   Dur   Amp  Sample       Fc

//     Sta   Dur   Amp  Sample       F1  F2  F3
</CsScore>
</CsoundSynthesizer>
