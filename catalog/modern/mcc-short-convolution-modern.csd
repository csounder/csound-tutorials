<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-short-convolution-modern.csd: The Sound Inside a Wooden Mug
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label         | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                   // On/Off

// value display boxes   width | height | x  |  y

// sliders                 min  |   max | exp | type |   disp   | width | height | x | y
gGain@global:k init 0.3                  // Gain, 0 to 1
gMix@global:k init 1                     // Dry/Wet Mix, 0 to 1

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

// impulse (sound) files
gfile1L@global:i = ftgen(0, 0, 4096, 1, "Wood.wav", 0, 0, 1)
gfile1R@global:i = ftgen(0, 0, 4096, 1, "Wood.wav", 0, 0, 2)
gfile2L@global:i = ftgen(0, 0, 4096, 1, "Mug.wav", 0, 0, 1)
gfile2R@global:i = ftgen(0, 0, 4096, 1, "Mug.wav", 0, 0, 2)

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

instr 2                                  // convolution reverb instrument (always on)
  if gfile=0 then                        // if 'stairwell' is chosen as convolution file...
  fnL:i = gfile1L
  fnR:i = gfile1R
  iftlen:i = ftlen(fnL)
  size:i = iftlen
  ar1:a = dconv:a(gaL, size, fnL)
  ar2:a = dconv:a(gaR, size, fnR)
  elseif gfile=1 then                    // if 'dish' is chosen as convolution file...
  fnL = gfile2L
  fnR = gfile2R
  iftlen = ftlen(fnL)
  size = iftlen
  ar1 = dconv:a(gaL, size, fnL)
  ar2 = dconv:a(gaR, size, fnR)
  endif

  aL:a = ntrpol:a(gaL, ar1 * 0.3, gMix)  // create dry/wet mix (left channel)
  aR:a = ntrpol:a(gaR, ar2 * 0.3, gMix)  // create dry/wet mix (right channel)
  outs (aL * gGain) * 0.65, (aR * gGain) * 0.65 // send audio to outputs
  gaL = 0                                // clear global audio signal from instr 1 (left channel)
  gaR = 0                                // clear global audio signal from instr 1 (right channel)
endin
</CsInstruments>
<CsScore>
i 2 0 36  // INSTRUMENT 2 (CONVOLUTION INSTRUMENT) RUNS FOR 1 HOUR (AND KEEPS REAL-TIME PERFORMANCE GOING)
i 1 0 14
</CsScore>
</CsoundSynthesizer>
