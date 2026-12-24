<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-simplest-modern.csd: FM in Its Simplest Form
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// fltk interface code
// label                           | width | height | x | y

// switches                                      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                              // On/Off

// value display boxes     width | height | x |  y

// min  |  max  | exp | type |   disp   | width | height | x | y
gModAmp@global:k init 1000                          // Modulator Amplitude, 0 to 1
gCarrAmp@global:k init 0.854                        // Carrier Amplitude, 0 to 1
// min | max | step | type | width | height | x  | y
gModFreq@global:k init 200                          // Modulator Frequency, 0 to 20000
gCarrFreq@global:k init 200                         // Carrier Frequency, 0 to 20000

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 65536, 10, 1)          // a sine wave (interpolating oscillator opcodes are used therefore a small table size (+1) can be used)
instr 1
  if gOnOff=0 then                                  // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                           // turn this instrument off
  endif                                             // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005)  // create a variable function that rapidly ramps up to a set value
  kModAmp:k = portk(gModAmp, porttime)              // smooth slider variable
  aModAmp:a = interp(kModAmp)                       // interpolate and create an audio rate version of k-rate variable
  // output  opcode amplitude   |   frequency               | function_table
  Modulator:a = oscili:a(aModAmp, gModFreq, gsine)  // define the modulator waveform
  Carrier:a = oscili:a(gCarrAmp, gCarrFreq + Modulator, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  outs Carrier, Carrier                             // send the audio output of the carrier waveform *only* to the outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
