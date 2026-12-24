<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-final4-modern.csd: Final Project for Four Instruments
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab3@global:i = ftgen(3, 0, 32768, 10, 1)

instr 1

  // p4 pitch class
  // p5 amplitude
  // p6 attack time (for carrier and modulator)
  // p7 decay time (for carrier amplitude only)

  note:i = cpspch(p4)                                // converts cycles per second into pitch class
  amp:i = p5 / 5                                     // FM segment amplitude control

  env:k = linen:k(amp, p6, p3, p7)                   // FM carrier envelope
  env2:k = linseg:k(0, p6, 4, 0.2, 2.3, p3 - (0.2 + p6), 0) // FM modulation index envelope

  afm:a = foscili(env, note, 1, 7, env2, 1)          // THIS BANK OF foscili's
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
endin                                                // thank goodness that's over with :-)

instr 2

  // p4 pitch class
  // p5 amplitude
  // p6 maximum cutoff frequency (start of sound)
  // p7 ending cutoff freqency (end of sound)
  // p8 pan location,  0 = left, .5 = center, 1 = right

  note:i = cpspch(p4)
  amp:i = p5 / 5
  maxcut:i = p6 / 22050
  ipan:i = p8

  // amp       pitch class    func. number
  saw1:a = oscili:a(amp, note, 2)
  saw2:a = oscili:a(amp, note * 0.99, 2)
  saw3:a = oscili:a(amp, note * 0.995, 2)
  saw4:a = oscili:a(amp, note * 1.005, 2)
  saw5:a = oscili:a(amp, note * 1.001, 2)

  mix:a = saw1 + saw2 + saw3 + saw4 + saw5

  sweep:k = expseg:k(20, 0.1, 22050 * maxcut, 0.16, 2000 * maxcut, (p3 - 0.26) * 0.7, 200, (p3 - 0.26) * 0.3, p7)
  filt:a = reson(mix, 0, sweep, 1)
  pole:a = reson(filt, 0, sweep, 1)

  outs pole * (1 - ipan), pole * ipan
endin

// stnoise2.orc
instr 3

  // p4 amplitude

  anoise:a = randi:a(p4 * 0.667, 22000)
  env:k = linseg:k(20000, 0.5, 60, p3 - 2.5, 1700, 2, 1000)
  filt:a = reson(anoise, 0, env, 2)
  noise2:a = randi:a(p4, 22000)
  filt2:a = reson(noise2, 0, 60, 2)
  kpan:k = linseg:k(1, 0.5, 0, p3 - 2.5, 0.5, 0.7, 0.35, 0.7, 0.65, 0.6, 0.5)

  left:a = (filt * kpan) + (filt2 * (1 - kpan))
  right:a = (filt * (1 - kpan)) + (filt2 * kpan)

  amp:k = linseg:k(1, p3 - 2, 1, 2, 0)

  outs (left * amp) * 0.46, (right * amp) * 0.46
endin

// low end support
instr 4

  note:i = cpspch(p4)
  // p5      =         amplitude
  // p6      =         attack
  // p7      =         decay

  env:k = linen:k(p5, p6, p3, p7)

  // amp       pitch class         func. number
  bass:a = oscili:a(env, note, 3)

  outs bass, bass

endin
</CsInstruments>
<CsScore>
// midterm4.sco

f 2 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02

// instr 1 parameters
// p4 pitch class
// p5 amplitude
// p6 attack time (for carrier and modulator)
// p7 decay time (for carrier amplitude only)
// .4 is the standard time I have been using for atk & dcy

// instr 2 parameters
// p4 pitch class
// p5 amplitude
// p6 maximum cutoff frequency (start of sound)
// p7 ending cutoff freqency (end of sound)
// p8 pan location, 0 = left, .5 = center, 1 = right

// instr 4 parameters

// p4 = cpspch
// p5 = amplitude
// p6 = attack
// p7 = decay

//  p2    p3  p4   p5    p6    p7  p8
i 1 0     7   5    .305  .4    .4
i 4 0     7   5    .381  .8    .8
i 1 6     7   5.03 .305  .4    .4
i 4 6     7   5.03 .381  .8    .8
i 1 12    16  4.09 .305  .4    .8
i 4 12    16  4.09 .381  .8    6
i 1 19    7   7.09 .153  .4    .4
i 1 19    7   9.04 .122  .4    .4
i 1 19    14  9.09 .107  .4    .4
i 1 28    5.5 9.07 .183  .4    .4
i 1 30    3.5 9.02 .183  .4    .4
i 1 32    5   9.0  .183  .4    .4
i 1 32    5   9.03 .183  .4    .4
i 1 36    12  5    .305  .4    .4
i 1 36    12  6    .305  .4    .4
i 1 36    12  6.07 .305  .4    .4
i 2 46    24  5    .61   22050 40  .5
i 2 49    3   8.06 .305  2000  300 1
i 2 50.5  3   7.10 .305  2000  200 0
i 1 52.5  6   9.06 .0916 2     2
i 1 55.5  6   8.10 .275  2     2
i 2 56.5  3   8.06 .305  2000  400 1
i 2 56.65 3   7.10 .305  2000  300 0
i 2 56.8  3   8.09 .458  2000  500 1
i 2 56.95 3   8.09 .671  3300  570 0
i 2 57.1  3   8.09 .916  4500  650 1
i 3 60    6   .458
i 1 65    10  8    .061  4     1.5
i 1 65    10  7    .061  4     1.5
e
</CsScore>
</CsoundSynthesizer>
