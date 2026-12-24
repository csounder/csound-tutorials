<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-dseq-library-modern.csd: Drum Machine Language: The Sounds
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8192, -7, -1, 4096, 1, 4096, -1)  // Triangle
Tab5@global:i = ftgen(5, 0, 8192, -7, 1, 200, 1, 0, -1, 7912, -1)
Tab15@global:i = ftgen(15, 0, 8192, 9, 1, 1, 90)
Tab19@global:i = ftgen(19, 0, 16, 2, 1, 7, 10, 7, 6, 5, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab20@global:i = ftgen(20, 0, 1024, 19, .5, .5, 270, .5)
Tab100@global:i = ftgen(100, 0, 8, -2, 4.02, 3, 32, 2, 0.2, 0.45)

// Instrument List

// instr dseq

instr 1

  spb:i = p3                     // Seconds per beat, set to 1 in score
  iinstr:i = p4                  // The instrument to generate events for
  thru1:i = p5                   // User parameter passed to iinstr
  thru2:i = p6                   // User parameter passed to iinstr
  thru3:i = p7                   // User parameter passed to iinstr
  thru4:i = p8                   // User parameter passed to iinstr
  thru5:i = p9                   // User parameter passed to iinstr
  Sphrase:S = strget(p10)        // dseq phrase to interpret
  length:i = strlen(Sphrase)     // Length of the pattern
  Sindex:i = 0                   // Points to the current string index
  time:i = 0                     // Relative postion of phrase, in beat time
  resolution:i = 1 / 16 * 4      // Defaults to a sixteenth note

  // Exit if empty string
  if (length == 0) igoto exit

  // For error messaging system
  messages:i = 1                 // Are messages turned on? 1 = on, 0 = off
  ispace:i = 0                   // Counts spaces for error messages

  // Converts all letters to lower case
  Sphrase = strlower(Sphrase)

  // Ascii ranges of hexadecimal characters
  c_0:i = strchar("0")
  c_9:i = strchar("9")
  c_a:i = strchar("a")
  c_f:i = strchar("f")

  // Calculate k-frame
  ikf:i = 1 / kr / spb

main_loop:
  // Read character from string
  Schar:S = strsub(Sphrase, Sindex, Sindex + 1)

  // Space " "
  compare:i = strcmp(Schar, " ")
  if (compare == 0) igoto main_space

  // Rest "."
  compare = strcmp(Schar, ".")
  if (compare == 0) igoto main_rest

  // Hexadecimal 0-f
  c_x:i = strchar(Schar)
  if ((c_x >= c_0 && c_x <= c_9) || (c_x >= c_a && c_x <= c_f)) igoto main_hexadecimal

  // Resolution "r"
  compare = strcmp(Schar, "r")
  if (compare == 0) igoto r_loop

  // Error
  igoto err_main_loop

main_space:
  // Do nothing, process next character
  igoto advanceSindex

main_rest:
  // Advance internal clock
  time = time + resolution

  // Process next character
  igoto advanceSindex

main_hexadecimal:
  // Convert hexadecimal character to a value between 0 and 15
  Svalue:S = strcat("0x", Schar)
  value:i = strtol(Svalue)

  // Schedule i-event
  schedule iinstr, time * spb, ikf, spb, resolution, value, thru1, thru2, thru3, thru4, thru5

  // Advance internal clock
  time = time + resolution

  // Process next character
  igoto advanceSindex

r_loop:
  // Clear resolution value string
  SrValue:S = strcpy("")

  // Read in next character from phrase
  Sindex = Sindex + 1
  Schar = strsub(Sphrase, Sindex, Sindex + 1)

  // Get ascii value of Schar
  c_x = strchar(Schar)

  // Integer 0-9
  if ((c_x >= c_0) && (c_x <= c_9)) igoto r_int

  // Error
  igoto err_d_loop

r_int:
  // Append string integer to SrValue
  SrValue = strcat(SrValue, Schar)

  // Get next character from phrase
  Sindex = Sindex + 1
  Schar = strsub(Sphrase, Sindex, Sindex + 1)

  // Space " "
  compare = strcmp(Schar, " ")
  if (compare == 0) igoto r_calculate

  // Integer 0-9
  c_x = strchar(Schar)
  if ((c_x >= c_0) && (c_x <= c_9)) igoto r_int

  // Triplet "t"
  compare = strcmp(Schar, "t")
  if (compare == 0) igoto r_triplet

  // Sub-divide "d"
  compare = strcmp(Schar, "d")
  if (compare == 0) igoto d_loop

  // Error
  igoto err_r_int

r_calculate:
  rInt:i = strtol(SrValue)       // Convert string to integer
  if (rInt == 0) igoto err_zero  // Error, value of zero not allowed
  resolution = 4 / rInt          // Change division of note

  // Process next character
  igoto advanceSindex

r_triplet:
  rInt = strtol(SrValue)         // Convert string to integer
  if (rInt == 0) igoto err_zero  // Error, value of zero not allowed
  resolution = 8 / (3 * rInt)    // Change division of note

  // Get next character from phrase
  Sindex = Sindex + 1
  Schar = strsub(Sphrase, Sindex, Sindex + 1)

  // Space " "
  compare = strcmp(Schar, " ")
  if (compare == 0) igoto advanceSindex

  // Error
  igoto err_r_triplet

d_loop:
  rInt = strtol(SrValue)         // Convert string to integer
  if (rInt == 0) igoto err_zero  // Error, value of zero not allowed

  // Clear sub-divide value string
  SdValue:S = strcpy("")

  // Get next character from phrase
  Sindex = Sindex + 1
  Schar = strsub(Sphrase, Sindex, Sindex + 1)

  // Integer 0-9
  c_x = strchar(Schar)
  if ((c_x >= c_0) && (c_x <= c_9)) igoto d_int

  // Error
  igoto err_d_loop

d_int:
  // Append string integer to SdValue
  SdValue = strcat(SdValue, Schar)

  // Get next character from phrase
  Sindex = Sindex + 1
  Schar = strsub(Sphrase, Sindex, Sindex + 1)

  // Space " "
  compare = strcmp(Schar, " ")
  if (compare == 0) igoto d_calculate

  // Integer 0-9
  c_x = strchar(Schar)
  if ((c_x >= c_0) && (c_x <= c_9)) igoto d_int

  // Error
  igoto err_d_int

d_calculate:
  dInt:i = strtol(SdValue)       // Convert string to integer
  if (dInt == 0) igoto err_zero  // Error, value of zero not allowed
  resolution = 4 / (rInt * dInt) // Change division of note

  // Process next character
  igoto advanceSindex

advanceSindex:
  // Get next character from phrase
  Sindex = Sindex + 1

  // If end of phrase has not been reached, go to main_loop
  if (Sindex < length) igoto main_loop

  // Phrase finished, exit interpreter
  igoto exit

  // Error Messages

err_main_loop:
  if (messages == 0) igoto exit
err_main_loop_space:
  if (ispace == Sindex) igoto err_main_loop_continue
  ispace = ispace + 1
  igoto err_main_loop_space
err_main_loop_continue:
  igoto err_terminate

err_d_loop:
  if (messages == 0) igoto exit
err_d_loop_space:
  if (ispace == Sindex) igoto err_d_loop_continue
  ispace = ispace + 1
  igoto err_d_loop_space
err_d_loop_continue:
  igoto err_terminate

err_r_int:
  if (messages == 0) igoto exit
err_r_int_space:
  if (ispace == Sindex) igoto err_r_int_continue
  ispace = ispace + 1
  igoto err_r_int_space
err_r_int_continue:
  igoto err_terminate

err_d_int:
  if (messages == 0) igoto exit
err_d_int_space:
  if (ispace == Sindex) igoto err_d_int_continue
  ispace = ispace + 1
  igoto err_d_int_space
err_d_int_continue:
  igoto err_terminate

err_r_triplet:
  if (messages == 0) igoto exit
err_r_triplet_space:
  if (ispace == Sindex) igoto err_r_triplet_continue
  ispace = ispace + 1
  igoto err_r_triplet_space
err_r_triplet_continue:
  igoto err_terminate

err_zero:
  if (messages == 0) igoto exit
err_zero_space:
  if (ispace == (Sindex - 1)) igoto err_zero_continue
  ispace = ispace + 1
  igoto err_zero_space
err_zero_continue:
  igoto err_terminate

err_terminate:

  // Exit Interpreter
exit:
endin

instr 2
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  amp:i = p7 * (value / 15) * 0dbfs * 0.5
  null = p8
  null = p9
  null = p10
  null = p11

  // Extend time of instrument
  dur:i = 0.35
  xtratim dur - ikf

  env1:k = expseg:k(900, 0.01, 50, dur - 0.01, 44)
  sig1:a = oscil3:a(1, env1, 1)
  env2:k = line:k(1, dur, 0)
  sig1 = sig1 * env2

  sig2:a = gauss:a(1)
  env5:k = expseg:k(800, 0.1, 50, dur - 0.1, 44)
  sig2 = tone(sig2, env5)

  mix:a = sig1 + sig2

  env5 = expseg:k(500, 0.05, 60, dur - 0.05, 44)
  mix = rezzy(mix, env5, 10)

  env6:k = linseg:k(55, dur, 44)
  osc:a = oscil3:a(1, env6, 1)

  env4:k = expon:k(2, dur, 1)
  env4 = env4 - 1

  mix = (mix * 0.8 + osc * 1.2) * env4 * amp

  outs mix, mix
endin

instr 3
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * 0.5 * value * 0dbfs
  null = p8
  null = p9
  null = p10
  null = p11

  // Extend time of instrument
  dur:i = 0.15
  xtratim dur - ikf

  tri:a = oscil3:a(1, 111 + value * 5, 2)
  areal:a, aimag:a hilbert tri

  fshift:i = 175
  asin:a = oscil3:a(1, fshift, 1)
  acos:a = oscil3:a(1, fshift, 1, 0.25)
  mod1:a = areal * acos
  mod2:a = aimag * asin
  shift1:a = (mod1 + mod2) * 0.7

  fshift2:i = 224
  asin = oscil3:a(1, fshift2, 1)
  acos = oscil3:a(1, fshift2, 1, 0.25)
  mod1 = areal * acos
  mod2 = aimag * asin
  shift2:a = (mod1 + mod2) * 0.7

  env1:k = line:k(1, 0.15, 0)
  shiftmix:a = (shift1 + shift2) * env1

  osc1:a = oscil3:a(1, 180, 1)
  osc2:a = oscil3:a(1, 330, 1)
  env2:k = linseg:k(1, 0.08, 0, dur - 0.08, 0)
  oscmix:a = (osc1 + osc2) * env2

  anoise:a = gauss:a(1)
  anoise = butterhp(anoise, 2000)
  anoise = butterlp(anoise, 3000 + value * 3000)
  anoise = butterbr(anoise, 4000, 200)
  env3:k = expon:k(2, 0.15, 1)
  anoise = anoise * (env3 - 1)

  mix:a = oscmix + shiftmix + anoise * 4
  mix = mix * amp

  outs mix, mix
endin

instr 4
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs
  null = p8
  null = p9
  null = p10
  null = p11

  // Extend time of instrument
  dur:i = 0.07
  xtratim dur - ikf

  freq:i = 125 + (2 * value)
  a1:a = oscil:a(1, freq * 1, 5)
  a2:a = oscil:a(1, freq * 2.333, 5)
  a3:a = oscil:a(1, freq * 3.578, 5)
  a4:a = oscil:a(1, freq * 5.123, 5)
  a5:a = oscil:a(1, freq * 7.632, 5)
  a6:a = oscil:a(1, freq * 9.843, 5)
  mix1:a = a1 + a2 + a5
  mix2:a = a3 + a4 + a6

  decay1:i = 0.08 + (0.03 * (1 - value))
  env1:k = expseg:k(2, 0.01, 2, 0, 1.6, decay1, 1, dur - decay1 - 0.01, 1)
  env1 = env1 - 1
  mix1 = mix1 * env1
  mix2 = mix2 * env1

  decay2:i = 0.11 + 0.05 * value
  env2:k = linseg:k(1, decay2, 0, dur - decay2, 0)
  anoise:a = gauss:a(1)

  mix1 = (anoise * env2) + mix1 * 0.5
  mix1 = butterhp(mix1, 7000)
  mix1 = butterlp(mix1, 9000 + value * 3000)

  mix2 = (anoise * env2) + mix2 * 0.5
  mix2 = butterhp(mix2, 7000)
  mix2 = butterlp(mix2, 9000 + value * 3000)

  mix1 = mix1 * amp
  mix2 = mix2 * amp

  outs mix1, mix2
endin

instr 5
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  iamp:i = p7 * (value / 15) * 0dbfs // Amplitude
  freq:i = p8                    // Starting frequency
  freqr:i = p9 * freq            // Frequency envelope amount
  decay:i = p10                  // Decay rate / duration
  trans:i = p11 * 0.25           // Initial transient [0.0 - 1.0]

  // Extend time of instrument
  xtratim decay - ikf

  // Envelopes
  apitch:a = expon:a(freq, decay, freqr)
  aamp:a = line:a(iamp, decay, 0)

  // Sine Oscillator w/ initial click transient
  a1:a = poscil:a(aamp, apitch, 1, trans)

  // Output Audio
  outs a1, a1
endin

instr 6
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs     // Amplitude
  dur:i = p8                     // Duration
  ipan:i = p9                    // Pan
  null = p10
  null = p11

  // Extend time of instrument
  xtratim dur - ikf

  noise1:a = gauss:a(amp)
  noise2:a = gauss:a(amp)

  outs noise1 * sqrt(1 - ipan), noise2 * sqrt(ipan)
endin

instr 7
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs     // Amplitude
  freq:i = p8                    // Starting frequency
  freqr:i = p9 * freq            // Frequency envelope amount
  dur:i = p10                    // Duration
  ipan:i = p11                   // Pan

  // Extend time of instrument
  xtratim dur - ikf

  gate:i = 0.002
  kenv:k = linseg:k(0.333, gate, 0.333, 0, 0, dur - gate, 0)

  noise1:a = gauss:a(kenv)
  noise2:a = gauss:a(kenv)

  env2:k = expon:k(freq, dur, freqr)
  osc:a = vco2(1, env2, 12)

  aenv:a = expon:a(amp + 1, dur, 1)
  aenv = aenv - 1

  sig1:a = (osc + noise1) * aenv
  sig2:a = (osc + noise2) * aenv

  outs sig1 * sqrt(1 - ipan), sig2 * sqrt(ipan)
endin

instr 8
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs     // Amplitude
  dur:i = p8                     // Duration
  snap:i = p9                    // Amount of snap
  ipan:i = p10                   // Pan
  null = p11

  // Extend time of instrument
  xtratim dur - ikf

  anoise:a = randh:a(1, 15125)
  anoise = limit:a(anoise, -1, 1)

  lpf:a = butterlp(anoise, 4000)
  hpf:a = butterhp(lpf, 2000)

  env:a = expon:a(2, dur, 1)
  lpf = lpf * (env - 1)
  hpf = hpf * (env - 1)
  mix:a = (lpf + hpf) * amp * 0.5

  snap = (snap < 1 ? 1 : snap)

  gate:a = linseg:a(snap, 0.01, snap, 0, 1, dur - 0.01, 1)
  mix = mix * gate / snap

  outs mix * sqrt(1 - ipan), mix * sqrt(ipan)
endin

instr 9
  ikf:i = p3
  spb:i = p4
  res:i = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs     // Amplitude
  dur:i = p8                     // Duration, 0.8 recommended
  punch:i = p9                   // Punch, 0.3 - 0.6 recommended
  tune:i = p10                   // Tune instrument, in Hz
  subtune:i = p11                // Tun subtone, in Hz

  // Extend time of instrument
  xtratim dur - ikf

  punch = (punch < 0.11 ? 0.11 : punch) // Ensure ipunch is not less than 0.11
  dur = (dur < punch ? punch : dur) // Ensure idur is not less than ipunch

  // Transient
  anoise:a = randh:a(1, 1000)
  transtime:i = 0.008
  env:a = linseg:a(1, transtime, 1, 0, 0, dur - transtime, 0)
  anoise = anoise * env * 0.025

  // Punch
  env3:a = linseg:a(1, punch * 0.25, 0.5, punch * 0.75, 0, dur - punch, 0)
  oscil2:a = oscils(1, tune, 0)
  oscil2 = oscil2 * env3

  // Sub-tone
  fadein:i = 0.1
  env2:a = linseg:a(0, fadein, 1, dur - fadein, 0)
  aoscil:a = oscils(1, subtune, 0)
  aoscil = aoscil * env2

  // Mix
  mix:a = (anoise + aoscil * 0.5 + oscil2) * amp

  outs mix, mix
endin

instr 10
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs     // Amplitude
  itable:i = p8                  // Parameter table number
  null = p9
  null = p10
  null = p11

  // Read parameters from table
  pch:i = table:i(0, itable)     // Pitch
  pch = cpspch(pch)
  pchr:i = table:i(1, itable)    // Pitch envelope amount
  pchr = pchr * pch
  ndxstart:i = table:i(2, itable) // Index of Modulator start
  ndxend:i = table:i(3, itable)  // Index of Modulator end
  dur:i = table:i(4, itable)     // Duration
  ipan:i = table:i(5, itable)    // Pan

  // Extend time of instrument
  xtratim dur - ikf

  env:a = line:a(pchr, dur, pch)
  env2:a = expon:a(ndxstart, dur, ndxend)
  mod:a = oscil:a(env2, env, 1)
  car:a = oscil:a(1, mod * pch, 1)

  gate:a = linseg:a(1, dur - 0.01, 1, 0.01, 0)
  mix:a = car * amp * gate

  outs mix * sqrt(1 - ipan), mix * sqrt(ipan)
endin

instr 11
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6 / 15
  amp:i = p7 * value * 0dbfs     // Amplitude
  pchr:i = p8                    // Pitch ration
  tight:i = p9                   // Tightness amount of clap echos
  snap:i = p10                   // Snap amount
  ipan:i = p11                   // Pan

  snap = (snap < 1 ? 1 : snap)   // Ensure snap is greater than 1

  // Times of clap echos
  id1:i = (0.0065 + rnd(0.003)) * tight
  id2:i = (0.0085 + rnd(0.003)) * tight
  id3:i = (0.0095 + rnd(0.003)) * tight

  // Extend time of instrument
  dur:i = 0.155 + id3
  xtratim dur - ikf

  anoise:a = noise(1, 0)
  freq:i = (2000 * pchr) * (2^(rnd(1) / 12))
  res:i = freq * 0.3
  abp:a = butbp(anoise, freq, res)

  env:a = linseg:a(0, 0.001, 1, 0.032, 1, 0.308, 0, dur - 0.032 - 0.308, 0)
  alp:a = moogvcf(abp, freq * (1 + value * 2.5) * env, 0)

  env = linseg:a(0, 0.001, snap, 0.002, snap, 0.002, 1, 0.15, 0, dur - 0.155, 0)
  env = env / snap
  alp = alp * env

  adelay1:a = delay(env, id1)
  delay2:a = delay(env * -1, id1 + id2)
  delay3:a = delay(env, id1 + id2 + id3)

  mix:a = (alp * env + alp * adelay1 + alp * delay2 + alp * delay3) * amp * 2

  outs mix * sqrt(1 - ipan), mix * sqrt(ipan)
endin

instr 12
  ikf:i = p3
  spb:i = p4
  res:i = p5
  value:i = p6
  amp:i = p7 * 0dbfs             // Amplitude
  basepch:i = p8                 // Base pitch
  null:i = p9
  null = p10
  null = p11

  // Calculate pitch
  pch:i = cpspch(basepch + (0.01 * value))

  // Extend time of instrument
  dur:i = res * spb + 0.25 * spb
  xtratim dur - ikf

  // Envelope
  att:i = 0.005
  sus:i = 0.0003
  dec:i = 0.05
  rel:i = dur - (att + sus + dec)

  env:a = linseg:a(0, att, 1, sus, 1, dec, 0.6, rel, 0)

  // Oscillators
  wave:i = 2
  sig:a = vco2(amp, pch, wave, 0.01)
  sig2:a = vco2(amp, pch * 1.01, wave, 0.1)
  sig3:a = vco2(amp, pch * 0.5, wave, 0.3)

  // Filter and Gate Envelope
  gate:a = linseg:a(1, dur - 0.001, 1, 0.001, 0)
  sig = (sig + sig2 + sig3)
  sig = moogladder(sig, pch * 6, 0.6)
  sig = sig * env * gate

  // Random Pan
  ipan:i = rnd(1)

  outs sig * sqrt(1 - ipan), sig * sqrt(ipan)
endin

instr 13

  ikf:i = p3
  spb:i = p4
  res:i = p5
  value:i = p6
  amp:i = p7 * (value / 15) * 0dbfs
  freq:i = p8
  ilfo:i = p9
  nharm:i = p10
  ipan:i = p11

  isweep:i = 0.5
  dur:i = 4 * res * spb          // Duration based on note division and tempo

  // Extend time of instrument
  xtratim dur - ikf

  freq = cpspch(freq)

  k1:k = randi:k(1, 30)
  k2:k = linseg:k(0, dur * 0.5, 1, dur * 0.5, 0)
  k3:k = linseg:k(0.005, dur * 0.71, 0.015, dur * 0.29, 0.01)
  k4:k = oscil:k(k2, ilfo, 1, 0.2)
  k5:k = k4 + 2

  ksweep:k = linseg:k(nharm, dur * isweep, 1, dur * (dur - (dur * isweep)), 1)

  env:k = expseg:k(0.001, dur * 0.01, amp, dur * 0.99, 0.001)
  sig:a = gbuzz(env, freq + k3, k5, ksweep, k1, 15)

  outs sig * sqrt(1 - ipan), sig * sqrt(ipan)

endin

instr 14

  ikf:i = p3
  spb:i = p4
  res:i = p5
  value:i = p6
  amp:i = p7 * (value / 15) * 0dbfs // Amplitude
  freq:i = cpspch(p8)            // Pitch
  istart:i = p9                  // Frequency sweep start
  end:i = p10                    // Frequency sweep end
  ibw:i = p11                    // Bandwidth

  // Extend time of instrument
  dur:i = spb * res
  xtratim dur - ikf

  k1:k = expon:k(istart, dur, end)
  anoise:a = rand:a(0.244)
  a1:a = reson(anoise, k1, k1 / ibw, 1)
  k2:k = oscil:k(0.6, 11.3, 1, 0.1)
  k3:k = expseg:k(0.001, dur * 0.001, amp, dur * 0.999, 0.001)
  a2:a = oscil:a(k3, freq + k2, 15)

  outs (a1 * 0.8) + a2, (a1 * 0.6) + (a2 * 0.7)
endin

instr 15

  ikf:i = p3
  spb:i = p4
  res:i = p5
  value:i = p6
  amp:i = p7 * (value / 15) * 0dbfs // Amplitude
  ilfo:i = p8 * spb / 8          // Rate of incrementing through table
  istart:i = p9                  // Frequency sweep start
  end:i = p10                    // Frequency sweep end
  ibw:i = p11                    // Bandwidth

  // Extend duration
  dur:i = spb * res              // Duration equals note resolution
  xtratim dur - ikf

  funcl:i = 8

  k1:k = phasor:k(ilfo)
  k2:k = table:k(k1 * funcl, 19)
  anoise:a = rand:a(1)
  k3:k = expon:k(istart, dur, end)
  a1:a = reson(anoise, k3 * k2, k3 / ibw, 1)

  env:k = linen:k(amp, 0.01, dur, 0.05)
  sig:a = a1 * env

  outs sig, sig
endin

instr 16

  // by Joe Maffei
  // www.joemaffei.com

  ikf:i = p3
  spb:i = p4
  null:i = p5
  value:i = p6
  amp:i = p7 * 0dbfs * (value / 15) // Amplitude
  freq:i = p8                    // Frequency
  ireverb:i = p9                 // Reverb
  null = p10
  null = p11

  // Extend time
  dur:i = 0.5 * spb              // Duration in beat time
  xtratim dur - ikf

  k1:k = linseg:k(1.5, 0.200, 0.5)
  k2:k = linseg:k(2, 0.060, 1)
  k3:k = linseg:k(4, 0.010, 1)
  k4:k = linseg:k(4, 0.002, 1)
  lvl:k = linseg:k(0, 0.0002, 1, 0.030, 0.8, 0.080, 0.7, dur - 0.1102, 0)
  kick:a = oscil:a(amp * lvl, freq * k1 * k2 * k3 * k4, 1)
  al:a, ar:a freeverb kick, kick, 0.8, 0.35, sr, 0
  al = (kick * (1 - ireverb)) + (al * ireverb)
  ar = (kick * (1 - ireverb)) + (ar * ireverb)
  outs al, ar
endin

instr 17

  // by Joe Maffei
  // www.joemaffei.com

  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  amp:i = p7 * 0dbfs
  basepch:i = p8
  ireverb:i = p9
  null = p10
  null = p11

  // Extend Time
  dur:i = 0.5
  xtratim dur - ikf

  pch:i = cpspch(basepch + (value * 0.01))

  lvl:k = expseg:k(1, 0.050, 0.5, 0.450, 0.00003)
  osc1:a = vco(amp * lvl, pch, 1, 0.5, 1)
  osc2:a = vco(amp * lvl, pch * 1.01, 1, 0.5, 1)
  osc3:a = vco(amp * lvl, pch * 0.99, 1, 0.5, 1)
  oscall:a = osc1 + osc2 + osc3
  cut:k = linseg:k(1, 0.030, 0.1)
  filt:a = moogladder(oscall, 5000 * cut, 0.4)
  al:a, ar:a freeverb filt, filt, 0.8, 0.35, sr, 0
  al = filt + al * ireverb
  ar = filt + ar * ireverb
  outs al, ar
endin

instr 18

  ikf:i = p3
  spb:i = p4
  null:i = p5
  value:i = p6
  amp:i = p7 * 0dbfs
  basepch:i = p8
  att:i = p9
  sus:i = p10
  decay:i = p11

  // Extend time of instrument
  att = att * spb
  sus = sus * spb
  decay = decay * spb
  dur:i = att + sus + decay
  xtratim dur - ikf

  pch:i = cpspch(basepch + (value * 0.01))

  k1:k = linseg:k(2, dur + decay, 6)
  k2:k = oscil:k(2, k1, 1)

  a1:a = fof(1, pch + k2, 500, 2, 60, 0.001, 0.07, 0.107, 1120, 1, 20, dur)
  a2:a = fof(0.355, pch + k2, 1050, 2, 70, 0.001, 0.07, 0.107, 1120, 1, 20, dur)
  a3:a = fof(0.277, pch + k2, 2250, 2, 110, 0.001, 0.07, 0.107, 1120, 1, 20, dur)
  a4:a = fof(0.191, pch + k2, 2450, 2, 120, 0.001, 0.07, 0.107, 1120, 1, 20, dur)
  a5:a = fof(0.133, pch + k2, 2750, 2, 130, 0.001, 0.07, 0.107, 1120, 1, 20, dur)
  a6:a = fof(0.066, pch + k2, 3500, 2, 140, 0.0001, 0.07, 0.107, 1120, 1, 20, dur)
  a7:a = fof(1, pch + k2, 500, 1, 150, 0.001, 0.07, 0.107, 1120, 1, 20, dur)

  env:a = linseg:a(0, att, amp, sus, amp, decay, 0)

  al:a = (a1 + a3 + a5 + a6) * env * 0.5
  ar:a = (a7 + a2 + a4 + a6) * env * 0.5

  outs al, ar
endin
</CsInstruments>
<CsScore>
// Instrument List

// Tables

// Tables for Trapped in Convert Instruments

// Table for fofVoice

// Tempo
t 0 120

// quick guide

i 1 0  1 2  0.5 0      0     0    0     "f... 8... f.48 c.f."
i 1 4  1 3  0.5 0      0     0    0     "f... 8... f.48 c.f."
i 1 8  1 4  0.5 0      0     0    0     "f... 8... f.48 c.f."
i 1 12 1 5  0.5 70     0.7   0.5  0.1   "f... 8... f.48 c.f."
i 1 16 1 6  0.5 0.05   0.7   0    0     "f... 8... f.48 c.f."
i 1 20 1 7  0.5 100    0.5   2    0.5   "f... 8... f.48 c.f."
i 1 24 1 8  0.5 0.15   2     0.25 0     "f... 8... f.48 c.f."
i 1 28 1 9  0.5 2      0.3   100  50    "f... 8... f.48 c.f."
i 1 32 1 10 0.5 100    0     0    0     "f... 8... f.48 c.f."
i 1 36 1 11 0.5 1      1     1.5  0.65  "f... 8... f.48 c.f."
i 1 40 1 12 0.5 5.10   0     0    0     "0020 0300 5007 0032"
i 1 44 1 13 0.5 9.029  23    10   0     "r2 f r4 8 4"
i 1 48 1 14 0.5 13.045 6000  8000 30    "f... 8... f.48 c.f."
i 1 52 1 15 1   8      3000  50   10    "r2 f r4 8 c"
i 1 56 1 16 0.5 44     0.01  0    0     "f... 8... f.48 c.f."
i 1 60 1 17 0.5 5.09   0.04  0.5  0     "..0. ..c. ..0a ..c."
i 1 64 1 18 0.5 8.00   0.125 0.5  0.125 "f... 8... f.48 c.f."

e 68
</CsScore>
</CsoundSynthesizer>
