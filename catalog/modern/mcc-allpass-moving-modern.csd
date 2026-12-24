<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-allpass-moving-modern.csd: valpass: Move the Loop
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                    // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value display boxes   label  | width | height | x | y

// sliders                    min     | max | exp | type |  disp   | width | height | x   | y
glpt@global:k init 0.0096                 // Loop Time, 0.0001 to 0.01
grvt@global:k init 0.06                   // Reverb Time, 0.000001 to 10
gmix@global:k init 0.5                    // Dry / Wet Mix, 0 to 1
gamp@global:k init 5                      // Output Amplitude Scaling, 0 to 10
gingain@global:k init 0                   // Live Input Gain, 0 to 1
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                                   // plays file and outputs global variables
  if gOnOff=0 then
  turnoff                                 // turn this instrument off immediately
  endif
  if ginput == 0 then                     // IF INPUT 'loop' IS SELECTED...
  gSigL@global:a = diskin2:a("loop.wav", 1, 0, 1) // generate 2 audio signals from a stereo sound file (note the use of global variables)
  gSigR@global:a = gSigL
  elseif ginput == 1 then
  gSigL = vco2(0.1, 100)
  gSigR = gSigL
  else                                    // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigR:a = sigL
  gSigL = sigL * gingain                  // SCALE USING 'Input Gain' SLIDER
  gSigR = sigR * gingain                  // SCALE USING 'Input Gain' SLIDER
  endif                                   // end of conditional branching
endin

instr 2                                   // reverb - always on
  porttime:k = linseg:k(0, 0.001, 0.1)
  klpt:k = portk(glpt, porttime)
  alpt:a = interp(klpt)
  // output  opcode | input | reverb_time | loop_time_(delay_time) | max_time
  resL:a = valpass(gSigL, grvt, alpt, 0.01)
  resR:a = valpass(gSigR, grvt, alpt, 0.01)
  resL = ntrpol:a(resL, gSigL, gmix)
  resR = ntrpol:a(resR, gSigR, gmix)
  outs (resL * gamp) * 0.34, (resR * gamp) * 0.34 // SEND comb OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
  clear gSigL, gSigR                      // clear global audio variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 36  // INSTRUMENT 1 PLAYS FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
