<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-delay-shifter-one-modern.csd: The Delay as Pitch Shifter, First Try
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                    | width | height | x | y

// switches                                             on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1             // On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value_display_boxes     width | height | x | y

// sliders                     min |  max | exp | type | disp    | width | height | x | y
gGain@global:k init 0.5            // Gain, 0 to 1
gtrans@global:k init 0             // Transposition (semitones), -24 to 24
gdlt@global:k init 0.05            // Delay Time, .001 to .2
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1                            // plays file
  if gOnOff=0 then                 // sense fltk on/off switch
  turnoff                          // turn this instrument off immediately
  endif                            // end of conditional branching
  if ginput=0 then
  // output  opcode file           | speed | inskip | looping (0=off 1=on)
  sig:a = diskin2:a("AndItsAll.wav", 1, 0, 1)
  else
  sig = diskin2:a("fox.wav", 1, 0, 1) // the live input
  endif
  gsig@global:a = sig * gGain      // rescale audio signal with on-screen gain slider
endin

instr 2                            // pitch shifter-delay instrument
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  trans:k = portk(gtrans, porttime) // smooth changes in slider variable
  dlt:k = portk(gdlt, porttime)    // smooth changes in slider variable
  octfract:k = trans / 12          // transposition as fraction of an octave
  ratio:k = octave(octfract)       // ratio to produce pitch shift
  rate:k = (ratio - 1) / dlt       // subtract 1/1 speed
  phase:a = phasor:a(-rate)        // moving phase 1 - 0
  ignore:a delayr 0.2              // alloc delay line
  delsig:a = deltap3(phase * dlt)  // variable tap
  delayw gsig                      // write audio to the beginning of the delay buffer
  outs delsig, delsig
  clear gsig                       // clear the global audio send variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 -1  // INSTRUMENT 2 PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
