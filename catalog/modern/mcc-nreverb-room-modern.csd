<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-nreverb-room-modern.csd: nreverb
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                              // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value display boxes   label  | width | height | x | y

// sliders                    min | max | exp | type |   disp   | width | height | x | y
gmix@global:k init 0.5                              // Dry/wet mix, 0 to 1
grvbtime@global:k init 0.5                          // Reverb time, .001 to 20
gHFDiff@global:k init 0.5                           // High frequency diffusion, 0 to 1
gingain@global:k init 0                             // Live Input Gain, 0 to 1
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                                             // plays file and outputs global variables
  if gOnOff=0 then
  turnoff                                           // turn this instrument off immediately
  endif
  if ginput == 0 then                               // IF INPUT 'Drum Loop' IS SELECTED...
  gSigL@global:a, gSigR@global:a diskin2 "808loop.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                                              // otherwise
  SigL:a = diskin2:a("fox.wav", 1, 0, 1)            // the live input
  SigR:a = SigL
  gSigL = SigL * gingain                            // SCALE USING 'Input Gain' SLIDER
  gSigR = SigR * gingain                            // SCALE USING 'Input Gain' SLIDER
  endif                                             // end of conditional branching
endin

instr 2                                             // reverb - always on
  RvbL:a = nreverb(gSigL * 0.3, grvbtime, gHFDiff)  // create left channel reverb
  RvbR:a = nreverb(gSigR * 0.3, grvbtime, gHFDiff)  // create right channel reverb
  outs (RvbL * gmix * 0.5) + (gSigL * (1 - gmix)), (RvbR * gmix * 0.5) + (gSigR * (1 - gmix)) // MIX SOURCE SIGNAL AND REVERB SIGNAL AT THE OUTPUT AND IMPLEMENT WET/DRY CONTROL USING THE FLTK SLIDER VARIABLE gkmix
  clear gSigL, gSigR                                // clear global audio variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 36  // INSTRUMENT 2 PLAYS A HELD NOTE AND KEEPS REALTIME PERFORMANCE GOING FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
