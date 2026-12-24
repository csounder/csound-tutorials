<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-dseq-rhythms-modern.csd: Drum Machine Language: The Rhythms
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8192, -7, -1, 4096, 1, 4096, -1)  // Triangle
Tab5@global:i = ftgen(5, 0, 8192, -7, 1, 200, 1, 0, -1, 7912, -1)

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
</CsInstruments>
<CsScore>
// Instrument List

// Tables

// Tempo
t 0 90

// Classic rock beat
i 1 0 1 4 0.5 0 0 0 0 "f.f.  f.f.  f.f.  f.f."
i 1 0 1 3 0.5 0 0 0 0 "....  f...  ....  f..."
i 1 0 1 2 0.5 0 0 0 0 "f...  ....  f.f.  ...."

//Classic rock beat with uppercase letters, triggers are case insenstive
i 1       4    1    4    0.5       0        0        0   0    "F.F.  F.F.  F.F.  F.F."
i 1       4    1    3    0.5       0        0        0   0    "....  F...  ....  F..."
i 1       4    1    2    0.5       0        0        0   0    "F...  ....  F.F.  ...."

// Classic rock beat with dynamics
i 1 8 1 4 0.5 0 0 0 0 "c.6.  a.6.  c.6.  a.6."
i 1 8 1 3 0.5 0 0 0 0 "....  8...  ....  8..a"
i 1 8 1 2 0.5 0 0 0 0 "8...  ....  c.a.  ...."

// Classic rock beat pattern rewritten with resolution function
i 1 12 1 4 0.5 0 0 0 0 "r8 c6a6     c6      a   6 "
i 1 12 1 3 0.5 0 0 0 0 "r4 . 8      .   r16 8.  .a"
i 1 12 1 2 0.5 0 0 0 0 "r4 8 .   r8 a8      .   . "

// Triplet hi-hats using resolution triplet function
i 1 16 1 4 0.5 0 0 0 0 "r8t f88   a88   f88   a88 "
i 1 16 1 3 0.5 0 0 0 0 "    ....  c...  ....  c..."
i 1 16 1 2 0.5 0 0 0 0 "    f...  ....  f...  ...."

// Triplet hi-hats using resolution subdivision function
i 1 20 1 4 0.5 0 0 0 0 "r4d3 f88   a88   f88   a88 "
i 1 20 1 3 0.5 0 0 0 0 "     ....  c...  ....  c..."
i 1 20 1 2 0.5 0 0 0 0 "     f...  ....  f...  ...."

// Irrational rhythms
i 1 24 1 4 0.5 0 0 0 0 "r4d4 aaaa r4d5 aaaaa r4d6 aaaaaa r4d7 aaaaaaa"
i 1 24 1 3 0.5 0 0 0 0 "     ....      f...       ....        f...   "
i 1 24 1 2 0.5 0 0 0 0 "     f...      ....       f..f        ....   "

e 28
</CsScore>
</CsoundSynthesizer>
