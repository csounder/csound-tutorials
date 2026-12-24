<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-schroeder-rooms-modern.csd: Schroeder's Reverb, Four Rooms
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label              | width | height | x | y
// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                     // On/Off

// sliders                  min |  max  | exp | type | disp | width | height | x | y
gingain@global:k init 0                    // Live Input Gain, 0 to 1
// borders     type | font | size | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur,  LPT1   LPT2     LPT3    LPT4   RVT1  RVT2  RVT3  RVT4    LPT5      LPT6   RVT5  RVT6  mix
gLHall@global:k init 0                     // Large Hall
gHall@global:k init 0                      // Med. Hall
gRoom@global:k init 0                      // Med. Room
gHall init 0                               // Sm. Room
// text input boxes     min   | max  | step  | type | width | height | x   |  y
glpt1@global:k init p4                     // Loop Time 1, 0.0001 to 0.5
glpt2@global:k init p5                     // Loop Time 2, 0.0001 to 0.5
glpt3@global:k init p6                     // Loop Time 3, 0.0001 to 0.5
glpt4@global:k init p7                     // Loop Time 4, 0.0001 to 0.5
grvt1@global:k init p8                     // Reverb Time 1, 0.01 to 20
grvt2@global:k init p9                     // Reverb Time 2, 0.01 to 20
grvt3@global:k init p10                    // Reverb Time 3, 0.01 to 20
grvt4@global:k init p11                    // Reverb Time 4, 0.01 to 20
glpt5@global:k init p12                    // Loop Time 5, 0.0001 to 0.5
grvt5@global:k init p14                    // Reverb Time 5, 0.01 to 20
glpt6@global:k init p13                    // Loop Time 6, 0.0001 to 0.5
grvt6@global:k init p15                    // Reverb Time 6, 0.01 to 20
// sliders                min | max | exp | type |  disp | width | height | x   | y
gmix@global:k init p16                     // Wet/Dry Mix, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values of fltk valuators  value  | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr tables
  gsine@global:i = ftgen(0, 0, 4096, 10, 1) // sine wave
  gRvbSend@global:a init 0                 // global audio variable initialized to zero
endin

instr 1                                    // sound generating instrument
  if gOnOff=0 then                         // if on/off switch is off...
  turnoff                                  // turn this instrument off
  endif                                    // end of this conditional branch
  // gaRvbSend diskin2 "808loopMono.wav", 1, 0, 1 ;READ IN STEREO SOUND FILE WITH LOOPING ON
  if ginput == 0 then                      // IF INPUT 'Drum Loop' IS SELECTED...
  gRvbSend = diskin2:a("808loopMono.wav", 1, 0, 1) // generate 1 audio signals from a mono sound file (note the use of a global variable)
  else                                     // otherwise
  gRvbSend = diskin2:a("fox.wav", 1, 0, 1) // the live input
  gRvbSend = gRvbSend * gingain            // SCALE USING 'Input Gain' SLIDER
  endif                                    // end of conditional branching
endin

instr 2                                    // reverb - always on
  ktrigger:k = changed(glpt1, glpt2, glpt3, glpt4, glpt5, glpt6) // if any of the input arguments changes generate a momentary '1' value (band)
  if ktrigger=1 then                       // if query is true...
  reinit UPDATE                            // begin a reinitialization pass from label 'update' in order to force an update of i-rate controllers
  endif                                    // end of this conditional branch
UPDATE:                                    // label called 'update'
  lpt1:i = limit:i(i(glpt1), 0.0001, 0.5)  // limit loop time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  lpt2:i = limit:i(i(glpt2), 0.0001, 0.5)  // limit loop time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  lpt3:i = limit:i(i(glpt3), 0.0001, 0.5)  // limit loop time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  lpt4:i = limit:i(i(glpt4), 0.0001, 0.5)  // limit loop time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  lpt5:i = limit:i(i(glpt5), 0.0001, 0.5)  // limit loop time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  lpt6:i = limit:i(i(glpt6), 0.0001, 0.5)  // limit loop time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  rvt1:k = limit:k(grvt1, 0.01, 20)        // limit reverb time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  rvt2:k = limit:k(grvt2, 0.01, 20)        // limit reverb time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  rvt3:k = limit:k(grvt3, 0.01, 20)        // limit reverb time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  rvt4:k = limit:k(grvt4, 0.01, 20)        // limit reverb time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  rvt5:k = limit:k(grvt5, 0.01, 20)        // limit reverb time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  rvt6:k = limit:k(grvt6, 0.01, 20)        // limit reverb time parameter - essentially to prevent values of zero being given to the opcode which would be bad
  a1:a = comb(gRvbSend, rvt1, lpt1)        // comb filter 1
  a2:a = comb(gRvbSend, rvt2, lpt2)        // comb filter 2
  a3:a = comb(gRvbSend, rvt3, lpt3)        // comb filter 3
  a4:a = comb(gRvbSend, rvt4, lpt4)        // comb filter 4
  aSum:a = sum:a(a1, a2, a3, a4)           // mix the output from the four comb filters
  a5:a = alpass(aSum, rvt5, lpt5)          // send the mixed output into the first allpass filter
  Rvb:a = alpass(a5, rvt6, lpt6)           // send the output of the first allpass filter into the second allpass filter
  rireturn                                 // return from reinitialization pass (if applicable)
  mix:a = ntrpol:a(Rvb, gRvbSend, gmix)    // create a mix between the wet and dry signals. controllable by the user from an on screen slider
  outs (mix * 0.7) * 0.03, (mix * 0.7) * 0.03 // send wet/dry mix audio to outputs
  clear gRvbSend                           // clear global audio variables
endin

instr 3                                    // activate presets
  // update fltk valuators with values received via p-fields

endin
</CsInstruments>
<CsScore>
i "tables" 0    36
i 2        0.01 36  // REVERB INSTRUMENT

i 1 0 14
</CsScore>
</CsoundSynthesizer>
