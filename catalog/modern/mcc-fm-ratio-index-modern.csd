<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-ratio-index-modern.csd: FM with Ratio and Index
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                           | width | height | x | y

// switches                                      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                      // On/Off

// value display boxes    width | height | x |  y

// sliders                   min  |  max | exp | type |   disp     | width | height | x | y
gbasefreq@global:k init 100                 // Base Frequency, 20 to 20000
// xy panels          minx | maxx | miny | maxy | expx | expy |   dispx   | dispy  | width | height | x | y
gbasefreq init 100
gindex@global:k init 3
// sliders                   min  |   max | exp | type |   disp     | width | height | x | y
gCarAmp@global:k init 0.2                   // Carrier Amplitude, 0 to 1
// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// text boxes         min | max | step | type | width | height | x  | y
gCarRatio@global:k init 1                   // , .125 to 8
gModRatio@global:k init 1                   // , .125 to 8
gPeakDev@global:k init 0                    // Peak Deviation, 0 to 10000
// text boxes          type | font | size | width | height | x | y

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 65536, 10, 1)  // function table that stores a single cycle of a sine wave
instr 1
  if gOnOff=0 then                          // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                                   // turn this instrument off
  endif                                     // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.01)     // create a ramping up function to represent portamento time
  index:k = portk(gindex, porttime)         // apply portamento smoothing
  basefreq:k = portk(gbasefreq, porttime)   // apply portamento smoothing
  CarAmp:k = portk(gCarAmp, porttime)       // apply portamento smoothing
  peakdeviation:k = basefreq * index        // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation
  // output  opcode amplitude         |     frequency                         | function_table
  Modulator:a = oscili:a(peakdeviation, basefreq * gModRatio, gsine) // define the modulator waveform
  Carrier:a = oscili:a(CarAmp, (basefreq * gCarRatio) + Modulator, gsine) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  outs Carrier * 4.3, Carrier * 4.3         // send the audio output of the carrier waveform *only* to the outputs
  trig:k = metro(4)                         // create a repeating trigger signal
  if trig == 1 then
  trig = changed(gbasefreq)
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
