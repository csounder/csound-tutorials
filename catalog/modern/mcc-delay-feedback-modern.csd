<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-delay-feedback-modern.csd: Delay with Feedback
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                 | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                 // Input On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value_display_boxes     width | height | x | y

// sliders                    min |  max | exp | type |      disp    | width | height | x | y
gdlt@global:k init 0.5                 // Delay Time (sec), .001 to 1
gmix@global:k init 0.5                 // Dry/Wet Mix, 0 to 1
gfeedamt@global:k init 0.7             // Feedback Ratio, -1 to 1
gamp@global:k init 0.7                 // Output Amplitude Rescaling, 0 to 1
gporttime@global:k init 0.3            // Portamento Time, 0 to 2
gingain@global:k init 0                // Live Input Gain, 0 to 1
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                                // plays file
  if gOnOff=0 then                     // sense fltk on/off switch
  turnoff                              // turn this instrument off immediately
  endif
  if ginput == 0 then                  // IF INPUT '808loop.wav' IS SELECTED...
  gsigL@global:a, gsigR@global:a diskin2 "808loop.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                                 // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gsigL = sigL * gingain               // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain               // SCALE USING 'Input Gain' SLIDER
  endif                                // end of conditional branching
endin

instr 2                                // delay instrument
  porttime:k = linseg:k(0, 0.001, 1, 1, 1) // use of an envelope value that quickly ramps up from zero to 1. this prevents variables gliding to their required values each time the instrument is started.
  porttime = porttime * gporttime      // scale portamento function with fltk slider value
  kdlt:k = portk(gdlt, porttime)       // PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
  adlt:a = interp(kdlt)                // A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
  // ;;left channel delay
  bufferL:a delayr 1                   // create a delay buffer of 5 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigL:a = deltap3(adlt)            // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsigL + (delsigL * gfeedamt)  // write audio source and feedback signal into the beginning of the buffer
  // ;;right channel delay
  bufferR:a delayr 1                   // create a delay buffer of 5 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigR:a = deltap3(adlt)            // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsigR + (delsigR * gfeedamt)  // write audio source and feedback signal into the beginning of the buffer
  aL:a = ntrpol:a(gsigL, delsigL, gmix)
  aR:a = ntrpol:a(gsigR, delsigR, gmix)
  outs aL * gamp, aR * gamp            // create a mix between the wet and the dry signals at the output
  clear gsigL, gsigR                   // clear the global audio send variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 -1  // INSTRUMENT 2 (DELAY INSTRUMENT) PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
