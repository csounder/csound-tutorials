<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-vco-classic-modern.csd: vco: The First Analogue Model
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label   | width | height | x | y
// switches                           on | off | type | width | height | x | y | opcode
gkxy@global:k init 0                   // x-y control
// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gFLTK_MIDI@global:k init 0
// text boxes     type | font | size | width | height | x | y

// value display boxes    width | height | x | y

// sliders             min | max | exp | type | disp | width | height | x | y
gamp@global:k init 0.1                 // Amplitude, 0 to 1
gcps@global:k init 100                 // Frequency (Hertz), 2 to 10000
gleak@global:k init 0                  // Integrator Leak, 0 to 1
gnyx@global:k init sr / 2              // Number of Harmonics, 20 to sr/2
gkpw@global:k init 0.5                 // Pulse Width (CC#1), 0 to 1
gphs@global:k init 0                   // Initial Phase, 0 to 1
// counters      min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gwave@global:k init 2                  // Waveform, 1 to 3
// text boxes         type | font | size | width | height | x | y

// xy panels         minx | maxx | miny | maxy | expx | expy | dispx | dispy | width | height | x  | y
gwave2@global:k init 2
gpw2@global:k init 0.5
// set initial values  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 131072, 10, 1) // sine wave
instr 1                                // gbuzz instrument
  porttime:k = linseg:k(0, 0.01, 0.01) // ramping up from zero version of portamento time variable
  MIDIActiveValue:i = 1                // if MIDI activated
  iMIDIflag:i = 0                      // if fltk activated
  iMIDIflag = MIDIActiveValue          // IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
  icps:i = cpsmidinn(p4)               // read cycles per second value from MIDI input
  kMIDIflag:k init iMIDIflag
  if gFLTK_MIDI=0 && kMIDIflag=0 then  // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                              // turnoff this instrument immediately
  endif                                // end of this conditional branch
  if kMIDIflag=1 then                  // if this is a MIDI activated note...
  kcps:k = icps                        // map MIDI note value to WGUIDE1 frequency
  iamp:i = 0 + p5 * (1 - (0)) / 127    // read in MIDI note velocity
  kamp:k = portk(gamp * iamp, porttime) // smooth variable changes with portk
  else                                 // otherwise...
  kcps = portk(gcps, porttime)         // smooth variable changes with portk
  kamp = portk(gamp, porttime)         // smooth variable changes with portk
  endif                                // end of this conditional branch
  // MIDI input
  kpw:k init 0                         // controller 1, 0 to 1
  trig:k = changed(kpw)                // IF THE VARIABLE 'kpw' CHANGES FROM ITS PREVIOUS VALUE GENERATE A MOMENTARY '1' TRIGGER
  // pitch bend
  SemitoneBendRange:i = 2              // pitch bend range in semitones
  imin:i = 0                           // equilibrium position
  bend:k init 0                        // pitch bend variable (in semitones)
  kcps = kcps * semitone(bend)         // APPLY PITCH BEND TO kcps
  kpw = portk(gkpw, porttime)          // apply portamento smoothing
  maxd:i = 1
  kSwitch:k = changed(gleak, gnyx, gwave, gphs) // if any of the input arg changes generate a mometary '1' trigger
  if kSwitch=1 then                    // if i-rate variable change trigger is '1'...
  reinit UPDATE                        // begin a reinitialisation pass from label 'update'
  endif                                // end of conditional branch
UPDATE:                                // a lable - reinitiliasation begins form here
  env:a = linsegr:a(0, 0.01, 1, 0.01, 0) // anti-click envelope
  sig:a = vco(env * kamp, kcps, i(gwave), kpw, gsine, maxd, i(gleak), i(gnyx) / sr, i(gphs))
  if gkxy == 1 then
  kpw = portk(gpw2, porttime)
  fadecurve:i = ftgenonce(0, 0, 1024, 20, 2) // hanning window used for the crossfading curves
  wave:k = (gwave2 - 1) / 2
  kamp1:k = table:k(wave + 0.5, fadecurve, 1)
  kamp2:k = table:k(wave, fadecurve, 1)
  kamp3:k = table:k(wave - 0.5, fadecurve, 1)
  aamp1:a = interp(kamp1)
  aamp2:a = interp(kamp2)
  aamp3:a = interp(kamp3)
  a1:a = vco(kamp, kcps, 1, kpw, gsine, maxd, i(gleak), i(gnyx) / sr, i(gphs))
  a2:a = vco(kamp, kcps, 2, kpw, gsine, maxd, i(gleak), i(gnyx) / sr, i(gphs))
  a3:a = vco(kamp, kcps, 3, kpw, gsine, maxd, i(gleak), i(gnyx) / sr, i(gphs))
  sig = sum:a(a1 * aamp1, a2 * aamp2, a3 * aamp3)
  endif
  rireturn                             // return from reinitialisation pass to performance time passes
  outall sig * 7.9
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
