<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-delay-modern.csd: Five Kinds of Delay
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -8, .2, 3, .6, 5, 1)
Tab3@global:i = ftgen(3, 0, 8, -8, 1, 2, .4, 6, .1)

// some simple delay examples
// coded by hans mikelson
// june 25, 1999
zakinit 50, 50
gsig@global:a init 0

// plucked instrument
instr 1

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  fqc:i = cpspch(p5)             // Pitch
  ioutch:i = p6                  // Output channel
  panl:i = sqrt(p7)              // Pan left
  panr:i = sqrt(1 - p7)          // Pan right

  aamp:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope

  sig:a = pluck(iamp, fqc, fqc, 0, 1) // Generate a plucked tone

  aout:a = sig * aamp
  outs aout * panl, aout * panr  // Output stereo
  zawm aout, ioutch              // Mix to the Zak channel

endin

// plucked instrument with stereo delay
instr 2

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  fqc:i = cpspch(p5)             // Pitch
  ioutch:i = p6                  // Output channel
  stdel:i = p7                   // Stereo delay

  aamp:a = linseg:a(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick envelope

  sig:a = pluck(iamp, fqc, fqc, 0, 1) // Generate a plucked tone
  // asig fmwurlie  iamp, ifqc, 1, 1.2, .02, .6, 1, 1, 1, 1, 1

  aout:a = sig * aamp
  del:a = delay(aout, stdel)     // Delay 30 msec.
  outs aout, del * aamp          // Output stereo

endin

// simple delay
instr 10

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  time:i = p5                    // Delay time
  iinch:i = p6                   // Input channel

  aamp:a = linseg:a(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Declick envelope

  sig:a = zar(iinch)             // Read from the zak channel
  del:a = delay(sig, time)       // Delay the signal
  outs del * aamp, del * aamp    // Output the delayed signal

endin

// simple delay with feedback
instr 11

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  time:i = p5                    // Delay time
  fdbk:i = p6                    // Feedback amount
  iinch:i = p7                   // Input channel
  del:a init 0                   // Initialize adel to zero

  aamp:a = linseg:a(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Declick envelope

  sig:a = zar(iinch)             // Read from the zak channel
  del = delay(sig + del * fdbk, time) // Delay the signal
  outs del * aamp, del * aamp    // Output the delayed signal

endin

// multitap delay
instr 13

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  time:i = p5                    // Delay time
  iinch:i = p6                   // Input channel
  tabt:i = p7                    // Deltap time table
  tabv:i = p8                    // Deltap volume table

  aamp:a = linseg:a(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Declick envelope

  sig:a = zar(iinch)             // Read from the zak channel

  tmp:a delayr time              // Read the delay line

  it0:i = table:i(0, tabt)       // Delay time 0
  it1:i = table:i(1, tabt)       // Delay time 1
  it2:i = table:i(2, tabt)       // Delay time 2
  it3:i = table:i(3, tabt)       // Delay time 3
  it4:i = table:i(4, tabt)       // Delay time 4
  it5:i = table:i(5, tabt)       // Delay time 5
  it6:i = table:i(6, tabt)       // Delay time 6
  it7:i = table:i(7, tabt)       // Delay time 7

  iv0:i = table:i(0, tabv)       // Delay 0 volume
  iv1:i = table:i(1, tabv)       // Delay 1 volume
  iv2:i = table:i(2, tabv)       // Delay 2 volume
  iv3:i = table:i(3, tabv)       // Delay 3 volume
  iv4:i = table:i(4, tabv)       // Delay 4 volume
  iv5:i = table:i(5, tabv)       // Delay 5 volume
  iv6:i = table:i(6, tabv)       // Delay 6 volume
  iv7:i = table:i(7, tabv)       // Delay 7 volume

  at0:a = deltap(it0)            // Delay tap 0
  at1:a = deltap(it1)            // Delay tap 1
  at2:a = deltap(it2)            // Delay tap 2
  at3:a = deltap(it3)            // Delay tap 3
  at4:a = deltap(it4)            // Delay tap 4
  at5:a = deltap(it5)            // Delay tap 5
  at6:a = deltap(it6)            // Delay tap 6
  at7:a = deltap(it7)            // Delay tap 7

  delayw sig * aamp              // Write to the delay line

  // Add up the delays and scale by the volumes
  del:a = at0 * iv0 + at1 * iv1 + at2 * iv2 + at3 * iv3 + at4 * iv4 + at5 * iv5 + at6 * iv6 + at7 * iv7

  outs del * aamp, del * aamp    // Output the delayed signal

endin

// stereo delay with feedback
instr 14

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  timl:i = p5                    // Left delay time
  fdbkl:i = p6                   // Left feedback
  timr:i = p7                    // Right delay time
  fdbkr:i = p8                   // Right feedback
  nchl:i = p9                    // Left input
  nchr:i = p10                   // Right input

  dell:a init 0                  // Initialize adel to zero
  delr:a init 0                  // Initialize adel to zero

  aamp:a = linseg:a(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Declick envelope

  sigl:a = zar(nchl)             // Read the left channel
  sigr:a = zar(nchr)             // Read the right channel

  dell = delay(sigl + dell * fdbkl, timl) // Delay the signal
  delr = delay(sigr + delr * fdbkr, timr) // Delay the signal

  outs dell * aamp, delr * aamp  // Output the delayed signal

endin

// stereo delay with feedback and cross-feedback
instr 15

  dur:i = p3                     // Duration
  iamp:i = p4                    // Amplitude
  timl:i = p5                    // Left delay time
  fdbkl:i = p6                   // Left feedback
  xfbl:i = p7                    // Left cross feedback
  timr:i = p8                    // Right delay time
  fdbkr:i = p9                   // Right feedback
  xfbr:i = p10                   // Right cross feedback
  nchl:i = p11                   // Left input
  nchr:i = p12                   // Right input

  dell:a init 0                  // Initialize adel to zero
  delr:a init 0                  // Initialize adel to zero

  aamp:a = linseg:a(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // Declick envelope

  sigl:a = zar(nchl)             // Read the left channel
  sigr:a = zar(nchr)             // Read the right channel

  savl:a = dell                  // Save the left delay for cross feedback
  dell = delay(sigl + dell * fdbkl + delr * xfbl, timl) // Delay the signal
  delr = delay(sigr + delr * fdbkr + savl * xfbr, timr) // Delay the signal

  outs dell * aamp, delr * aamp  // Output the delayed signal

endin

// clear ZAK
instr 99
  zacl 0, 50                     // Clear the audio channels
  zkcl 0, 50                     // Clear the control channels
endin
</CsInstruments>
<CsScore>
// SECTION 1 SIMPLE DELAY
// Pluck
//  Sta Dur Amp  Pitch OutCh Pan
i 1 0   .25 .458 8.00  1     .5
i 1 +   .25 .    8.07  .     .
i 1 .   .5  .    8.04  .     .

i 1 . .25 . 8.05 . .
i 1 . .25 . 8.07 . .
i 1 . .5  . 8.00 . .

// SIMPLE DELAY
//   Sta Dur Amp Time InCh
i 10 0   3   .5  .5   1

// Clear Zak
//     Sta  Dur
i 99 0 3
s

// SECTION 2 SLAP BACK ECHO
// Pluck
//  Sta Dur Amp  Pitch OutCh Pan
i 1 0   .25 .458 8.00  1     .5
i 1 +   .25 .    8.07  .     .
i 1 .   .5  .    8.04  .     .

i 1 . .25 . 8.05 . .
i 1 . .25 . 8.08 . .
i 1 . .5  . 8.00 . .

// SIMPLE DELAY
//   Sta Dur Amp Time InCh
i 10 0   3   .9  .1   1

// CLEAR ZAK
//     Sta  Dur
i 99 0 3
s

// SECTION 3 DELAY WITH FEEDBACK

// Pluck
//  Sta Dur Amp  Pitch OutCh Pan
i 1 0   .25 .458 8.00  1     .5
i 1 +   .25 .    8.07  .     .
i 1 .   .5  .    8.04  .     .

i 1 . .25 . 8.05 . .
i 1 . .25 . 8.10 . .
i 1 . .5  . 8.00 . .

//   Sta Dur Amp Time Fdbk InCh
i 11 0   4   .5  .5   .5   1

// CLEAR ZAK
//     Sta  Dur
i 99 0 4
s

// Section 4 delay used for stereo doubling
// Pluck
//  Sta Dur Amp  Pitch OutCh Delay
i 2 0   .25 .458 8.04  1     .030
i 2 +   .25 .    8.05  .     .
i 2 .   .25 .    8.07  .     .
i 2 .   .25 .    8.08  .     .100
i 2 .   .25 .    8.07  .     .
i 2 .   .5  .    9.00  .     .
s

// SECTION 5 MULTITAP DELAY

// Pluck
//  Sta Dur Amp  Pitch OutCh Pan
i 1 0   .25 .458 8.00  1     .5
i 1 1   .25 .    8.07  .     .
i 1 2   .5  .    8.04  .     .

// MULTITAP DELAY
//   Sta Dur Amp MaxTime InCh TapTimTab TapVolTab
i 13 0   4   1   2       1    2         3

// CLEAR ZAK
//     Sta  Dur
i 99 0 4
s

// SECTION 6 STEREO DELAY WITH FEEDBACK
// Pluck
//  Sta Dur Amp  Pitch OutCh Pan
i 1 0   .25 .458 8.00  1     1
i 1 +   .25 .    8.07  .     .
i 1 .   .5  .    8.04  .     .

i 1 0 .25 .458 8.05 2 0
i 1 + .25 .    8.08 . .
i 1 . .5  .    8.00 . .

//   Sta Dur Amp TimL FdbkL TimR FdbkR InChL InChR
i 14 0   4   .8  .5   .5    .8   .4    1     2

// CLEAR ZAK
//     Sta  Dur
i 99 0 4
s

// Section 7 stereo delay with cross feedback
// Pluck
//  Sta Dur Amp  Pitch OutCh Pan
i 1 0   .2  .458 8.00  1     0
i 1 1   .2  .458 8.07  2     1
i 1 2   .2  .458 8.03  2     1
i 1 3   .2  .458 8.05  2     1

//   Sta Dur Amp TimL FdbkL XFdbkL TimR FdbkR XFdbkR InChL InChR
i 15 0   6   .8  .2   0     .8     .2   0     .8     1     2

// CLEAR ZAK
//     Sta  Dur
i 99 0 6
</CsScore>
</CsoundSynthesizer>
