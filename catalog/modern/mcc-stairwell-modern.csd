<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-stairwell-modern.csd: The Sound of a Stairwell
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label          | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                   // On/Off

// value display boxes   width | height | x |  y

// min  | max | exp | type |   disp   | width | height | x | y
gGain@global:k init 0.7                  // Gain, 0 to 1
gMix@global:k init 0.17                  // Dry/Wet Mix, 0 to 1
// borders    type | font | size | width | height | x | y

// labels made invisible

// button banks         type | numx | numy | width | height | x | y | opcode
ginput@global:k init 0
gfile@global:k init 0
// labels made visible again

// text boxes     type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                                  // generate input audio independently of reverberating instrument
  if gOnOff=0 then                       // if on/off switch is off...
  turnoff                                // turn this instrument off
  endif                                  // end of conditional branching
  if ginput=0 then                       // IF 'Sound File' IS SELECTED...
  gaL@global:a, gaR@global:a diskin2 "808loop.wav", 1, 0, 1 // read audio from sound file on hard disc
  elseif ginput=1 then                   // IF 'Live Input' IS SELECTED
  gaL = diskin2:a("fox.wav", 1, 0, 1)    // the live input
  gaR = gaL                              // mono input therefore assign right channel to left channel also
  endif
endin

instr 2                                  // convolution reverb instrument
  kSwitch:k = changed(gfile)             // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                      // if i-rate variable is changed...
  reinit UPDATE                          // BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
  endif                                  // end of conditional branching
UPDATE:                                  // label
  if gfile=0 then                        // if 'stairwell' is chosen as convolution file...
  ar1:a = pconvolve(gaL, "StairwellL.wav") // perform convolution between audio input from instr 1 and soundfile stored on disk (left channel)
  ar2:a = pconvolve(gaR, "StairwellR.wav") // perform convolution between audio input from instr 1 and soundfile stored on disk (right channel)
  elseif gfile=1 then                    // if 'dish' is chosen as convolution file...
  ar1 = pconvolve(gaL, "dishL.wav")      // perform convolution between audio input from instr 1 and soundfile stored on disk (left channel)
  ar2 = pconvolve(gaR, "dishR.wav")      // perform convolution between audio input from instr 1 and soundfile stored on disk (right channel)
  endif                                  // end of conditional branching
  aL:a = ntrpol:a(gaL, ar1 * 0.1, gMix)  // create dry/wet mix (left channel)
  aR:a = ntrpol:a(gaR, ar2 * 0.1, gMix)  // create dry/wet mix (right channel)
  outs aL * gGain, aR * gGain            // send audio to outputs
  gaL = 0                                // clear global audio signal from instr 1 (left channel)
  gaR = 0                                // clear global audio signal from instr 1 (right channel)
endin
</CsInstruments>
<CsScore>
i 2 0 36  // INSTRUMENT 2 (CONVOLUTION INSTRUMENT) RUNS FOR 1 HOUR (AND KEEPS REAL-TIME PERFORMANCE GOING)
i 1 0 14
</CsScore>
</CsoundSynthesizer>
