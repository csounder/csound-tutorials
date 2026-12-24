<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-freeverb-room-modern.csd: freeverb
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1        // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value display boxes   label  | width | height | x | y

// value_display_boxes     width | height | x | y

// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gskip@global:k init 0         // Initialisation 0-On 1-Off, 0 to 1
// sliders                    min | max | exp | type | disp   | width | height | x | y
gRoomSize@global:k init 0.5   // Room Size, 0 to 1
gHFDamp@global:k init 0.5     // High Frequency Damping, 0 to 1
gmix@global:k init 0.5        // Dry/Wet Mix, 0 to 1
gingain@global:k init 0       // Live Input Gain, 0 to 1
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gSigL@global:a, gSigR@global:a init 0
instr 1                       // plays file and outputs global variables
  if gOnOff == 0 then
  turnoff                     // turn this instrument off immediately
  endif
  if ginput == 0 then         // IF INPUT 'Drum Loop' IS SELECTED...
  gSigL, gSigR diskin2 "808loop.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                        // otherwise
  SigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  SigR:a = SigL
  gSigL = SigL * gingain      // SCALE USING 'Input Gain' SLIDER
  gSigR = SigR * gingain      // SCALE USING 'Input Gain' SLIDER
  endif                       // end of conditional branching
endin

instr 2                       // reverb - always on
  kSwitch:k = changed(gskip)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then           // IF kSwitch=1 THEN
  reinit UPDATE               // begin a reinitialization pass from label 'update'
  endif                       // end of conditional branching
UPDATE:                       // a label
  denorm gSigL, gSigR         // denormalize both channels of audio signal
  rvbL:a, rvbR:a freeverb gSigL, gSigR, gRoomSize, gHFDamp, sr, i(gskip)
  rireturn                    // return to performance time passes
  mixL:a = ntrpol:a(gSigL, rvbL, gmix) // create a dry/wet mix between the dry and the reverberated signal
  mixR:a = ntrpol:a(gSigR, rvbR, gmix) // create a dry/wet mix between the dry and the reverberated signal
  outs mixL, mixR
  gSigL = 0                   // clear the global audio send variables
  gSigR = 0                   // clear the global audio send variables
  clear gSigL, gSigR          // clear global audio variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 36  // INSTRUMENT 2 PLAYS A HELD NOTE AND KEEPS REALTIME PERFORMANCE GOING FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
