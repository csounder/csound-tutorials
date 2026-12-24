<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-mandolin-modern.csd: Mandolin
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label      | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 0              // Pluck!
// value display boxes label  | width | height | x |  y

// sliders                     min  | max   | exp | type |   disp   | width | height | x   | y
gamp@global:k init 0.3              // Amplitude, 0 to 1
gfreq@global:k init 250             // Frequency, 20 to 10000
gpluck@global:k init 0.1            // Pluck Position, 0.001 to 1
gdetune@global:k init 0.9           // Detune, 0.9 to 2
ggain@global:k init 0.97            // Gain, 0.97 to 1
gsize@global:k init 1               // Size, 0.004 to 2
// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gifn@global:i = ftgen(2, 0, 16384, 1, "mandpluk.aiff", 0, 0, 1)
instr 1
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
  res:a = mandol(amp, freq, gpluck, gdetune, ggain, gsize, gifn) // [, iminfreq]
  env:a = linsegr:a(1, 0.01, 0)     // anti-click envelope
  outall (res * env) * 7.1          // send audio to outputs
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
