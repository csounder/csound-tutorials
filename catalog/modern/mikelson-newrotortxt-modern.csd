<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newrotortxt-modern.csd: Organ and Rotor, Second Version
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .02, .01)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 0, .2, 0, .1, 0, .05, 0, .02)
Tab3@global:i = ftgen(3, 0, 256, 7, .2, 110, .4, 18, 1, 18, .4, 110, .2)
Tab4@global:i = ftgen(4, 0, 256, 7, .4, 80, .6, 16, 1, 64, 1, 16, .6, 80, .4)
Tab5@global:i = ftgen(5, 0, 8192, 8, -.8, 336, -.78, 800, -.7, 5920, .7, 800, .78, 336, .8)
Tab6@global:i = ftgen(6, 0, 8192, 8, -.8, 336, -.76, 3000, -.7, 1520, .7, 3000, .76, 336, .8)

// Tone Wheel Organ with Rotating Speaker

// Global initialization

instr 1
  gspeedf@global:i = p4                                   // Initialize rotor speed
endin

// This instrument acts as the foot switch controlling rotor speeds.
instr 2

  gspeedi@global:i = gspeedf                              // Save old speed
  gspeedf = p4                                            // update new speed

  genv@global:k = linseg:k(gspeedi * 0.8, 1, gspeedf * 0.8, 0.01, gspeedf * 0.8) // High freq. rotor acceleration
  genvlow@global:k = linseg:k(gspeedi * 0.7, 2, gspeedf * 0.7, 0.01, gspeedf * 0.7) // Low freq. rotor acceleration

endin

// Tone Wheel Organ
instr 3

  gorgan@global:a init 0                                  // Global send to speaker
  phase:i = p2                                            // Continuous phase change based on p2
  key:i = 12 * int(p5 - 6) + 100 * (p5 - 6)               // Keyboard key pressed.
  fqc:i = cpspch(p5)                                      // Convert to cycles/sec.
  wheel1:i = ((key - 12) > 12 ? 1 : 2)                    // The lower 12 tone wheels have
  wheel2:i = ((key + 7) > 12 ? 1 : 2)                     // increased odd harmonic content.
  wheel3:i = (key > 12 ? 1 : 2)
  wheel4:i = 1

  env:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)   // Amplitude envelope.

  subfund:a = oscil:a(p6, 0.5 * fqc, wheel1, phase / (key - 12)) // The organ tone is
  sub3rd:a = oscil:a(p7, 1.4983 * fqc, wheel2, phase / (key + 7)) // made from adding
  fund:a = oscil:a(p8, fqc, wheel3, phase / key)          // the weighted output
  a2nd:a = oscil:a(p9, 2 * fqc, wheel4, phase / (key + 12)) // of 9 equal temperament
  a3rd:a = oscil:a(p10, 2.9966 * fqc, wheel4, phase / (key + 19)) // tone wheels.
  a4th:a = oscil:a(p11, 4 * fqc, wheel4, phase / (key + 24))
  a5th:a = oscil:a(p12, 5.0397 * fqc, wheel4, phase / (key + 28))
  a6th:a = oscil:a(p13, 5.9932 * fqc, wheel4, phase / (key + 31))
  a8th:a = oscil:a(p14, 8 * fqc, wheel4, phase / (key + 36))

  gorgan = gorgan + env * (subfund + sub3rd + fund + a2nd + a3rd + a4th + a5th + a6th + a8th)

endin

// Rotating Speaker
instr 4

  ioff:i = p4
  sep:i = p5                                              // Phase separation between right and left
  radius:i = 0.00025                                      // Radius of the rotating horn.
  radlow:i = 0.00035                                      // Radius of the rotating scoop.
  deleng:i = 0.02                                         // Length of delay line.

  sig:a = gorgan                                          // Global input from organ

  sig = sig / 40000                                       // Distortion effect using waveshaping.
  aclip:a = tablei:a(sig, 5, 1, 0.5)                      // A lazy "S" curve, use table 6 for increased
  aclip = aclip * 16000                                   // distortion.

  leslie:a delayr deleng, 1                               // Put "clipped" signal into a delay line.

  oscl:k = oscil:k(1, genv, 1, ioff)                      // Doppler effect is the result
  oscr:k = oscil:k(1, genv, 1, ioff + sep)                // of delay taps oscillating
  dopl:k = deleng / 2 - oscl * radius                     // through the delay line. Left
  dopr:k = deleng / 2 - oscr * radius                     // and right are slightly out of phase
  left:a = deltapi(dopl)                                  // to simulate separation between ears
  right:a = deltapi(dopr)                                 // or microphones

  oscllow:k = oscil:k(1, genvlow, 1, ioff)                // Doppler effect for the
  oscrlow:k = oscil:k(1, genvlow, 1, ioff + sep)          // lower frequencies.
  dopllow:k = deleng / 2 - oscllow * radlow
  doprlow:k = deleng / 2 - oscrlow * radlow
  leftlow:a = deltapi(dopllow)
  rightlow:a = deltapi(doprlow)
  delayw aclip

  lfhi:a = butterbp(left, 8000, 3000)                     // Divide the frequency into three
  rfhi:a = butterbp(right, 8000, 3000)                    // groups and modulate each with a
  lfmid:a = butterbp(left, 3000, 2000)                    // different width pulse to account
  rfmid:a = butterbp(right, 3000, 2000)                   // for different dispersion
  lflow:a = butterlp(leftlow, 1000)                       // of different frequencies.
  rflow:a = butterlp(rightlow, 1000)

  flohi:k = oscil:k(1, genv, 3, ioff)
  frohi:k = oscil:k(1, genv, 3, ioff + sep)
  flomid:k = oscil:k(1, genv, 4, ioff)
  fromid:k = oscil:k(1, genv, 4, ioff + sep)

  // Amplitude Effect on Lower Speaker
  alosc:k = oscllow * 0.6 + 1
  arosc:k = oscrlow * 0.6 + 1

  // Add all frequency ranges and output the result.
  outs (lfhi * flohi + lfmid * flomid + lflow * alosc) / 32768, (rfhi * frohi + rfmid * fromid + rflow * arosc) / 32768

  gorgan = 0

endin
</CsInstruments>
<CsScore>
// Tone Wheel Organ with Rotating Speaker rev. 2
// by Hans Mikelson 2/18/97

// GEN functions
// Sine

// Rotating Speaker Filter Envelopes

// Distortion Tables

// score

t 0 200

// Tone Wheel Organ
// Initializes global variables
i 1 0 1 1

//ins sta dur speed
i 2   0   6   1
i 2   +   6   10
i 2   .   12  1
i 2   .   6   10

//  Start Dur Amp Pitch SubFund Sub3rd Fund 2nd 3rd 4th 5th 6th 8th
i 3 0     6   200 8.04  8       8      8    8   3   2   1   0   4
i 3 0     6   .   8.11  .       .      .    .   .   .   .   .   .
i 3 0     6   .   9.02  .       .      .    .   .   .   .   .   .
i 3 6     1   .   8.04  .       .      .    .   .   .   .   .   .
i 3 6     1   .   8.11  .       .      .    .   .   .   .   .   .
i 3 6     1   .   9.04  .       .      .    .   .   .   .   .   .
i 3 7     1   .   8.04  .       .      .    .   .   .   .   .   .
i 3 7     1   .   8.11  .       .      .    .   .   .   .   .   .
i 3 7     1   .   9.02  .       .      .    .   .   .   .   .   .
i 3 8     1   .   8.04  .       .      .    .   .   .   .   .   .
i 3 8     1   .   8.09  .       .      .    .   .   .   .   .   .
i 3 8     1   .   9.01  .       .      .    .   .   .   .   .   .
i 3 9     8   .   8.04  .       .      .    .   .   .   .   .   .
i 3 9     8   .   8.08  .       .      .    .   .   .   .   .   .
i 3 9     8   .   8.11  .       .      .    .   .   .   .   .   .
i 3 17    16  200 10.04 8       4      8    3   1   1   0   .   3
// I3   20   13   200    9.09   8       4     8    3   1   1   0   .   3
// I3   23   10   200    8.04   8       4     8    3   1   1   0   .   3
// I3   26   7    200    7.04   8       4     8    3   1   1   0   .   3

// Rotating Speaker
//  Start Dur  Offset Sep
i 4 0     33.2 .5     .1
</CsScore>
</CsoundSynthesizer>
