<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-comb-and-inverse-modern.csd: A Comb and Its Inverse
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1       // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
gopcode@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value display boxes   label  | width | height | x | y

// sliders                    min | max | exp | type |  disp   | width | height | x   | y
glpt@global:k init 0.0025    // Loop Time (i-rate), .0001 to .1
grvt@global:k init 0.2       // Reverb Time, .0001 to 10
gdrywet@global:k init 1      // Dry/Wet Mix, 0 to 1
gamp@global:k init 0.7       // Output Amplitude Scaling, 0 to 1
gingain@global:k init 0      // Live Input Gain, 0 to 1
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                      // plays file and outputs global variables
  if gOnOff=0 then
  turnoff                    // turn this instrument off immediately
  endif
  if ginput == 0 then        // IF INPUT 'Seashore' IS SELECTED...
  gSigL@global:a, gSigR@global:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                       // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gSigL = sigL * gingain     // SCALE USING 'Input Gain' SLIDER
  gSigR = sigR * gingain     // SCALE USING 'Input Gain' SLIDER
  endif                      // end of conditional branching
endin

instr 2                      // reverb - always on
  kSwitch:k = changed(glpt)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then          // IF kSwitch=1 THEN
  reinit UPDATE              // begin a reinitialization pass from label 'update'
  endif                      // end of conditional branching
UPDATE:                      // a label
  if gopcode=0 then
  // output opcode          | input | reverb_time | loop_time_(delay_time)
  resL:a = comb(gSigL, grvt, i(glpt))
  resR:a = comb(gSigR, grvt, i(glpt))
  else
  resL = combinv(gSigL, grvt, i(glpt))
  resR = combinv(gSigR, grvt, i(glpt))
  endif
  rireturn                   // return to performance time passes
  mixL:a = ntrpol:a(gSigL, resL, gdrywet)
  mixR:a = ntrpol:a(gSigR, resR, gdrywet)
  outs (mixL * gamp) * 0.48, (mixR * gamp) * 0.48 // SEND comb/combinv OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
  clear gSigL, gSigR         // clear global audio variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 36  // INSTRUMENT 1 PLAYS FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
