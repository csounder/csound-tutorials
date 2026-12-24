<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-moog-model-modern.csd: The moog Opcode
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                   // On/Off(MIDI)

// value display boxes     width | height | x |  y

// sliders                    min  |   max | exp | type |   disp     | width | height | x | y
gamp@global:k init 0.03                  // Amplitude, 0 to 0.1
gfreq@global:k init 400                  // Frequency, 20 to 20000
gfiltq@global:k init 0.8                 // Filter Resonance, 0.8 to 0.9
gfiltrate@global:k init 0.8              // Filter Rate, 0 to 0.0002
gvibf@global:k init 5                    // Vibrato Frequency (hertz), 0 to 16
gvamp@global:k init 0                    // Vibrato Amplitude, 0 to 0.1
// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gwfn@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gwfn1@global:i = ftgen(1, 0, 256, 1, "impuls20.aiff", 0, 0, 0) // waveform suggested by the csound manual
gwfn2@global:i = ftgen(2, 0, 256, -7, 1, 128, 1, 0, -1, 128, -1) // square wave
gafn@global:i = ftgen(0, 0, 8192, 1, "mandpluk.aiff", 0, 0, 0) // attack waveform
gvfn@global:i = ftgen(0, 0, 256, 10, 1)  // vibrato waveform
instr 1
  porttime:k = linseg:k(0, 0.01, 0.05)   // portamento time ramps up quickly from zero
  MIDIActiveValue:i = 1                  // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)          // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  vel:i = (p4 > 0 ? p5 / 127 : 1)        // read note velocity. will be within the range 0 and 1
  bend:k init 0                          // PITCH BEND VARIABLE (IN oct FORMAT)
  if gOnOff == 0 && MIDIflag == 0 then   // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                // turn off this instrument immediately
  endif                                  // end of this conditional branch
  if MIDIflag == 1 then                  // if this is a MIDI activated note...
  freq:k = cps * semitone(bend)          // map MIDI note value to WGUIDE1 frequency
  amp:k = gamp * vel
  else                                   // otherwise...
  freq = portk(gfreq, porttime)          // smooth variable changes with portk
  amp = portk(gamp, porttime)            // apply portamento smoothing
  endif                                  // end of this conditional branch
  wfn:i = i(gwfn) + 1
  res:a = moog(amp, freq, gfiltq, gfiltrate, gvibf, gvamp, gafn, wfn, gvfn)
  env:a = linsegr:a(1, 0.01, 0)          // anti-click envelope
  outall res * 2.3                       // send audio to outputs
endin

instr 3                                  // SYNCHRONIZE MIDI MOD. WHEEL AND FLTK 'Vibrato Amplitude' SLIDER
  vamp:k init 0                          // controller 1, 0 to 0.1
  trig:k = changed(vamp)                 // check to see if mod. wheel has moved. output a value of 1 if it has, otherwise zero
endin
</CsInstruments>
<CsScore>
i 3 0 36  // INSTRUMENT 3 PLAYS A NOTE FOR 1 HOUR AND KEEPS REALTIME PERFORMANCE GOING
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
