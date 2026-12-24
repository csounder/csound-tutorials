<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-rotorlsl-modern.csd: Organ, Rotor and Foot Switch
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .02, .01)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, 0, .2, 0, .1, 0, .05, 0, .02)
Tab3@global:i = ftgen(3, 0, 1024, 8, .95, 24, .85, 24, 1, 24, .85, 24, 1, 24, .85, 248, .9, 72, .8, 72, 1, 72, .8, 72, .9, 248, .85, 24, 1, 24, .85, 24, 1, 24, .85, 24, .95)
Tab4@global:i = ftgen(4, 0, 1024, 8, .95, 48, .85, 96, .75, 240, .8, 64, 1, 128, 1, 64, .8, 240, .75, 96, .85, 48, .95)
Tab5@global:i = ftgen(5, 0, 8192, 8, -.8, 336, -.78, 800, -.7, 5920, .7, 800, .78, 336, .8)
Tab7@global:i = ftgen(7, 0, 256, 7, 0, 256, 1)

// Tone Wheel Organ with Rotating Speaker

// Shaft
instr 5
  gphase@global:k = oscil:k(1, p4, 7)
endin

// Global Rotorspeed/Drawbar Initialization

instr 1
  gspeedf@global:i = p4
  gsubfund@global:k init p5
  gsub3rd@global:k init p6
  gfund@global:k init p7
  g2nd@global:k init p8
  g3rd@global:k init p9
  g4th@global:k init p10
  g5th@global:k init p11
  g6th@global:k init p12
  g8th@global:k init p13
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
  // iphase   init  p2                      ;Continuous phase change based on p2
  key:i = 12 * int(p5 - 6) + 100 * (p5 - 6)               // Keyboard key pressed.
  fqc:i = cpspch(p5)                                      // Convert to cycles/sec.
  wheel1:i = ((key - 12) > 12 ? 1 : 2)                    // The lower 12 tone wheels have
  wheel2:i = ((key + 7) > 12 ? 1 : 2)                     // increased odd harmonic content.
  wheel3:i = (key > 12 ? 1 : 2)
  wheel4:i = 1

  env:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)   // Amplitude envelope.

  subfund:a = oscil:a(gsubfund, 0.5 * fqc, wheel1, i(gphase) / (key - 12)) // The organ tone is
  sub3rd:a = oscil:a(gsub3rd, 1.4983 * fqc, wheel2, i(gphase) / (key + 7)) // made from adding
  fund:a = oscil:a(gfund, fqc, wheel3, i(gphase) / key)   // the weighted output
  a2nd:a = oscil:a(g2nd, 2 * fqc, wheel4, i(gphase) / (key + 12)) // of 9 equal temperament
  a3rd:a = oscil:a(g3rd, 2.9966 * fqc, wheel4, i(gphase) / (key + 19)) // tone wheels.
  a4th:a = oscil:a(g4th, 4 * fqc, wheel4, i(gphase) / (key + 24))
  a5th:a = oscil:a(g5th, 5.0397 * fqc, wheel4, i(gphase) / (key + 28))
  a6th:a = oscil:a(g6th, 5.9932 * fqc, wheel4, i(gphase) / (key + 31))
  a8th:a = oscil:a(g8th, 8 * fqc, wheel4, i(gphase) / (key + 36))

  gorgan = gorgan + env * (subfund + sub3rd + fund + a2nd + a3rd + a4th + a5th + a6th + a8th)

endin

// Rotating Speaker
instr 4

  offf:i = p4
  sep:i = p5                                              // Phase separation between right and left
  radius:i = 0.00025                                      // Radius of the rotating horn.
  radlow:i = 0.00035                                      // Radius of the rotating scoop.
  deleng:i = 0.02                                         // Length of delay line.

  sig:a = gorgan                                          // Global input from organ

  sig = sig / 40000                                       // Distortion effect using waveshaping.
  aclip:a = tablei:a(sig, 5, 1, 0.5)                      // A lazy "S" curve, use table 6 for increased
  aclip = aclip * 16000                                   // distortion.

  leslie:a delayr deleng, 1                               // Put "clipped" signal into a delay line.

  oscl:k = oscil:k(1, genv, 1, offf)                      // Doppler effect is the result
  oscr:k = oscil:k(1, genv, 1, offf + sep)                // of delay taps oscillating
  dopl:k = deleng / 2 - oscl * radius                     // through the delay line. Left
  dopr:k = deleng / 2 - oscr * radius                     // and right are slightly out of phase
  left:a = deltapi(dopl)                                  // to simulate separation between ears
  right:a = deltapi(dopr)                                 // or microphones

  oscllow:k = oscil:k(1, genvlow, 1, offf)                // Doppler effect for the
  oscrlow:k = oscil:k(1, genvlow, 1, offf + sep)          // lower frequencies.
  dopllow:k = deleng / 2 - oscllow * radlow
  doprlow:k = deleng / 2 - oscrlow * radlow
  leftlow:a = deltapi(dopllow)
  rightlow:a = deltapi(doprlow)
  delayw aclip

  lfhi:a = butterbp(left, 5000, 4000)                     // Divide the frequency into three
  rfhi:a = butterbp(right, 5000, 4000)                    // groups and modulate each with a
  lfmid:a = butterbp(left, 2000, 1500)                    // different width pulse to account
  rfmid:a = butterbp(right, 2000, 1500)                   // for different dispersion
  lflow:a = butterlp(leftlow, 500)                        // of different frequencies.
  rflow:a = butterlp(rightlow, 500)

  flohi:k = oscil:k(1, genv, 3, offf)
  frohi:k = oscil:k(1, genv, 3, offf + sep)
  flomid:k = oscil:k(1, genv, 4, offf)
  fromid:k = oscil:k(1, genv, 4, offf + sep)

  // Amplitude Effect on Lower Speaker
  alosc:k = oscllow * 0.4 + 1
  arosc:k = oscrlow * 0.4 + 1

  // Add all frequency ranges and output the result.
  outs (lfhi * flohi + 2 * lfmid * flomid + lflow * alosc) / 32768, (rfhi * frohi + 2 * rfmid * fromid + rflow * arosc) / 32768

  gorgan = 0

endin
</CsInstruments>
<CsScore>
// Tone wheel organ with rotating speaker rev. 3
// BY HANS MIKELSON 6/1/97

// GEN FUNCTIONS
// SINE

// ROTATING SPEAKER FILTER ENVELOPES
// DEFLECTORS REMOVED
// F3   0    1024   8  .2    440 .4 72 1 72 .4  440 .2
// F4   0    1024   8  .4    320 .6 64 1 256 1   64  .6 320 .4
// WITH DEFLECTORS

// DISTORTION TABLES
// SLIGHT DISTORTION
// HEAVY DISTORTION
// F5 0 8192   8 -.8 336 -.76 3000 -.7 1520 .7 3000 .76 336 .8

// CENTRAL SHAFT TABLE

// Score

t 0 200

// TONE WHEEL ORGAN
// Initializes global variables and drawbars.
// Speed SubFund Sub3rd Fund 2nd 3rd 4th 5th 6th 8th
i 1 0  1 1 8 8 8 8 3 2 1 0 4
i 1 17 1 1 8 4 8 3 1 1 0 . 3

// ROTOR ORGAN CENTRAL SHAFT
//  Start Dur Frqc
i 5 0     52  1

// ROTATING SPEAKER START/STOP
//ins sta  dur speed
i 2   0    6   1
i 2   +    6   10
i 2   .    12  1
i 2   .    6   10
i 2   35.7 6   1

//  Start Dur  Amp Pitch
i 3 0     6    200 8.04
i 3 0     6    .   8.11
i 3 0     6    .   9.02
i 3 6     1    .   8.04
i 3 6     1    .   8.11
i 3 6     1    .   9.04
i 3 7     1    .   8.04
i 3 7     1    .   8.11
i 3 7     1    .   9.02
i 3 8     1    .   8.04
i 3 8     1    .   8.09
i 3 8     1    .   9.01
i 3 9     8    .   8.04
i 3 9     8    .   8.08
i 3 9     8    .   8.11
i 3 17    16   200 10.04
i 3 33    .2   200 10.02
i 3 33.1  .2   200 10.00
i 3 33.2  .2   200 9.11
i 3 33.3  .2   200 9.09
i 3 33.4  .2   200 9.07
i 3 33.5  .2   200 9.05
i 3 33.6  .2   200 9.04
i 3 33.7  .2   200 9.02
i 3 33.8  .2   200 9.00
i 3 33.9  .2   200 8.11
i 3 34.0  .2   200 8.09
i 3 34.1  .2   200 8.07
i 3 34.2  .2   200 8.05
i 3 34.3  .2   200 8.04
i 3 34.4  .2   200 8.02
i 3 34.5  .2   200 8.00
i 3 34.6  .2   200 7.11
i 3 34.7  .2   200 7.09
i 3 34.8  .2   200 7.07
i 3 34.9  .2   200 7.05
i 3 35.0  .2   200 7.04
i 3 35.1  .2   200 7.02
i 3 35.2  .2   200 7.00
i 3 35.3  .2   200 6.11
i 3 35.4  .2   200 6.09
i 3 35.5  .2   200 6.07
i 3 35.6  .2   200 6.05
i 3 35.7  16.3 200 6.04

// ROTATING SPEAKER
//  Start Dur  Offset Sep
i 4 0     52.2 .5     .1
</CsScore>
</CsoundSynthesizer>
