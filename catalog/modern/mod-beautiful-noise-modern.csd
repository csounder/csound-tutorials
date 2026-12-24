<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-beautiful-noise-modern.csd: Noise, Beautiful Noise
// Hans Mikelson. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Noise Instruments
// Coded by Hans Mikelson August 2000

// Simple white noise generator
instr 1

  dur:i = p3                              // Duration
  amp:i = p4                              // Amplitude

  sig:a = rand:a(amp)                     // Random number generator -iamp to iamp

  outs sig, sig                           // Output the sound

endin

// Simple pink noise generator
instr 2

  dur:i = p3                              // Duration
  amp:i = p4                              // Amplitude

  sig1:a = rand:a(amp, 0.5, 1)            // High quality random number
  sig2:a = randh:a(amp, sr / 2, 0.5, 1)   // Hold random number for 2 samples
  sig3:a = randh:a(amp, sr / 4, 0.5, 1)   // Hold for 4 samples
  sig4:a = randh:a(amp, sr / 8, 0.5, 1)   // Hold for 8 samples
  sig5:a = randh:a(amp, sr / 16, 0.5, 1)  // Hold for 16 samples
  sig6:a = randh:a(amp, sr / 32, 0.5, 1)  // Hold for 32 samples
  sig7:a = randh:a(amp, sr / 64, 0.5, 1)  // Hold for 64 samples
  sig8:a = randh:a(amp, sr / 128, 0.5, 1) // Hold for 128 samples

  sig:a = (sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8 - 4 * amp) / 3

  outs sig, sig

endin

// White noise with filter sweep
instr 3

  dur:i = p3
  amp:i = p4
  add:a init 0

  fqc:k = expseg:k(40, dur, 10000)

  sig:a = rand:a(amp, 0.5, 1)
  sig = (sig - 0.5 * amp) * 2
  flt:a = butbp(sig, fqc, fqc * 0.1)

  outs flt * 2, flt * 2

endin

// Pink noise with filter sweep
instr 4

  dur:i = p3
  amp:i = p4

  fqc:k = expseg:k(40, dur, 10000)

  sig1:a = rand:a(amp, 0.5, 1)            // High quality random number
  sig2:a = randh:a(amp, sr / 2, 0.5, 1)   // Hold random number for 2 samples
  sig3:a = randh:a(amp, sr / 4, 0.5, 1)   // Hold for 4 samples
  sig4:a = randh:a(amp, sr / 8, 0.5, 1)   // Hold for 8 samples
  sig5:a = randh:a(amp, sr / 16, 0.5, 1)  // Hold for 16 samples
  sig6:a = randh:a(amp, sr / 32, 0.5, 1)  // Hold for 32 samples
  sig7:a = randh:a(amp, sr / 64, 0.5, 1)  // Hold for 64 samples
  sig8:a = randh:a(amp, sr / 128, 0.5, 1) // Hold for 128 samples

  sig:a = (sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8 - 4 * amp) * 1.8
  flt:a = butbp(sig, fqc, fqc * 0.1)

  outs flt, flt

endin

// Simple noise generator
instr 5

  dur:i = p3                              // Duration
  amp:i = p4                              // Amplitude
  alpha:i = p5

  sig:a = cauchy:a(alpha)                 // Random number generator -iamp to iamp

  outs sig * amp, sig * amp               // Output the sound

endin

// Sample Hold Noise
instr 6

  dur:i = p3                              // Duration
  amp:i = p4                              // Amplitude
  fqc:i = p5

  sig1:a = randh:a(amp, fqc)              // Generate a new random number at ifqc rate
  sig2:a = randi:a(amp, fqc)              // Generate a new random number at ifqc rate

  outs sig1, sig2

endin
</CsInstruments>
<CsScore>
// Noise
//  Sta Dur Amp
i 1 0   3.8 .125  // White Noise
i 2 4   3.8 .25  // Pink Noise
i 3 8   3.8 .375  // White Noise with filter sweep
i 4 12  3.8 .375  // Pink Noise with filter sweep

//  Sta Dur Amp  Fqc
i 6 16  1.8 .375 30  // Sample Hold Noise

//  Sta Dur Amp  Alpha
i 5 18  1.8 .375 1  // Cauchy noise with
i 5 20  1.8 .375 .1  // varying alpha
i 5 22  1.8 .375 .01
</CsScore>
</CsoundSynthesizer>
