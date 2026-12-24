<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-one-slider-three-modern.csd: One Slider, Three Paths
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// opcode |             "label"          | width | height | x | y

// value display box to display the output of the slider
// handle        | opcode | "label"          | width | height | pos_x | pos_y

// create a slider, range 0 to 1
// output | o.p.handle |    opcode       |    "label"   | min | max | exp | type | display_handle | width | height | pos_x | pos_y
gval@global:k init 0                                // Range: 0-1, 0 to 1

// create 3 valuators that will allow us to display the 3 note number values calculated in instrument 1
// min | max | step | type | width | height | x | y

// initialise the slider position
// opcode     | initial_value | destination_handle

// some text boxes are created to describe what will happen
// type | font | size | width | height | x | y

// the three note number mappings
// GEN 8 is used which creates a smooth spline through the break points prescribed
gNoteMap0@global:i = ftgen(0, 0, 4096, -8, 60, 2048, 52, 2048, 61)
gNoteMap1@global:i = ftgen(0, 0, 4096, -8, 54, 2048, 54, 2048, 37)
gNoteMap2@global:i = ftgen(0, 0, 4096, -8, 57, 2048, 53, 2048, 49)

gwave@global:i = ftgen(0, 0, 4096, 10, 1, 1 / 2, 1 / 4, 1 / 8, 1 / 16, 1 / 32, 1 / 64, 1 / 128, 1 / 256, 1 / 512, 1 / 1024) // a rich harmonic waveform

instr 1
  // translate slider value into a note number using the appropriate mapping table
  num:k = table:k(gval, gNoteMap0 + p4, 1)

  freq:k = cpsmidinn(num)

  // THE FOLLOWING 6 LINES OF CODE ARE USED TO DISPLAY THE VARIABLES kfreq1, kfreq2 & kfreq3  IN FLTK VALUATOR BOXES
  kmetro:k = metro(20)                              // create a metronome of pulses that will be used to limit the maximum rate of widget update
  if kmetro == 1 then                               // if a metronome click is received...
  trig:k = changed(gval)                            // ...IF kfreq1 GENERATE A TRIGGER IMPULSE

  endif

  // create the oscillator
  sig:a = vco2(0.04, freq)                          // generate a sawtooth tone
  sig = tone(sig, 1000)                             // soften it a little with a lowpass filter
  sig = pareq(sig, 100, 6, 0.5)                     // fatten the bass end
  delL:a = rspline:a(0.01, 0.05, 0.05, 0.1)         // delay times random spline function
  delR:a = rspline:a(0.01, 0.05, 0.05, 0.1)
  aL:a = vdelay3(sig, (delL + 0.001) * 1000, 1000)  // delay the signal in two ways to generate a stereo signal
  aR:a = vdelay3(sig, (delR + 0.001) * 1000, 1000)
  outs aL + sig, aR + sig                           // send audio to outputs mix the dry,undelayed audio with the delayed audio for each channel
endin
</CsInstruments>
<CsScore>
// p4
i 1 0 36 0
i 1 0 36 1
i 1 0 36 2
// P4 defines the mapping table to be used in translating slider value to note number value
</CsScore>
</CsoundSynthesizer>
