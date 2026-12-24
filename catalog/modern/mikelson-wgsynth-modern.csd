<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-wgsynth-modern.csd: Waveguide Synth
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 0, 62, 1, 62, 0, 900, 0)
Tab5@global:i = ftgen(5, 0, 1024, 8, 1, 256, 1, 256, .8, 256, .2, 256, .01)

// wgsynth by hans mikelson 1998
// this wave guide synthesis instrument sounds somewhat like a bowed string under
// certain conditions.  it consists of a two delay lines whose outputs are filtered
// , compressed and then fedback into the delay lines.  the filtered output is also
// inverted and cross fedback into the other delay line.

zakinit 30, 30

instr 10

  dur:i = p3                                              // Duration
  iamp:i = p4                                             // Amplitude
  itim1:i = 1000 / cpspch(p9) * (1 + p12)                 // Time of primary waveguide delay
  itim2:i = itim1 * p10                                   // Time of secondary waveguide delay
  acct:i = itim1 * p6 / 4                                 // Accent peak
  ifco1:i = p7 / itim1 * 15000                            // Cut off frequency is based on pitch & modifier
  fco2:i = ifco1 * p8                                     // Fco2 is based on Fco1 & modifier
  ifdbk:i = (1 + p5 / sqrt(itim1)) / 2                    // Lower notes get more feedback sqrt(frequency)
  ipan:i = p11                                            // Pan 0=left, .5=center, 1=right
  dec:i = p13 * sqrt(itim1)                               // Decay rate lower notes get longer decay to start
  // the waveguide oscillating sooner.
  tabc:i = 5                                              // Compressor table

  flt1:a init 0                                           // Used for feedback so they need to be inited here
  flt2:a init 0

  kamp:k = linseg:k(0, 0.005, iamp, dur - 0.015, iamp, 0.01, 0) // Declick envelope
  kfdbk:k = linseg:k(ifdbk, 0.02, acct * ifdbk, dec + 0.005, ifdbk, dur - 0.025 - dec, ifdbk) // Feedback accent envelope
  ampr:k = oscili:k(1, cpspch(p9) / 2.01, 2)              // Pulses of noise are used to stimulate
  sig:a = rand:a(2000 * ampr)                             // The wave guide
  kfco1:k = linseg:k(ifco1, 0.05, ifco1 * 1.2, 0.1, ifco1 * 0.8, p3 - 0.15, ifco1 * 0.4) // A frequency accent envelope

  ramp2:k = linseg:k(0, 0.1, 0, 0.1, 1, dur - 0.2, 1)     // Fade in the vibrato
  lfo2:k = oscili:k(ramp2, 1.5, 1)                        // LFO2 adds some complexity to the vibrato rate
  lfo1:k = oscili:k(0.004 * ramp2, 6 + lfo2, 1)           // LFO1 is for the vibrato

  ktim1:k = itim1 * (1 + lfo1)                            // Generate delay times
  ktim2:k = itim2 * (1 + lfo1)

  // compressors
  arms1:k = rms(flt1)                                     // Find rms level
  ampn1:k = arms1 / 60000                                 // Normalize rms level 0-1.
  comp1:k = tablei:k(ampn1, tabc, 1, 0)                   // Look up compression value in table

  arms2:k = rms(flt2)                                     // Find rms level
  ampn2:k = arms2 / 60000                                 // Normalize rms level 0-1.
  comp2:k = tablei:k(ampn2, tabc, 1, 0)                   // Look up compression value in table

  // variable delay waveguides
  del1:a = vdelay(sig + kfdbk * flt1 * comp1 - kfdbk * flt2 * comp2, ktim1, itim1 * 2) // Loop 1
  del2:a = vdelay(sig - kfdbk * flt1 * comp1 + kfdbk * flt2 * comp2, ktim2, itim2 * 2) // Loop 2

  flt1 = butterlp(del1, kfco1)                            // Filter before feeding back
  flt2 = butterlp(del2, fco2)

  aout:a = butterhp(flt1 / 8, 40)                         // Take off the DC offset I have seen noise related
  // to this opcode on an SGI

  outs (aout * sqrt(ipan) * kamp) / 32768, (aout * sqrt(1 - ipan) * kamp) / 32768 // Pan, Declick and output

endin
</CsInstruments>
<CsScore>
// WGSYNTH BY HANS MIKELSON
// C SCALES
//     sta   dur  amp  fdback  accent  fco1  fco2  pitch1  pitch2  pan  detune  decay
// I10  0.0   1    2    .5      1.5     4     1     5.00    1.3333  .5   .000    .02
// i10 + 1 . . . . . 5.02 . . . .
// i10 . 1 . . . . . 5.04 . . . .
// i10 . 1 . . . . . 5.05 . . . .
// i10 . 1 . . . . . 5.07 . . . .
// i10 . 1 . . . . . 5.09 . . . .
// i10 . 1 . . . . . 5.11 . . . .
//i10 .   2  . .  .   . . 6.00 .      .  .    .
i 10  0.0 .5 2 .5 1.5 4 1 6.07 1.3333 .5 .000 .02
i 10  +   1  . .  .   . . 7.00 .      .  .    .
i 10  .   2  . .  .   . . 7.03 .      .  .    .
// i10 . 1 . . . . . 6.05 . . . .
// i10 . 1 . . . . . 6.07 . . . .
// i10 . 1 . . . . . 6.09 . . . .
// i10 . 1 . . . . . 6.11 . . . .
// i10 . 2 . . . . . 7.00 . . . .
// I10 18.0   1    2    .5      1.5     4     1     7.00    1.3333  .5   .000    .02
// i10 + 1 . . . . . 7.02 . . . .
// i10 . 1 . . . . . 7.04 . . . .
// i10 . 1 . . . . . 7.05 . . . .
// i10 . 1 . . . . . 7.07 . . . .
// i10 . 1 . . . . . 7.09 . . . .
// i10 . 1 . . . . . 7.11 . . . .
// i10 . 2 . . . . . 8.00 . . . .
// I10  6.0   2    1    1.3     4       8000  6000  6.00    1.5     1    .001    .02
// I10  6.0   2    1    1.3     .       8000  6000  6.00    .       0    .004    .
// I10  6.0   2    1    1.4     .       4000  3000  5.07    .       1    .003    .
// I10  6.0   2    1    1.4     .       4000  3000  5.07    .       0   -.004    .
// I10  6.0   2    1    1.15    .      16000 12000  7.00    .       1   -.002    .
// I10  6.0   2    1    1.15    .      16000 12000  7.00    .       0    .004    .
</CsScore>
</CsoundSynthesizer>
