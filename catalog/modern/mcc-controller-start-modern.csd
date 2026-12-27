<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-controller-start-modern.csd: Give a Controller a First Value
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // SINE WAVE

// The opcode 'initc7' initialises a continuous controller to a specified location between its minimum and maximum value.

// This initialisation value is expressed as a propotion of how far along its path from minimum to maximum it should begin and is therefore always a number in the range 0-1.
// A value of 0 would imply that the slider begins at its lowest setting.
// A value of 1 would imply that the slider begins at its highest setting.
// A value of .5 would imply that the slider begins halfway along its track.

// If you require a midi controlled variable to begin at a specific value the required initialisation value can be calculated using the formula shown below.
// Initialisation defaults to 0 so if you require a controller to begin at minimum it is not necessary to initialise it.

// note that once a slider is physically moved its corresponding csound variable immediately jumps to that new value

// NOTE ALSO THAT THIS INITIALISATION STATEMENT IS PLACED BETWEEN THE HEADER STATEMENTS AND THE FIRST INSTRUMENT DEFINITION (known as the instr 0 definition)
// this means that the controller will be initialised upon beginning the csound session *only
// if the initialisation statement is placed within the instrument code itself it will reinitialise each time a new note is played

// midichannel | ctrlnumber | value(0-1)

// Desired_Controller_Value    -    Controller_Minimum
// Initial__Value    =    _____________________________________________________
// Controller_Maximum          -    Controller_Minimum

instr 1                                           // simple beep instrument - can be activated via a connected MIDI keyboard
  cps:i = cpsmidinn(p4)
  amp:i = 0.2 * p5 / 127

  // output opcode channel | ctrlnumber | minimum | maximum
  volume:k init 1                                 // Volume, 0 to 1
  // with a real fader: initc7 1, 1, 1 above the instruments, and here kvolume ctrl7 1, 1, 0, 1

  porttime:k = linseg:k(0, 0.001, 0.01, 1, 0.01)  // create a ramping up function that will be used for portamento time - this will prevent portamento-ed variables from gliding up to their desired values at note onsets
  volume = portk(volume, porttime)                // APPLY PORTAMENTO TO kvolume TO SMOOTH ITS MOVEMENT

  // initial_level | attack_time | attack_level | decay_time | sustain_level |  release_time | release_level
  env:a = linsegr:a(0, (0.01), 1, (0.1), 0.7, (0.05), 0)

  sig:a = oscili:a(amp, cps, 1)
  outs (sig * env * volume) * 4.7, (sig * env * volume) * 4.7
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
