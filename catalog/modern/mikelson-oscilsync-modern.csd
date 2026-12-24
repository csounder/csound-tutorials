<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-oscilsync-modern.csd: Oscillator Sync without Aliasing
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 12, 1, 0, 0, 1000, 0, 0, 1, 12, 1)  // Pulse: Wider pulses make softer syncs.

// orchestra

// VCO WITH Sync
instr 11

  dur:i = p3                                              // duration
  iamp:i = p4                                             // amplitude
  fqc:i = cpspch(p5)                                      // frequency
  fqc2:i = fqc * p6                                       // frequency of pseudo synched oscillator wrt base frequency
  ifco:i = p7 * fqc / 500                                 // filter cut-off frequency based, higher pitches get a higher cut off

  rez:k init p8                                           // krez IS NOT CHANGING
  kfco:k = expseg:k(100 + 0.01 * ifco, 0.2 * dur, ifco + 100, 0.5 * dur, ifco * 0.1 + 100, 0.3 * dur, 0.001 * ifco + 100) // filter envelope
  kamp:k = linseg:k(0, 0.01 * dur, iamp, 0.2 * dur, 0.8 * iamp, 0.49 * dur, 0.5 * iamp, 0.2 * dur, 0) // amp envelope

  saw2:a init 0

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)                // band-limited impulse train
  pulse2:a = buzz(1, fqc2, sr / 2 / fqc2, 1)              // band-limited impulse train

  saw:a = integ:a(pulse1)                                 // integrate the pulse for a square wave

  amp1:a = oscili:a(1, fqc, 3)                            // turn on the gate in sync with the impulses
  amp2:a = oscili:a(1, fqc2, 3)

  saw2 = (pulse1 + pulse2 * amp2 * (1 - amp1)) * (1.2 - saw2) + (1 - fqc / sr) * saw2 // basically don't add two impulses

  // aout     rezzy     asaw2-.5, kfco, krez

  outs (saw2 - 0.5) * iamp, (saw2 - 0.5) * iamp

endin
</CsInstruments>
<CsScore>
// SCORE

// Synth with sync
//   Sta Dur Amp  Pitch SyncFqc Fco  Rez
i 11 0   1   .427 6.00  .9      5000 20
i 11 +   .   .    7.00  .       .    .
i 11 .   .   .    8.00  .       .    .
i 11 .   .   .    9.00  .       .    .
</CsScore>
</CsoundSynthesizer>
