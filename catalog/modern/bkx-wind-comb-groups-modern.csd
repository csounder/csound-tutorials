<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-comb-groups-modern.csd: Ten Combs in Parallel
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -9, 1, 1.000, 0)  // sine wave
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)  // filter cutoff table
Tab3@global:i = ftgen(3, 0, 64, -2, 0, 11, 22, 29, 42, 57, 76, 93, 111, 131, 152, 171, 191, 211, 239, 258, 275, 297, 311)  // instr wt# table
Tab4@global:i = ftgen(4, 0, 5, -9, 1, 0.0, 0)  // zero-amp sine wave
Tab29@global:i = ftgen(29, 0, 16384, -17, 0, 0, 355, 1, 503, 2, 888, 3)  // oboe wavetables
Tab30@global:i = ftgen(30, 0, 64, -2, 31, 32, 33, 4.683, 34, 35, 36, 6.794, 37, 38, 39, 3.331, 40, 41, 4, 1.369)
Tab31@global:i = ftgen(31, 0, 4097, -9, 2, 0.929, 0, 3, 0.953, 0)
Tab32@global:i = ftgen(32, 0, 4097, -9, 4, 0.881, 0, 5, 1.443, 0, 6, 0.676, 0, 7, 0.257, 0)
Tab33@global:i = ftgen(33, 0, 4097, -9, 8, 0.198, 0, 9, 0.100, 0, 10, 0.081, 0, 11, 0.113, 0, 12, 0.049, 0, 13, 0.092, 0, 14, 0.071, 0, 15, 0.038, 0)
Tab34@global:i = ftgen(34, 0, 4097, -9, 2, 1.460, 0, 3, 2.713, 0)
Tab35@global:i = ftgen(35, 0, 4097, -9, 4, 1.360, 0, 5, 1.192, 0, 6, 0.615, 0, 7, 0.256, 0)
Tab36@global:i = ftgen(36, 0, 4097, -9, 8, 0.228, 0, 9, 0.320, 0, 10, 0.158, 0, 11, 0.063, 0, 12, 0.039, 0, 13, 0.062, 0, 14, 0.047)
Tab37@global:i = ftgen(37, 0, 4097, -9, 2, 1.386, 0, 3, 1.370, 0)
Tab38@global:i = ftgen(38, 0, 4097, -9, 4, 0.360, 0, 5, 0.116, 0, 6, 0.106, 0, 7, 0.201, 0)
Tab39@global:i = ftgen(39, 0, 4097, -9, 8, 0.037, 0, 9, 0.019, 0)
Tab40@global:i = ftgen(40, 0, 4097, -9, 2, 0.646, 0, 3, 0.034, 0)
Tab41@global:i = ftgen(41, 0, 4097, -9, 4, 0.136, 0, 5, 0.026, 0)

// comb3.orc (in the global subdirectory on the CD-ROM)

// instr 84 - general wavetable wind instrument going to comb filter 3
// instr 184-193 - group of global comb filters (comb filter 3)

gseed@global:i = 0.5
gwtsin@global:i = 1
gcomb3a@global:a init 0
gcomb3b@global:a init 0
gcomb3c@global:a init 0
gcomb3d@global:a init 0
gcomb3e@global:a init 0
gcomb3f@global:a init 0
gcomb3g@global:a init 0
gcomb3h@global:a init 0
gcomb3i@global:a init 0
gcomb3j@global:a init 0
instr 84                           // general wind instrument going to comb filter 3
  // parameters
  // p4 overall amplitude scaling factor
  // p5 pitch in Hertz
  // p6 percent vibrato depth, recommended values in range [0, 1]
  // 0 = no vibrato, 1 = 1% vibrato depth
  // p7 attack time in seconds, recommended values in range [.03, .1]
  // p8 decay time in seconds, recommended values in range [.04, .2]
  // p9 overall brightness / filter cutoff factor
  // 1 -> least bright / lowest filter cutoff frequency (40 Hz)
  // 9 -> brightest / highest filter cutoff frequency (10,240Hz)
  // p10 wind instrument number (1 = piccolo, 2 = flute, etc.)
  // ___________________________________________________________; initial variables
  dur:i = p3                       // duration
  amp:i = p4                       // overall amplitude scaling factor
  ifreq:i = p5                     // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0) // vibrato depth relative to fund. freq
  att:i = p7                       // attack time
  dec:i = p8                       // decay time
  brite:i = tablei:i(p9, 2)        // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)       // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005  // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                  // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno) // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                       // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2) // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd            // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2) // time-varying vibrato rate
  vib:k = oscil:k(kvibd, vibrat, 1)
  kfreq:k = ifreq + vib
  // ___________________________________________________________; amplitude envelopes
  mp1:a = linseg:a(0, 0.001, 0, 0.5 * att, 0.5, 0.5 * att, 0.9, 0.5 * sus, 1, 0.5 * sus, 0.9, 0.5 * dec, 0.3, 0.5 * dec, 0, 1, 0)
  mp2:a = mp1 * mp1
  mp3:a = mp2 * mp1
  mp4:a = mp3 * mp1
  // ___________________________________________________________; wavetable lookup
  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  awt4:a = oscili:a(mp4, kfreq, iwt4, phase)
  sig:a = (awt1 + awt2 + awt3 + awt4) * amp / norm
  filt:a = tone(sig, brite)        // lowpass filter for brightness control
  sig = balance(filt, sig)
  gcomb3a = gcomb3a + sig          // send signal to global comb filter 3
  gcomb3b = gcomb3b + sig          // send signal to global comb filter 3
  gcomb3c = gcomb3c + sig          // send signal to global comb filter 3
  gcomb3d = gcomb3d + sig          // send signal to global comb filter 3
  gcomb3e = gcomb3e + sig          // send signal to global comb filter 3
  gcomb3f = gcomb3f + sig          // send signal to global comb filter 3
  gcomb3g = gcomb3g + sig          // send signal to global comb filter 3
  gcomb3h = gcomb3h + sig          // send signal to global comb filter 3
  gcomb3i = gcomb3i + sig          // send signal to global comb filter 3
  gcomb3j = gcomb3j + sig          // send signal to global comb filter 3
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 184                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3a, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3a) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3a) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3a = 0
endin

instr 185                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3b, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3b) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3b) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3b = 0
endin

instr 186                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3c, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3c) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3c) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3c = 0
endin

instr 187                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3d, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3d) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3d) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3d = 0
endin

instr 188                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3e, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3e) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3e) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3e = 0
endin

instr 189                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3f, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3f) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3f) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3f = 0
endin

instr 190                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3g, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3g) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3g) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3g = 0
endin

instr 191                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3h, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3h) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3h) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3h = 0
endin

instr 192                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3i, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3i) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3i) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3i = 0
endin

instr 193                          // global comb filter 3
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 "fundamental frequency" of the comb filter (p5*p13 is frequency of the comb filter)
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p8 initial highpass filter cutoff frequency
  // p9 ending highpass filter cutoff frequency
  // p10 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p11 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p12 percent duration of fade in
  // (e.g., .1 means fade the note in for 10% of the note duration, and fade out over the rest of the duration)
  // p13 "harmonic number" of the comb filter (p5*p13 is frequency of the comb filter)

  dur:i = p3
  amp:i = p4                       // set attenuation for output signal
  ifreq:i = p5 * p13               // frequency for comb filter
  ring:i = p6                      // set ring time for comb filter
  icomb:i = p7                     // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb               // original signal is the rest
  loop:i = 1 / ifreq               // loop time (loop time is 1/freq)
  filt1:i = p8                     // initial HP filter cutoff frequency
  ifilt2:i = p9                    // ending filter cutoff frequency
  p10 = (p10 <= 0 ? 0.001 : p10)   // check for 0 values and fix them
  p11 = (p11 <= 0 ? 0.001 : p11)   // check for 0 values and fix them
  wait:i = p10 * dur               // duration of wait before cutoff gliss
  gliss:i = p11 * dur              // duration of cutoff gliss
  if (wait + gliss < dur) goto comb3a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb3a:
  stay:i = dur - (wait + gliss)    // hold for remainder of note
  p12 = (p12 <= 0 ? 0.001 : p12)   // check for values between 0 and 1
  p12 = (p12 >= 1 ? 0.99 : p12)
  attack:i = p12 * dur             // duration of fade in
  decay:i = dur - attack

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb3j, kfreq)   // HP filter
  afilt2:a = atone(filt, kfreq)    // HP filter
  bal:a = balance(afilt2, gcomb3j) // balance amplitude

  acomb:a = comb(bal, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb3j) + (icomb * acomb)
  env:a = linseg:a(0, attack, 1, decay, 0, 1, 0) // fade signal in and out
  outall amp * env * sig           // output original and comb signals
  gcomb3j = 0
endin
</CsInstruments>
<CsScore>
// comb3.sco - i184-i193 used as a group (in the global subdirectory on the CD-ROM)
// Bach's Fugue #2 in C Minor for oboe duet

t 0 80
// P1   p2       p3      p4     p5        p6      p7      p8      p9  p10
//      start    dur     amp    Hertz     vibr    att     dec     br  in#
// bar 1
i 84 1.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 84 1.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 84 2.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 84 2.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 84 3.000 0.550 .275 418.560 0.700 0.045 0.150 9 3
i 84 3.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 84 3.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 84 4.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 84 4.500 0.550 .22  588.600 0.700 0.045 0.150 9 3
// bar 2
i 84 5.000 0.550 .305 392.400 0.700 0.045 0.150 9 3
i 84 5.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 84 5.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 84 6.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 84 6.500 0.550 .22  588.600 0.700 0.045 0.150 9 3
i 84 7.000 0.300 .275 348.800 0.700 0.045 0.150 9 3
i 84 7.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 84 7.500 1.050 .22  418.560 0.700 0.045 0.150 9 3
i 84 8.500 0.300 .22  392.400 0.700 0.045 0.150 9 3
i 84 8.750 0.300 .198 348.800 0.700 0.045 0.150 9 3
// bar 3 (upper)
i 84 9.500  0.300 .22  784.800 0.700 0.045 0.150 9 3
i 84 9.750  0.300 .198 744.107 0.700 0.045 0.150 9 3
i 84 10.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 84 10.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
i 84 11.000 0.550 .275 627.840 0.700 0.045 0.150 9 3
i 84 11.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 84 11.750 0.300 .198 744.107 0.700 0.045 0.150 9 3
i 84 12.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 84 12.500 0.550 .22  872.000 0.700 0.045 0.150 9 3
// bar 3 (lower)
i 84 9.000  0.300 .305 313.920 0.700 0.045 0.150 9 3
i 84 9.250  0.300 .198 523.200 0.700 0.045 0.150 9 3
i 84 9.500  0.300 .22  490.500 0.700 0.045 0.150 9 3
i 84 9.750  0.300 .198 436.000 0.700 0.045 0.150 9 3
i 84 10.000 0.300 .247 392.400 0.700 0.045 0.150 9 3
i 84 10.250 0.300 .198 348.800 0.700 0.045 0.150 9 3
i 84 10.500 0.300 .22  313.920 0.700 0.045 0.150 9 3
i 84 10.750 0.300 .198 294.300 0.700 0.045 0.150 9 3
i 84 11.000 0.550 .275 261.600 0.700 0.045 0.150 9 3
i 84 11.500 0.550 .22  627.840 0.700 0.045 0.150 9 3
i 84 12.000 0.550 .247 588.600 0.700 0.045 0.150 9 3
i 84 12.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
// bar 4 (upper)
i 84 13.000 0.550 .305 588.600 0.700 0.045 0.150 9 3
i 84 13.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 84 13.750 0.300 .198 744.107 0.700 0.045 0.150 9 3
i 84 14.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 84 14.500 0.550 .22  872.000 0.700 0.045 0.150 9 3
i 84 15.000 0.300 .275 523.200 0.700 0.045 0.150 9 3
i 84 15.250 0.300 .198 588.600 0.700 0.045 0.150 9 3
i 84 15.500 1.050 .247 627.840 0.700 0.045 0.150 9 3
i 84 16.500 0.300 .22  588.600 0.700 0.045 0.150 9 3
i 84 16.750 0.300 .198 523.200 0.700 0.045 0.150 9 3
// bar 4 (lower)
i 84 13.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 84 13.500 0.550 .22  436.000 0.700 0.045 0.150 9 3
i 84 14.000 0.550 .247 470.080 0.700 0.045 0.150 9 3
i 84 14.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
i 84 15.000 0.550 .275 372.053 0.700 0.045 0.150 9 3
i 84 15.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 84 16.000 0.550 .247 436.000 0.700 0.045 0.150 9 3
i 84 16.500 0.550 .22  372.053 0.700 0.045 0.150 9 3
// bar 5 (upper)
i 84 17.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 84 17.500 0.300 .22  627.840 0.700 0.045 0.150 9 3
i 84 17.750 0.300 .198 588.600 0.700 0.045 0.150 9 3
i 84 18.000 0.550 .247 627.840 0.700 0.045 0.150 9 3
i 84 18.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 84 19.000 0.550 .275 418.560 0.700 0.045 0.150 9 3
i 84 19.500 0.300 .22  697.600 0.700 0.045 0.150 9 3
i 84 19.750 0.300 .198 627.840 0.700 0.045 0.150 9 3
i 84 20.000 0.550 .247 697.600 0.700 0.045 0.150 9 3
i 84 20.500 0.550 .22  436.000 0.700 0.045 0.150 9 3
// bar 5 (lower)
i 84 17.000 1.050 .305 392.400 0.700 0.045 0.150 9 3
i 84 18.250 0.300 .198 261.600 0.700 0.045 0.150 9 3
i 84 18.500 0.300 .22  294.300 0.700 0.045 0.150 9 3
i 84 18.750 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 84 19.000 0.300 .275 348.800 0.700 0.045 0.150 9 3
i 84 19.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 84 19.500 0.800 .22  418.560 0.700 0.045 0.150 9 3
i 84 20.250 0.300 .198 294.300 0.700 0.045 0.150 9 3
i 84 20.500 0.300 .22  313.920 0.700 0.045 0.150 9 3
i 84 20.750 0.300 .198 348.800 0.700 0.045 0.150 9 3
// bar 6 (upper)
i 84 21.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 84 21.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 84 21.750 0.300 .198 697.600 0.700 0.045 0.150 9 3
i 84 22.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 84 22.500 0.550 .22  490.500 0.700 0.045 0.150 9 3
i 84 23.000 0.550 .275 523.200 0.700 0.045 0.150 9 3
i 84 23.500 0.300 .22  588.600 0.700 0.045 0.150 9 3
i 84 23.750 0.300 .198 627.840 0.700 0.045 0.150 9 3
i 84 24.000 2.050 .247 697.600 0.700 0.045 0.150 9 3
// bar 6 (lower)
i 84 21.000 0.300 .305 392.400 0.700 0.045 0.150 9 3
i 84 21.250 0.300 .198 436.000 0.700 0.045 0.150 9 3
i 84 21.500 0.800 .22  470.080 0.700 0.045 0.150 9 3
i 84 22.250 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 84 22.500 0.300 .22  348.800 0.700 0.045 0.150 9 3
i 84 22.750 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 84 23.000 0.300 .275 418.560 0.700 0.045 0.150 9 3
i 84 23.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 84 23.500 0.300 .22  348.800 0.700 0.045 0.150 9 3
i 84 23.750 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 84 24.000 0.550 .247 294.300 0.700 0.045 0.150 9 3
i 84 24.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 84 24.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
// bar 7 (lower)
i 84 25.000 1.050 .305 523.200 0.700 0.045 0.150 9 3

// global comb filter 3
// (avoid note overlaps within the same instrument)
// P1    p2        p3       p4   p5       p6    p7     p8     p9     p10  p11    p12   p13
//    start   dur    amp combFrq ring %comb filt1 filt2 wait gliss attck harm
i 184 7.3000  1.3000 .15 246.9   .3   1     220   1975  .1   .8    .1    7
i 184 12.0000 1.0000 .15 246.9   .3   1     220   1975  .1   .8    .1    7
i 184 17.3000 1.3000 .15 246.9   .3   1     220   1975  .1   .8    .1    7
i 184 22.0000 1.3000 .15 246.9   .3   1     220   1975  .1   .8    .1    7

i 185 2.0000  1.0000 .15 246.9 .3 1 220 1975 .1 .8 .1 8
i 185 5.3000  1.3000 .15 246.9 .3 1 220 1975 .1 .8 .1 8
i 185 11.0000 1.0000 .15 246.9 .3 1 220 1975 .1 .8 .1 8
i 185 15.3000 1.3000 .15 246.9 .3 1 220 1975 .1 .8 .1 8
i 185 21.0000 1.0000 .15 246.9 .3 1 220 1975 .1 .8 .1 8

i 186 3.1300  1.0000 .15 246.9 .4 1 220 1975 .1 .8 .1 9
i 186 11.2000 1.7000 .15 246.9 .4 1 220 1975 .1 .8 .1 9
i 186 13.1300 1.0000 .15 246.9 .4 1 220 1975 .1 .8 .1 9
i 186 21.2000 1.7000 .15 246.9 .4 1 220 1975 .1 .8 .1 9
i 186 23.1300 1.0000 .15 246.9 .4 1 220 1975 .1 .8 .1 9

i 187 4.7200  .6000  .15 246.9 .5 1 220 1975 .1 .8 .1 10
i 187 11.0000 1.3000 .15 246.9 .5 1 220 1975 .1 .8 .1 10
i 187 14.7200 .6000  .15 246.9 .5 1 220 1975 .1 .8 .1 10
i 187 21.0000 1.3000 .15 246.9 .5 1 220 1975 .1 .8 .1 10

i 188 2.3000  1.0000 .15 246.9 .6 1 220 1975 .1 .8 .1 11
i 188 11.3000 1.0000 .15 246.9 .6 1 220 1975 .1 .8 .1 11
i 188 12.4200 .3000  .15 246.9 .6 1 220 1975 .1 .8 .1 11
i 188 21.3000 1.0000 .15 246.9 .6 1 220 1975 .1 .8 .1 11
i 188 22.4200 .3000  .15 246.9 .6 1 220 1975 .1 .8 .1 11

i 189 1.5000  1.3000 .15 246.9 .7 1 220 1975 .1 .8 .1 12
i 189 4.7300  1.3000 .15 246.9 .7 1 220 1975 .1 .8 .1 12
i 189 11.5000 1.3000 .15 246.9 .7 1 220 1975 .1 .8 .1 12
i 189 14.7300 1.3000 .15 246.9 .7 1 220 1975 .1 .8 .1 12
i 189 21.5000 1.3000 .15 246.9 .7 1 220 1975 .1 .8 .1 12

i 190 2.1000  1.0000 .15 246.9 .6 1 220 1975 .1 .8 .1 13
i 190 5.4500  .5000  .15 246.9 .6 1 220 1975 .1 .8 .1 13
i 190 11.1000 1.0000 .15 246.9 .6 1 220 1975 .1 .8 .1 13
i 190 15.4500 .5000  .15 246.9 .6 1 220 1975 .1 .8 .1 13
i 190 21.1000 1.0000 .15 246.9 .6 1 220 1975 .1 .8 .1 13

i 191 1.7000  1.4000 .15 246.9 .5 1 220 1975 .1 .8 .1 14
i 191 7.8400  .3000  .15 246.9 .5 1 220 1975 .1 .8 .1 14
i 191 11.7000 1.4000 .15 246.9 .5 1 220 1975 .1 .8 .1 14
i 191 17.8400 .3000  .15 246.9 .5 1 220 1975 .1 .8 .1 14
i 191 21.7000 1.4000 .15 246.9 .5 1 220 1975 .1 .8 .1 14

i 192 2.2000  1.0000 .15 246.9 .4 1 220 1975 .1 .8 .1 15
i 192 7.4300  1.6000 .15 246.9 .4 1 220 1975 .1 .8 .1 15
i 192 11.2000 1.0000 .15 246.9 .4 1 220 1975 .1 .8 .1 15
i 192 17.4300 1.6000 .15 246.9 .4 1 220 1975 .1 .8 .1 15
i 192 21.2000 1.0000 .15 246.9 .4 1 220 1975 .1 .8 .1 15
end
</CsScore>
</CsoundSynthesizer>
