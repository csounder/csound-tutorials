<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-syncgrain-player-modern.csd: Granular Player with Syncgrain
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gchans@global:i = 0
gReady@global:i = 0
gSfilepath@global:S = "808loop.wav"

// windowing functions used to dynamically shape the grains
// num | init_time | size | gen_routine | partial_num | strength | phase
// grain envelope window function tables:
gwfn1@global:i = ftgen(0, 0, 131072, 20, 2, 1) // hanning
gwfn2@global:i = ftgen(0, 0, 131072, 7, 0, 3072, 1, 128000, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 131072, 5, 0.001, 3072, 1, 128000, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0) // gate - with de-clicking ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 131072, 7, 0, 128000, 1, 3072, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001) // reverse percussive - exponential segments

instr 1
  gloop@global:k = chnget:k("loop")
  gPlayStop@global:k init 0              // Play/stop
  gtranspose@global:k init 0             // Transpose, -24 to 24
  gTransposeOS@global:k init 0           // Transposition offset, 0 to 12
  gdensity@global:k init 40              // Density, 0.5 to 400
  gDensOS@global:k init 0                // Density offset, 0 to 5
  ggrsize@global:k init 0.1              // Size, 0.001 to 1
  gSizeOS@global:k init 0                // Size offset, 0 to 5
  gshape@global:k init 1                 // Shape, 1 to 6: Hanning | Perc.1 | Perc.2 | Gate | Rev.Perc.1 | Rev.Perc.2
  gspeed@global:k init 1                 // Speed, -2 to 2
  glevel@global:k init 1                 // Level, 0 to 3
  gfreeze@global:k = 0                   // Freeze
  gfreeze = 1 - gfreeze
  gPchBndRng@global:k init 2             // Pitch bend, 0 to 24

  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)     // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then                // if a new file has been loaded...
  event "i", 99, 0, 0                    // call instrument to update sample storage function table
  endif

  trig:k = trigger(gPlayStop, 0.5, 0)
  schedkwhen trig, 0, 0, 2, 0, -1
endin

instr 99                                 // load sound file
  gchans = filenchnls(gSfilepath)        // derive the number of channels (mono=1,stereo=2) in the sound file
  gtableL@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, 0, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                             // if no string has yet been loaded giReady will be zero

endin

instr 2                                  // triggered by 'play/stop' button
  if gPlayStop == 0 then
  turnoff
  endif
  if gReady=1 then                       // i.e. if a file has been loaded
  AttTim:i = 0                           // Attack time, 0 to 5
  RelTim:i = 0.05                        // Release time, 0.01 to 5
  if AttTim > 0 then                     // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)         // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)               // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                  // interpolate and create a-rate envelope
  porttime:k = linseg:k(0, 0.001, 0.05)  // portamento time function. (Rises quickly from zero to a held value.)
  density:k = portk(gdensity, porttime)  // apply portamento smoothing to changes in speed
  prate:k = portk(gspeed, porttime)
  level:k = portk(glevel, porttime)      // apply portamento smoothing to changes in level

  DensOS:k = gauss:k(gDensOS)
  DensMlt:k = octave(DensOS)
  density = density * DensMlt

  transpose:k = portk(gtranspose, porttime)
  TransposeOS:k = gauss:k(gTransposeOS)
  transpose = transpose + TransposeOS

  SizeOS:k = rand:k(gSizeOS)
  grsize:k = ggrsize * octave(SizeOS)

  golaps@global:i = 5000

  trig:k = changed(gshape)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:

  wfn:i = i(gshape) + gwfn1 - 1
  if gchans == 1 then                    // if mono...
  a1:a = syncgrain(level, density, semitone(transpose), grsize, (prate * gfreeze) / (density * grsize), gtableL, wfn, golaps)
  outs a1 * aenv, a1 * aenv              // send mono audio to both outputs
  elseif gchans == 2 then                // otherwise, if stereo...
  a1 = syncgrain(level, density, semitone(transpose), grsize, (prate * gfreeze) / (density * grsize), gtableL, wfn, golaps)
  a2:a = syncgrain(level, density, semitone(transpose), grsize, (prate * gfreeze) / (density * grsize), gtableR, wfn, golaps)
  outs a1 * aenv, a2 * aenv              // send stereo signal to outputs
  endif
  rireturn
  endif
endin

instr 3
  cps:i = cpsmidinn(p4)                  // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                   // read in midi velocity (as a value within the range 0 - 1)
  PchBnd:k = 0                           // Read in pitch bend
  PchBnd *= gPchBndRng
  AttTim:i = 0                           // Attack time, 0 to 5
  RelTim:i = 0.05                        // Release time, 0.01 to 5
  MidiRef:i = 60                         // MidiRef, 0 to 127
  FrqRatio:i = cps / cpsmidinn(MidiRef)  // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

  if gReady=1 then                       // i.e. if a file has been loaded
  AttTim = 0                             // Attack time, 0 to 5
  RelTim = 0.05                          // Release time, 0.01 to 5
  if AttTim > 0 then                     // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)         // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)               // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                  // interpolate and create a-rate envelope
  porttime:k = linseg:k(0, 0.001, 0.05)  // portamento time function. (Rises quickly from zero to a held value.)
  density:k = portk(gdensity, porttime)  // apply portamento smoothing to changes in speed
  prate:k = portk(gspeed, porttime)
  level:k = portk(glevel, porttime)      // apply portamento smoothing to changes in level
  PchBnd = portk(PchBnd, porttime)

  DensOS:k = gauss:k(gDensOS)
  DensMlt:k = octave(DensOS)
  density = density * DensMlt

  SizeOS:k = rand:k(gSizeOS)
  grsize:k = ggrsize * octave(SizeOS)

  golaps = 5000

  trig:k = changed(gshape)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:

  wfn:i = i(gshape) + gwfn1 - 1
  if gchans == 1 then                    // if mono...
  a1:a = syncgrain(level * amp, density, FrqRatio * semitone:k(PchBnd), grsize, (prate * gfreeze) / (density * grsize), gtableL, wfn, golaps)
  outs a1 * aenv, a1 * aenv              // send mono audio to both outputs
  elseif gchans == 2 then                // otherwise, if stereo...
  a1 = syncgrain(level * amp, density, FrqRatio * semitone:k(PchBnd), grsize, (prate * gfreeze) / (density * grsize), gtableL, wfn, golaps)
  a2:a = syncgrain(level * amp, density, FrqRatio * semitone:k(PchBnd), grsize, (prate * gfreeze) / (density * grsize), gtableR, wfn, golaps)
  outs a1 * aenv, a2 * aenv              // send stereo signal to outputs
  endif
  rireturn
  endif

endin
</CsInstruments>
<CsScore>
i 99 0 0  // read the sound file
i 1  0 36
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
