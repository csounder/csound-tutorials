<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-oscillator-sync-modern.csd: Oscillator Sync
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // Sine
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 10, 1, 7, 0, 990, 0, 7, 1, 10, 1)  // Pulse: Wider pulses make softer syncs.

// VCO with Sync
instr 12
  setksmps 1

  dur:i = p3                                  // Duration
  iamp:i = p4                                 // Amplitude
  fqc:i = cpspch(p5)                          // Frequency
  fqc2:i = fqc * p6                           // Frequency of pseudo synched oscillator wrt base frequency

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Amp envelope

  saw2:a init 0

  pulse1:a = buzz(1, fqc, sr / 4 / fqc, 1)    // Band-limited impulse train, sr/2 sounds bad
  pulse2:a = buzz(1, fqc2, sr / 4 / fqc2, 1)  // so use sr/4. (sr/8 isn't very good either)
  // Seems to leave some wierd sr/4 residue though.

  amp1:a = oscili:a(1, fqc, 3)                // Turn on the gate in sync with the impulses
  amp2:a = oscili:a(1, fqc2, 3)
  gat2:a = amp2 * (1 - amp1)                  // Gate opens for aamp2 but not when aamp1 is open.

  // The following big equation is just to prevent two impulses from being added
  // at the same time which makes for a big spike in the signal. (1-ifqc/sr) is a
  // leaky integrator with the amount of leakage based on ifqc/sr.
  // Either apulse1 or apulse2 can reset the signal but they must reset it based on
  // the current size of the signal otherwise it is just like adding the signals.

  saw2 = (pulse1 + pulse2 * gat2) * (1 - saw2) + (1 - fqc / sr) * saw2

  aout:a = -saw2                              // It looks better upside down.
  kout:k = aout + 1

  // The above operations make a curve in what should have been a straight line.
  // this fixes it. sqrt was too much.

  aout = (aout + 1)^0.7 - 0.8

  outs aout * kamp, aout * kamp

endin
</CsInstruments>
<CsScore>
// Synth with sync
//   Sta Dur Amp  Pitch SyncFqc
i 12 0   .5  .916 6.00  0.666
i 12 +   .   .    6.05  .
i 12 .   .   .    6.07  .
i 12 .   .   .    7.00  .
s

i 12 0 .5 .916 7.00 0.666
i 12 + .  .    7.05 .
i 12 . .  .    7.07 .
i 12 . .  .    8.00 .
</CsScore>
</CsoundSynthesizer>
