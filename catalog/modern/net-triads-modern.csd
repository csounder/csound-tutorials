<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-triads-modern.csd: Triads in Four Tunings
// Mark Dal Porto. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1, .5, .333, .25, .2, .167, .143, .125, .111, .1, .09, .083, .077, .07, .066, .062)

// triads.orc by mark dal porto

// triad comparison orchestra using different tunings
// tunings used:  equal, meantone (quarter-comma), just, and pythagoran

instr 1
  env:k = linen:k(0.305, 0.05, p3, 0.1)  // simple envelope for each note
  sig:a = oscili:a(env, p4, 1)           // p4=frequency
  outall sig
endin                                    // end of instrument and orchestra
</CsInstruments>
<CsScore>
// TRIADS.SCO BY MARK DAL PORTO

// Triad comparison score using different tunings

// Scale used for meantone (quarter-comma), just, and pythagoran tunings:
// C,DB,EB,E,F#,G,A,BB

// Waveform used for triads: a sawtooth with 16 harmonics

// The following score compares c and f# major and minor triads
// Using the equal, meantone, just, and pythagoran tuning systems
// Section 1 - comparison of c major triads
// EQUAL TEMPERAMENT
i 1 0 2.5 392.00  // P4=FREQUENCY; NOTE IS G4
i 1 0 2.5 329.63  // E4
i 1 0 2.5 261.63  // C4
// MEANTONE TEMPERAMENT
i 1 3 2.5 391.21  // G4
i 1 3 2.5 327.03  // E4
i 1 3 2.5 261.63  // C4
// JUST TEMPERAMENT
i 1 6 2.5 392.44  // G4
i 1 6 2.5 327.03  // E4
i 1 6 2.5 261.63  // C4
// PYTHAGORAN TEMPERAMENT
i 1 9 2.5 392.44  // G4
i 1 9 2.5 331.11  // E4
i 1 9 2.5 261.63  // C4
// COMPARISON OF C MINOR TRIADS
// EQUAL TEMPERAMENT
i 1 12 2.5 392.00  // NOTE IS G4
i 1 12 2.5 311.13  // Eb4
i 1 12 2.5 261.63  // C4
// MEANTONE TEMPERAMENT
i 1 15 2.5 391.21  // G4
i 1 15 2.5 312.98  // Eb4
i 1 15 2.5 261.63  // C4
// JUST TEMPERAMENT
i 1 18 2.5 392.44  // G4
i 1 18 2.5 313.96  // Eb4
i 1 18 2.5 261.63  // C4
// PYTHAGORAN TEMPERAMENT
i 1 21 3.0 392.44  // G4
i 1 21 3.0 310.08  // Eb4
i 1 21 3.0 261.63  // C4
f 0 27  // CREATES 3 SECONDS OF SILENCE
s  // END OF SECTION 1 - BEGINS NEW STARTING TIME OF "0"
// Section 2 - comparison of f# major triads
// EQUAL TEMPERAMENT
i 1 0 2.5 554.37  // P4=FREQUENCY; NOTE IS C#5
i 1 0 2.5 466.16  // A#4
i 1 0 2.5 369.99  // F#4
// MEANTONE TEMPERAMENT
i 1 3 2.5 559.88  // Db5
i 1 3 2.5 468.02  // Bb4
i 1 3 2.5 365.62  // F#4
// JUST TEMPERAMENT
i 1 6 2.5 558.14  // Db5
i 1 6 2.5 470.93  // Bb4
i 1 6 2.5 367.92  // F#4
// PYTHAGORAN TEMPERAMENT
i 1 9 2.5 551.24  // Db5
i 1 9 2.5 465.12  // Bb4
i 1 9 2.5 372.50  // F#4
// COMPARISON OF F# MINOR TRIADS
// EQUAL TEMPERAMENT
i 1 12 2.5 554.37  // note is C#5
i 1 12 2.5 440.00  // A4
i 1 12 2.5 369.99  // F#4
// MEANTONE TEMPERAMENT
i 1 15 2.5 559.88  // Db5
i 1 15 2.5 437.41  // A4
i 1 15 2.5 365.62  // F#4
// JUST TEMPERAMENT
i 1 18 2.5 558.14  // Db5
i 1 18 2.5 436.05  // A4
i 1 18 2.5 367.92  // F#4
// PYTHAGORAN TEMPERAMENT
i 1 21 3.0 551.24  // Db5
i 1 21 3.0 441.49  // A4
i 1 21 3.0 372.50  // F#4

e  // END OF SECTION 2 AND SCORE
</CsScore>
</CsoundSynthesizer>
