<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-midterm4-modern.csd: Midterm: FM on the Move
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1

  // p4 pitch class
  // p5 amplitude
  // p6 attack time (for carrier and modulator)
  // p7 decay time (for carrier amplitude only)

  note:i = cpspch(p4)                                // converts cycles per second into pitch class
  amp:i = p5 / 5                                     // FM segment amplitude control

  env:k = linen:k(amp, p6, p3, p7)                   // FM carrier envelope
  env2:k = linseg:k(0, p6, 4, 0.2, 2.3, p3 - (0.2 + p6), 0) // FM modulation index envelope

  afm:a = foscili(env, note, 1, 7, env2, 1)          // this bank of foscili's
  fm2:a = foscili(env, note * 1.001, 1, 7, env2, 1)  // are detuned with one another to
  fm3:a = foscili(env, note * 1.004, 1, 7, env2, 1)  // to add some "warmth" to the sound
  fm4:a = foscili(env, note * 0.997, 1, 7, env2, 1)
  fm5:a = foscili(env, note * 0.996, 1, 7, env2, 1)

  panctrl1:k = oscili:k(0.5, 0.5, 1, 0.707106)       // oscili's used as lfo's to control
  panoff1:k = panctrl1 + 0.5                         // panning over two channels
  panctrl2:k = oscili:k(0.5, 1.5, 1, 0.707106)
  panoff2:k = panctrl2 + 0.5
  panctrl3:k = oscili:k(0.5, 0.5, 1, -0.707106)
  panoff3:k = panctrl3 + 0.5
  panctrl4:k = oscili:k(0.5, 1.5, 1, -0.707106)
  panoff4:k = panctrl4 + 0.5

  fmpanl:a = (fm2 * (1 - panoff1)) + (fm5 * (1 - panoff3)) + (fm3 * (1 - panoff2)) + (fm4 * (1 - panoff4)) + afm
  fmpanr:a = (fm2 * panoff1) + (fm5 * panoff3) + (fm3 * panoff2) + (fm4 * panoff4) + afm
  mixl:a = fmpanl
  mixr:a = fmpanr

  outs mixl, mixr                                    // send it out!
endin                                                // that goodness that's over with :-)
</CsInstruments>
<CsScore>
// midterm4.sco

// P4 PITCH CLASS
// P5 AMPLITUDE
// P6 attack time (for carrier and modulator)
// P7 decay time (for carrier amplitude only)
// .4 is the standard time i have been using for atk & dcy

i 1 0  7   5    .305 .4 .4
i 1 6  7   5.03 .305 .4 .4
i 1 12 14  4.09 .305 .4 .4
i 1 19 7   7.09 .153 .4 .4
i 1 19 7   9.04 .122 .4 .4
i 1 19 14  9.09 .107 .4 .4
i 1 28 5.5 9.07 .183 .4 .4
i 1 30 3.5 9.02 .183 .4 .4
i 1 32 5   9.0  .183 .4 .4
i 1 32 5   9.03 .183 .4 .4
i 1 36 12  5    .305 .4 .4
i 1 36 12  6    .305 .4 .4
i 1 36 12  6.07 .305 .4 .4
e
</CsScore>
</CsoundSynthesizer>
