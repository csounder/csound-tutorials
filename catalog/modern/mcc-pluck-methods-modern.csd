<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pluck-methods-modern.csd: pluck: Six Ways to Decay
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y

// buttons     on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 0                  // Pluck!
// value display boxes  label  | width | height | x |  y

// sliders                   min |  max  | exp | type |   disp    | width | height | x  | y
gamp@global:k init 0.2                  // Amplitude, 0 to 1
gcps@global:k init 400                  // Frequency, 1 to 20000
gantcps@global:k init 400               // Frequency (Buffer) (i-rate), 1 to 20000
gparm1@global:k init 0                  // Smoothing Parameter 1, 0 to 1
gparm2@global:k init 0                  // Smoothing Parameter 2, 0 to 1
// counters        min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gmeth@global:k init 1                   // Decay Type (i-rate), 1 to 6
gkfn@global:k init 0                    // Initial Buffer, 0 to 1
// text boxes                    type | font | size | width | height | x | y

// set initial values of fltk valuators
// value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gpulse@global:i = ftgen(1, 0, 4096, 7, 1, 4096, 1) // a wide flat pulse waveform
instr 1
  porttime:k = linseg:k(0, 0.01, 0.05)  // portamento time ramps up quickly from zero
  MIDIActiveValue:i = 1                 // if MIDI activated
  MIDIflag:i = 0                        // if fltk activated
  mididefault MIDIActiveValue, MIDIflag // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
  icps:i = cpsmidinn(p4)                // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = 0 + p5 * (1 - (0)) / 127      // read note velocity. will be within the range 0 and 1
  bend:k init 0                         // PITCH BEND VARIABLE (IN oct FORMAT)
  if gOnOff == 0 && MIDIflag == 0 then  // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                               // turn off this instrument immediately
  endif                                 // end of this conditional branch
  if MIDIflag == 1 then                 // if this is a MIDI activated note...
  kcps:k = icps * semitone(bend)        // map MIDI note value to WGUIDE1 frequency
  amp:k = gamp * vel
  else                                  // otherwise...
  kcps = portk(gcps, porttime)          // smooth variable changes with portk
  amp = portk(gamp, porttime)           // apply portamento smoothing
  endif                                 // end of this conditional branch
  sig:a = pluck(amp, kcps, i(gantcps), i(gkfn), i(gmeth), i(gparm1), i(gparm2))
  env:a = linsegr:a(1, 0.1, 0)
  outall (sig * env) * 4.3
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
