<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bend-five-modern.csd: Five Uses for the Pitch Wheel
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label     width | height | x | y

// counters       min | max | STEP1 | STEP2 | type | width | height | x |  y  | opcode
gsource@global:k init 1                         // Sound File 1=Drums 2=Voice, 1 to 2
gmode@global:k init 2                           // Example, 1 to 5

// set initial values for sliders  |value | handle

// instructions and info panel                 width | height | x | y

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gfile1@global:i = ftgen(0, 0, 524288, 1, "808loopMono.wav", 0, 0, 0) // FILE 1 STORED TO RAM (FOR 'mincer' opcode)
gfile2@global:i = ftgen(0, 0, 262144, 1, "AndItsAll.wav", 0, 0, 0) // FILE 2 STORED TO RAM (FOR 'mincer' opcode)

instr 1
  porttime:k = linseg:k(0, 0.001, 0.01)         // a function that ramps up quickly from zero to a held value

  if gmode=1 then                               // if 'diskin player 1' example is chosen (option 1). reverse_double_speed -> stop -> double_speed
  bend:k init 0                                 // pitch bend outputs values in the range -2 to 2. equilibrium position = 0
  bend = portk(bend, porttime)                  // apply portamento smoothing to pitch bend changes
  if gsource=1 then                             // if source is 'drums'...
  sig:a = diskin2:a("808loopMono.wav", bend, 0, 1) // create audio from diskin player using file 1
  else                                          // otherwise (i.e. source is 'voice')...
  sig = diskin:a("AndItsAll.wav", bend, 0, 1)   // create audio from diskin player using file 2
  endif                                         // end of conditional
  outs sig, sig                                 // send audio to ouputs

  elseif gmode=2 then                           // if 'diskin player 2' example is chosen (option 2). half-speed -> normal-speed -> double-speed
  bend init 0                                   // pitch bend outputs values in the range -1 to 1. equilibrium position = 0
  bend = portk(bend, porttime)                  // apply portamento smoothing to pitch bend changes
  if gsource=1 then                             // if source is 'drums'...
  sig = diskin2:a("808loopMono.wav", octave(bend), 0, 1) // create audio from diskin player using file 1
  else                                          // otherwise (i.e. source is 'voice')...
  sig = diskin:a("AndItsAll.wav", octave(bend), 0, 1) // create audio from diskin player using file 2
  endif                                         // end of conditional
  outs sig, sig                                 // send audio to ouputs

  elseif gmode=3 then                           // if 'time-stretch 1' example is chosen (option 3). reverse_normal_speed -> stop -> normal_speed
  bend init 0                                   // pitch bend outputs values in the range -1 to 1. equilibrium position = 0
  cps:i = cpsmidinn(p4)                         // read in MIDI pitch
  rtio:i = cps / cpsoct(8)                      // create a transposition ratio (middle c will be unison)
  bend = portk(bend, porttime)                  // apply portamento smoothing to pitch bend changes
  len1:i = nsamp(gfile1)                        // deduce number of audio sample in sound file
  len2:i = nsamp(gfile2)                        // deduce number of audio sample in sound file
  ptr1:a = phasor:a((bend * sr) / len1)         // create a moving phase pointer for file 1 (range 0 - 1)
  ptr2:a = phasor:a((bend * sr) / len2)         // create a moving phase pointer for file 2 (range 0 - 1)
  if gsource=1 then                             // if source is 'drums'...
  sig = mincer:a(ptr1 * (len1 / sr), 1, rtio, gfile1, 0) // time stretching of file 1
  else                                          // otherwise (i.e. source is 'voice')...
  sig = mincer:a(ptr2 * (len2 / sr), 1, rtio, gfile2, 0) // time stretching of file 2
  endif                                         // end of conditional branch
  outs sig, sig                                 // send audio to outputs and control output amplitude

  elseif gmode=4 then                           // if 'time-stretch 2' example is chosen (option 4). half_speed -> normal_speed -> double_speed
  bend init 0                                   // pitch bend outputs values in the range -1 to 1. equilibrium position = 0
  cps = cpsmidinn(p4)                           // read in MIDI pitch
  rtio = cps / cpsoct(8)                        // create a transposition ratio (middle c will be unison)
  bend = octave(bend)                           // now within the range 0.5 - 2. equilibrium position = 1.
  bend = portk(bend, porttime)                  // apply portamento smoothing to pitch bend changes
  len1 = nsamp(gfile1)                          // deduce number of audio sample in sound file
  len2 = nsamp(gfile2)                          // deduce number of audio sample in sound file
  ptr1 = phasor:a((bend * sr) / len1)           // create a moving phase pointer for file 1 (range 0 - 1)
  ptr2 = phasor:a((bend * sr) / len2)           // create a moving phase pointer for file 2 (range 0 - 1)
  if gsource=1 then                             // if source is 'drums'...
  sig = mincer:a(ptr1 * (len1 / sr), 1, rtio, gfile1, 0) // time stretching of file 1
  else                                          // otherwise (i.e. source is 'voice')...
  sig = mincer:a(ptr2 * (len2 / sr), 1, rtio, gfile2, 0) // time stretching of file 2
  endif                                         // end of conditional branch
  outs sig, sig                                 // send audio to outputs and control output amplitude

  elseif gmode=5 then                           // if 'panning' example is chosen (option 5). pan_to_left -> centre -> pan_to_right
  bend init 0                                   // pitch bend outputs values in the range 0 - 1. equilibrium position = 0.5
  bend = portk(bend, porttime)                  // apply portamento smoothing to pitch bend changes
  cps = cpsmidinn(p4)                           // read in MIDI pitch
  rtio = cps / cpsoct(8)                        // create a transposition ratio (middle c will be unison)
  if gsource=1 then                             // if source is 'drums'...
  sig = diskin2:a("808loopMono.wav", rtio, 0, 1) // create looping audio signal from file 1
  else                                          // otherwise (i.e. source is 'voice')...
  sig = diskin2:a("AndItsAll.wav", rtio, 0, 1)  // create looping audio signal from file 2
  endif                                         // end of conditional branch
  aL:a, aR:a pan2 sig, bend                     // create stereo panned signal
  outs aL, aR                                   // send audio to ouputs

  endif                                         // end of conditional branch (select example block)
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
