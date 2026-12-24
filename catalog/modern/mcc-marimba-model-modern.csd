<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-marimba-model-modern.csd: Marimba
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label      | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 0              // Strike!
// value display boxes label  | width | height | x |  y

// sliders                     min    | max  |  exp | type |   disp     | width | height | x   | y
gamp@global:k init 0.3              // Amplitude, 0 to 1
gfreq@global:k init 250             // Frequency, 20 to 10000
ghrd@global:k init 0.5              // Stick Hardness, 0 to 1
gpos@global:k init 0.4              // Strike Position, 0 to 1
gvibf@global:k init 0.5             // Vibrato Frequency, 0 to 15
gvamp@global:k init 0               // Vibrato Amplitude, 0 to 1
gdec@global:k init 1                // Decay Time, 0 to 5
gdoubles@global:k init 0.00001      // Doubles (% likelihood), 0.00001 to 100
gtriples@global:k init 0.00001      // Triples (% likelihood), 0.00001 to 100
// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gimp@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gmp1@global:i = ftgen(1, 0, 1024, 1, "marmstk1.wav", 0, 0, 0)
gmp2@global:i = ftgen(2, 0, 1048576, 1, "Songpan.wav", 0, 0, 1)
gvibfn@global:i = ftgen(0, 0, 4096, 10, 1) // a sine wave
instr 1                             // fltk activated instrument
  MIDIActiveValue:i = 1             // if MIDI activated
  MIDIflag:i = 0                    // if fltk activated
  mididefault MIDIActiveValue, MIDIflag // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
  if MIDIflag == 1 then             // if this is a MIDI activated note...
  freq:i = cpsmidinn(p4)            // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = 0 + p5 * (1 - (0)) / 127  // read note velocity. will be within the range 0 and 1
  amp:i = i(gamp) * vel
  else                              // otherwise (fltk)...
  freq = i(gfreq)                   // smooth variable changes with portk
  amp = i(gamp)                     // apply portamento smoothing
  endif                             // end of this conditional branch
  kSwitch:k = changed(ghrd, gpos, gdec, gdoubles, gtriples) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit UPDATE
  endif
UPDATE:
  imp:i = i(gimp) + 1
  res:a = marimba(amp, freq, i(ghrd), i(gpos), imp, gvibf, gvamp, gvibfn, i(gdec), i(gdoubles), i(gtriples))
  rireturn
  env:a = linsegr:a(1, 0.1, 0)      // create an amplitude envelope. this will be used to prevent clicks.
  outall (res * env) * 12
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
