<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pd-half-modern.csd: Phase Distortion with pdhalf
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                                  // On / Off-MIDI

// value display boxes    width | height | x |  y

// sliders                     min  |   max | exp | type |  disp        | width | height | x | y
gamp@global:k init 0.15                                 // Amplitude, 0 to 1
gfreq@global:k init 400                                 // Frequency (FLTK mode), 1 to 2000
gShapeAmount@global:k init 0.6                          // Phase Distortion Amount (FLTK mode), -1 to 1
// knobs       min  | max | exp | type |   disp   | width | x | y
gstrlevS@global:k init 0                                // Level, -1 to 1
gatttimS@global:k init 0.005                            // Envelope: Attack, .001 to 8
gattlevS@global:k init 1                                // Level 2, -1 to 1
gdectimS@global:k init 1                                // Envelope: Decay, .001 to 8
gsuslevS@global:k init 0                                // Envelope: Sustain, -1 to 1
greltimS@global:k init 0.5                              // Envelope: Release, 0 to 8
grellevS@global:k init 0                                // Level 3, -1 to 1
gvel@global:k init 1                                    // Velocity, 0 to 1
gstrlevA@global:k init 0                                // Amplitude envelope: Level, 0 to 1
gatttimA@global:k init 0.005                            // Amplitude envelope: Attack, .001 to 8
gattlevA@global:k init 1                                // Amplitude envelope: Level 2, 0 to 1
gdectimA@global:k init 1                                // Amplitude envelope: Decay, .001 to 8
gsuslevA@global:k init 1                                // Amplitude envelope: Sustain, 0 to 1
greltimA@global:k init 0.5                              // Amplitude envelope: Release, 0 to 8
grellevA@global:k init 0                                // Amplitude envelope: Level 3, 0 to 1
gLFOdepS@global:k init 0                                // Shape amount LFO: Depth, 0 to 1
gLFOratS@global:k init 1                                // Shape amount LFO: Rate, 0 to 16
gLFOdelS@global:k init 0                                // Shape amount LFO: Delay, 0 to 5
gLFOrisS@global:k init 0                                // Shape amount LFO: Rise, 0 to 5
// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x |  y | opcode
gkfn@global:k init 0
gtype@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes        type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gwave1@global:i = ftgen(1, 0, 131072, 11, 1)            // cosine
gwave2@global:i = ftgen(2, 0, 131072, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0) // odd partials
gwave3@global:i = ftgen(3, 0, 131072, 9, 1, 1, 270, 2, 1, 270, 4, 1, 270, 8, 1, 270, 16, 1, 270, 32, 1, 270) // octaves partials
gsqu@global:i = ftgen(0, 0, 131072, 7, 1, 65536, 1, 0, -1, 65537, -1) // square wave
gwave4@global:i = ftgen(4, 0, 131072, 30, gsqu, 1, 20, sr, 0) // bandlimited square wave
gwave5@global:i = ftgen(5, 0, 131072, 11, 40, 1, 1.1)   // buzz waveform
gwave6@global:i = ftgen(6, 0, 131072, 19, 3, 1, 0, 0, 7, 0.5, 0, 0, 13, 0.1, 0, 0) // selected harmonics waveform
instr 1                                                 // MIDI activated instrument
  trig:k = changed(gkfn)                                // test whether input arguments have changed. if any of them have, output a '1' otherwise output zero.
  if trig=1 then                                        // IF 'ktrig' IS '1'...
  reinit UPDATE                                         // begin a reinitialization pass at label 'update'
  endif                                                 // end of conditionalization pass
  bipolar:i = 0                                         // unipolar/bipolar switch (0=unipolar 1=bipolar)
  fullscale:i = 1                                       // fullscale value
  cps:i = cpsmidinn(p4)
  // pitch bend information is read
  SemitoneBendRange:i = 2                               // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  bend:k = pchbend:k(0, SemitoneBendRange * 2)          // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cps * semitone(bend)
  osc:a = phasor:a(freq)                                // define a phasor
  ShapeEnv:k = cossegr:k(i(gstrlevS), i(gatttimS), i(gattlevS), i(gdectimS), i(gsuslevS), 36000, i(gsuslevS), i(greltimS), i(grellevS)) // envelope used to modulate 'shape amount'
  vel:i = p5 / 127
  ShapeEnv = ShapeEnv * (gvel * vel)
  LFOenv:k = linseg:k(0, i(gLFOdelS) + 0.00001, 0, i(gLFOrisS) + 0.00001, 1, 1, 1)
  ShapeLFO:k = lfo:k(gLFOdepS * LFOenv, gLFOratS, 1)    // triangle waveform
  ShapeAmount:k = limit:k(ShapeEnv + ShapeLFO, -1, 1)
  AmpEnv:a = linsegr:a(i(gstrlevA), i(gatttimA), i(gattlevA), i(gdectimA), i(gsuslevA), i(greltimA), i(grellevA)) // envelope used to modulate amplitude
  pd1:a = pdhalf(osc, ShapeAmount, bipolar, fullscale)  // PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
  pd2:a = pdhalfy(osc, ShapeAmount, bipolar, fullscale) // PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
  if gtype=0 then
  apd:a = pd1
  elseif gtype=1 then
  apd = pd2
  endif
UPDATE:                                                 // label for where to begin reinitialisation pass
  aout:a = tablei:a(apd, i(gkfn) + 1, 1)                // read waveform using phase distorted waveform
  rireturn                                              // return to performance
  outs (aout * gamp * AmpEnv) * 5.7, (aout * gamp * AmpEnv) * 5.7 // send audio to outputs
endin

instr 2                                                 // fltk triggered instrument
  porttime:k = linseg:k(0, 0.001, 0.05)
  freq:k = portk(gfreq, porttime)
  ShapeAmount:k = portk(gShapeAmount, porttime)
  trig:k = changed(gkfn)                                // test whether input arguments have changed. if any of them have, output a '1' otherwise output zero.
  if trig=1 then                                        // IF 'ktrig' IS '1'...
  reinit UPDATE                                         // begin a reinitialisation pass at label 'update'
  endif                                                 // end of conditional pass
  if gOnOff != 0 kgoto CONTINUE                         // sense if fltk instrument on/off switch is not off (in which case skip the next line)
  turnoff                                               // turn this instrument off immediately
CONTINUE:                                               // a label
  bipolar:i = 0                                         // unipolar/bipolar switch (0=unipolar 1=bipolar)
  fullscale:i = 1                                       // fullscale value
  osc:a = phasor:a(freq)                                // define a phasor
  LFOenv:k = linseg:k(0, i(gLFOdelS) + 0.00001, 0, i(gLFOrisS) + 0.00001, 1, 1, 1)
  ShapeLFO:k = lfo:k(gLFOdepS * LFOenv, gLFOratS, 1)    // triangle waveform
  ShapeAmount = limit:k(ShapeAmount + ShapeLFO, -1, 1)
  pd1:a = pdhalf(osc, ShapeAmount, bipolar, fullscale)  // PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
  pd2:a = pdhalfy(osc, ShapeAmount, bipolar, fullscale) // PHASE DISTORT THE PHASOR (aosc) CREATED 4 LINES ABOVE
  if gtype=0 then
  apd:a = pd1
  elseif gtype=1 then
  apd = pd2
  endif
UPDATE:                                                 // label for where to begin reinitialisation pass
  aout:a = tablei:a(apd, i(gkfn) + 1, 1)                // read waveform using phase distorted waveform
  rireturn                                              // return to performance
  outs (aout * gamp) * 5.7, (aout * gamp) * 5.7         // send audio to outputs
endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
