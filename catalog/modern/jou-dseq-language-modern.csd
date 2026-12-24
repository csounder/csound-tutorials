<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-dseq-language-modern.csd: A Drum Machine Written in Letters
// Jacob Joaquin. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 65537, -7, -1, 32768, 1, 32768, -1)  // Triangle
Tab3@global:i = ftgen(3, 0, 65537, -7, 1, 65536, -1)  // Saw
Tab4@global:i = ftgen(4, 0, 65537, -7, 1, 32768, 1, 0, -1, 32768, -1)  // Square
Tab100@global:i = ftgen(100, 0, 8, -2, 8.00, 2, 7, 5, 4, 0.1, 0.24, 0)

// Instrument List

// Globals for instr paramGlobal
gamp@global:i = 0.5
gpitch@global:i = 9.00
gpan@global:i = 0.9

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
  ikf:i = p3                     // One k-frame in seconds
  spb:i = p4                     // Seconds per beat
  res:i = p5                     // The resolution of the beat. One beat = 1
  value:i = p6                   // Numeric value of the note trigger
  udp1:i = p7                    // User-defined parameter 1
  udp2:i = p8                    // User-defined parameter 2
  udp3:i = p9                    // User-defined parameter 3
  udp4:i = p10                   // User-defined parameter 4
  udp5:i = p11                   // User-defined parameter 5

  dur:i = 1                      // Set duration to one second
  xtratim dur - ikf              // Extend time

  // Insert Synthesis Engine Here

endin

instr 3
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  null = p7
  null = p8
  null = p9
  null = p10
  null = p11

  // Instrument duration
  dur:i = 0.5
  xtratim dur - ikf

  // Convert note trigger value to amplitude
  amp:i = (value / 15) * 0dbfs

  // Oscillator amplitude controlled by dseq value
  osc:a = oscils(amp, 440, 0)

  // Amplitude envelope
  env:a = line:a(1, dur, 0)
  osc = osc * env

  // Output
  outs osc * 0.85, osc * 0.85
endin

instr 4
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  amp:i = p7                     // Amplitude
  basepch:i = p8                 // Base Pitch
  null = p9
  null = p10
  null = p11

  // Instrument duration
  dur:i = 0.5
  xtratim dur - ikf

  // Convert note trigger value to pitch
  pch:i = cpspch(basepch + (0.01 * value))

  // Scale amplitude
  amp = amp * 0dbfs

  // Oscillator amplitude controlled by dseq value
  osc:a = oscils(amp, pch, 0)

  // Amplitude envelope
  env:a = line:a(1, dur, 0)
  osc = osc * env

  // Output
  outs osc * 0.85, osc * 0.85
endin

instr 5
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  amp:i = p7                     // Amplitude
  ipitch:i = p8                  // Pitch
  ipan:i = p9                    // Pan
  null = p10
  null = p11

  // Instrument duration
  dur:i = 0.5
  xtratim dur - ikf

  // Oscillator
  amp = amp * (value / 15) * 0dbfs
  osc:a = oscils(amp, cpspch(ipitch), 0)

  // Amplitude
  env:a = line:a(1, dur, 0)
  osc = osc * env

  // Output with panning
  outs (osc * sqrt(1 - ipan)) * 0.85, (osc * sqrt(ipan)) * 0.85
endin

instr 6
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  null = p7
  null = p8
  null = p9
  null = p10
  null = p11

  // Get global values
  amp:i = gamp
  ipitch:i = gpitch
  ipan:i = gpan

  // Instrument duration
  dur:i = 0.5                    // Fixed time of 0.5 seconds
  xtratim dur - ikf              // Extend time of current i-event to 0.5 seconds

  // Oscillator
  amp = amp * (value / 15) * 0dbfs
  osc:a = oscils(amp, cpspch(ipitch), 0)

  // Amplitude
  env:a = line:a(1, dur, 0)
  osc = osc * env

  // Output with panning
  outs (osc * sqrt(1 - ipan)) * 0.85, (osc * sqrt(ipan)) * 0.85
endin

instr 7
  ikf:i = p3
  null:i = p4
  null = p5
  value:i = p6
  amp:i = p7                     // Amplitude
  itable:i = p8                  // Table storing parameters
  null = p9
  null = p10
  null = p11

  // Get values from table
  ipitch:i = table:i(0, itable)  // Pitch
  wave:i = table:i(1, itable)    // Wave shape
  vibfreq:i = table:i(2, itable) // Vibrato frequency
  vibamt:i = table:i(3, itable)  // Vibrato amount, in half steps
  vibwave:i = table:i(4, itable) // Vibrato wave shape
  att:i = table:i(5, itable)     // Attack of envelope
  ipan:i = table:i(6, itable)    // Pan

  // Instrument duration
  dur:i = 0.5
  xtratim dur - ikf

  // Pitch
  ipitch = cpspch(ipitch)

  // Amplitude Envelope
  amp = amp * (value / 15) * 0dbfs
  env:a = linseg:a(0, att * dur, amp, dur * (1 - att), 0)

  // Vibrato lfo
  klfo:k = oscil:k(0.5, vibfreq, vibwave, -1)
  klfo = 2^((klfo + 0.5) * vibamt / 12)

  // Oscillator
  osc:a = oscil:a(env, ipitch * klfo, wave, -1)

  // Output with panning
  outs (osc * sqrt(1 - ipan)) * 0.85, (osc * sqrt(ipan)) * 0.85
endin

instr 8
  ikf:i = p3
  null:i = p4
  null = p5
  null = p6
  null = p7
  null = p8
  null = p9
  null = p10
  null = p11

  // Instrument duration
  dur:i = 1
  xtratim dur - ikf              // Extend time to idur

  // Oscillator
  osc:a = oscil:a(0dbfs, 262, 1)

  // Output with panning
  outs osc * 0.85, osc * 0.85
endin

instr 9
  ikf:i = p3
  null:i = p4
  null = p5
  null = p6
  amp:i = p7                     // Amplitude
  dur:i = p8                     // Duration in seconds
  null = p9
  null = p10
  null = p11

  // Instrument duration
  xtratim dur - ikf              // Extend time to idur

  // Amplitude
  amp = amp * 0dbfs
  env:a = linseg:a(amp, dur - 0.005, amp, 0.005, 0) // Remove click

  // Oscillator
  osc:a = oscil:a(env, 440, 1)

  // Output with panning
  outs osc * 0.85, osc * 0.85
endin

instr 10
  ikf:i = p3
  spb:i = p4                     // Seconds per beat
  null:i = p5
  null = p6
  amp:i = p7                     // Amplitude
  dur:i = p8                     // Duration in beats
  null = p9
  null = p10
  null = p11

  // Instrument duration
  dur = dur * spb                // Convert to relative time
  xtratim dur - ikf              // Extend time to idur

  // Amplitude
  amp = amp * 0dbfs
  env:a = linseg:a(amp, dur - 0.005, amp, 0.005, 0) // Remove click

  // Oscillator
  osc:a = oscil:a(env, 440, 1)

  // Output with panning
  outs osc * 0.85, osc * 0.85
endin

instr 11
  ikf:i = p3
  spb:i = p4                     // Seconds per beat
  res:i = p5                     // Resolution of trigger
  null:i = p6
  amp:i = p7                     // Amplitude
  null = p8
  null = p9
  null = p10
  null = p11

  // Instrument duration
  dur:i = spb * res              // Set duration to note division
  xtratim dur - ikf              // Extend time to idur

  // Amplitude
  amp = amp * 0dbfs
  env:a = linseg:a(amp, dur - 0.005, amp, 0.005, 0) // Remove click

  // Oscillator
  osc:a = oscil:a(env, 440, 1)

  // Output with panning
  outs osc * 0.85, osc * 0.85
endin
</CsInstruments>
<CsScore>
// Instrument List

// Wave shapes

// Parameter Table

// Tempo
t 0 90

i 1 0  1 3  0   0    0   0 0 "f.2. 4.6. 8.a. 0.f."
i 1 4  1 4  0.5 8.00 0   0 0 "0.2. 4.5. 7.2. 7.0."
i 1 8  1 5  0.5 8.07 0.1 0 0 "f.2. 4.6. 8.a. 0.f."
i 1 12 1 6  0   0    0   0 0 "f.2. 4.6. 8.a. 0.f."
i 1 16 1 7  0.5 100  0   0 0 "2... 6... c84. f..."
i 1 20 1 8  0   0    0   0 0 "f... .... f... ...."
i 1 24 1 9  0.5 0.5  0   0 0 "f... f... f... f..."
i 1 28 1 10 0.5 0.5  0   0 0 "f... f... f... f..."
i 1 32 1 11 0.5 0.5  0   0 0 "f... f... f... f..."

e 36
</CsScore>
</CsoundSynthesizer>
