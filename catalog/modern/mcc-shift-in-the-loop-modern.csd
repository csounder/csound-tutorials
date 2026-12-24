<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-shift-in-the-loop-modern.csd: A Pitch Shifter in the Loop
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label                                         | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                      // Input On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x  |  y | opcode | ins | starttim | dur
ginput@global:k init 0
gPSmethod@global:k init 0

// general_text_settings   size | font |  align | red | green | blue

// text boxes       type | font | size | width | height | x |  y

// value_display_boxes     width | height | x | y

// sliders                    min |  max | exp | type |      disp    | width | height | x | y
gdlt@global:k init 0.31                     // Delay Time (sec), 0.001 to 5
gmix@global:k init 0.7                      // Dry/Wet Mix, 0 to 1
gfeedamt@global:k init 0.8                  // Feedback Amount, 0 to 0.99
gamp@global:k init 0.7                      // Output Amplitude Rescaling, 0 to 1
gporttime@global:k init 0.3                 // Portamento Time, 0 to 2
gkPS@global:k init 2                        // Pitch Shift (semitones), -12 to 12
gingain@global:k init 0                     // Live Input Gain, 0 to 1

// set_initial_values  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1                                     // plays file
  if gOnOff=0 then                          // if on/off switch is off...
  turnoff                                   // ...turn this instrument off
  endif                                     // end of conditional branch
  if ginput == 0 then                       // IF INPUT 'Sample' IS SELECTED...
  gsig@global:a = diskin2:a("AndItsAll.wav", 1, 0, 1) // generate 1 audio signal from a mono sound file (note the use of a global variable)
  else                                      // otherwise
  sig:a = diskin2:a("fox.wav", 1, 0, 1)     // the live input
  gsig = sig * gingain                      // SCALE AMPLITUDE USING 'Input Gain' SLIDER
  endif                                     // end of conditional branch
endin

instr 2                                     // delay instrument
  porttime:k = linseg:k(0, 0.001, 1)        // use of an envelope value that quickly ramps up from zero to 1. this prevents variables gliding to their required values each time the instrument is started.
  porttime = porttime * gporttime           // scale portamento function with fltk slider value
  kdlt:k = portk(gdlt, porttime)            // PORTAMENTO IS APPLIED TO THE VARIABLE 'gkdlt'. A NEW VARIABLE 'kdlt' IS CREATED.
  adlt:a = interp(kdlt)                     // A NEW A-RATE VARIABLE 'adlt' IS CREATED BY INTERPOLATING THE K-RATE VARIABLE 'kdlt'
  buffer:a delayr 5                         // create a delay buffer of 5 seconds duration (equivalent to the maximum delay time possible using this example)
  delsig:a = deltap3(adlt)                  // TAP THE DELAY LINE AT gkdlt SECONDS

  if gPSmethod == 0 then
  fsig1:f = pvsanal(delsig, 2048, 512, 2048, 1) // convert delay tap to fsig
  fsig2:f = pvscale(fsig1, semitone(gkPS))  // pitch shift fsig
  delsig = pvsynth(fsig2)                   // convert fsig back into an audio signal
  elseif gPSmethod == 1 then
  halfsine:i = ftgenonce(0, 0, 1025, 9, 0.5, 1, 0) // half sine window function used for amplitude enveloping
  phase1:a = phasor:a(-(semitone(gkPS) - 1) / 0.05)
  phase2:a = phasor:a(-(semitone(gkPS) - 1) / 0.05, 0.5)
  gate1:a = tablei:a(phase1, halfsine, 1, 0, 1)
  gate2:a = tablei:a(phase2, halfsine, 1, 0, 1)
  delsig1:a = vdelay(delsig, phase1 * 0.05 * 1000, 0.05 * 1000)
  GatedSig1:a = delsig1 * gate1
  delsig2:a = vdelay(delsig, phase2 * 0.05 * 1000, 0.05 * 1000)
  GatedSig2:a = delsig2 * gate2
  delsig = (GatedSig1 + GatedSig2) / 2
  else
  fsig1 = pvsanal(delsig, 2048, 512, 2048, 1) // convert delay tap to fsig
  fsig2 = pvscale(fsig1, semitone(gkPS), 1) // pitch shift fsig
  delsig = pvsynth(fsig2)                   // convert fsig back into an audio signal
  endif

  delayw gsig + (delsig * gfeedamt)         // write audio source and feedback signal into the beginning of the buffer
  Mix:a = ntrpol:a(gsig, delsig, gmix)      // create wet/dry mix for left channel
  outall Mix * gamp                         // create a mix between the wet and the dry signals at the output
  clear gsig                                // clear the global audio send variables
endin
</CsInstruments>
<CsScore>
i 2 0 36  // INSTRUMENT 2 PLAYS FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
