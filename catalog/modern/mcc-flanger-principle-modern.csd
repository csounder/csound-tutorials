<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-flanger-principle-modern.csd: The Flanger from First Principles
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// fltk interface code
// label                    | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                   // Input On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0
gmode@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value_display_boxes     width | height | x | y

// sliders                     min      |  max | exp | type |      disp    | width | height | x | y
gdlt@global:k init 0.0001                // Delay Time (sec), ksmps/sr to 1
gmix@global:k init 0.5                   // Dry/Wet Mix, 0 to 1
gfeedamt@global:k init 0.9               // Feedback Amount, -.99 to .99
gamp@global:k init 0.2                   // Output Amplitude Rescaling, 0 to 1
gFlaDepth@global:k init 0.005            // Flanger Modulation Depth (sec), 0 to .2
gFlaRate@global:k init 0.05              // Flanger Modulation Rate (hz.), .001 to 7
gingain@global:k init 0                  // Live Input Gain, 0 to 1
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
glfoshape@global:i = ftgen(0, 0, 131072, 19, 0.5, 1, 180, 1) // u-shape parabola
instr 1                                  // plays file
  if gOnOff=0 then                       // sense fltk on/off switch
  turnoff                                // turn this instrument off immediately
  endif
  if ginput == 0 then                    // IF INPUT '808loop.wav' IS SELECTED...
  gsigL@global:a, gsigR@global:a diskin2 "808loop.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                                   // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gsigL = sigL * gingain                 // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain                 // SCALE USING 'Input Gain' SLIDER
  endif                                  // end of conditional branching
endin

instr 2                                  // flanger-delay instrument
  iporttime:i = 0.1                      // portamento time
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // use of an envelope value that quickly ramps up from zeron to the required value prevents variables gliding to their required values each time the instrument is started
  kdlt:k = portk(gdlt, kporttime)        // PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
  adlt:a = interp(kdlt)                  // A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
  mod:a = oscili:a(gFlaDepth, gFlaRate, glfoshape) // OSCILLATOR THAT MAKES USE OF THE POSITIVE DOMAIN ONLY U-SHAPE PARABOLA WITH FUNCTION TABLE NUMBER gilfoshape
  adlt = sum:a(adlt, mod)                // static delay time and modulating delay time are summed
  // remember that the length of the delay buffer defined will have to take account of the summed maximum of the static delay time and modulating delay time

  if gmode=0 then
  // ;;left channel delay
  bufferL:a delayr 1.2                   // create a delay buffer of 5 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigL:a = deltap3(adlt)              // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsigL + (delsigL * gfeedamt)    // write audio source and feedback signal into the beginning of the buffer
  // ;;right channel delay
  bufferR:a delayr 1.2                   // create a delay buffer of 5 seconds duration (equivalent to the maximum delay time possible using this example)
  delsigR:a = deltap3(adlt)              // TAP THE DELAY LINE AT gkdlt SECONDS
  delayw gsigR + (delsigR * gfeedamt)    // write audio source and feedback signal into the beginning of the buffer
  elseif gmode=1 then
  delsigL = flanger(gsigL, adlt, gfeedamt, 1.2)
  delsigR = flanger(gsigR, adlt, gfeedamt, 1.2)
  endif
  aL:a = ntrpol:a(gsigL, delsigL, gmix)  // create dry/wet mix
  aR:a = ntrpol:a(gsigR, delsigR, gmix)  // create dry/wet mix
  outs aL * gamp, aR * gamp              // create a mix between the wet and the dry signals at the output
  clear gsigL, gsigR                     // clear the global audio send variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 -1  // INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
