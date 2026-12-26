<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-soundwarp-player-modern.csd: Granular Player with Sndwarp
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gchans@global:i = 0
gFileLen@global:i = 0
gReady@global:i = 0
gSfilepath@global:S = "808loop.wav"

// windowing functions used to dynamically shape the grains
// num | init_time | size | gen_routine | partial_num | strength | phase
// grain envelope window function tables:
// giwfn1    ftgen    0,  0, 131072,  20,   1, 1                     ; HANNING
gwfn1@global:i = ftgen(0, 0, 131072, 9, 0.5, 1, 0) // half sine
gwfn2@global:i = ftgen(0, 0, 131072, 7, 0, 3072, 1, 128000, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 131072, 5, 0.001, 3072, 1, 128000, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0) // gate - with de-clicking ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 131072, 7, 0, 128000, 1, 3072, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001) // reverse percussive - exponential segments

instr 1
  gloop@global:k = chnget:k("loop")
  gPlayStop@global:k init 0                    // Play/stop
  gfreeze@global:k = 0                         // Freeze
  gfreeze = 1 - gfreeze
  gtranspose@global:k = 0                      // Transpose, -48 to 48
  goverlap@global:k init 100                   // Overlaps, 1 to 500
  ggrsize@global:k init 1600                   // Size, 1 to 40000
  ggrsizeOS@global:k init 0.5                  // Size offset, 0 to 5
  gshape@global:k init 1                       // Shape, 1 to 6: Hanning | Perc.1 | Perc.2 | Gate | Rev.Perc.1 | Rev.Perc.2
  gmode@global:k init 1                        // Mode, 1 to 3: Speed | Pointer | Region

  gspeed@global:k init 1                       // Speed, 0 to 5
  gptrOS@global:k init 0                       // Ptr offset, 0 to 1
  gport@global:k init 0.01                     // Portamento, 0 to 30
  porttime:k = linseg:k(0, 0.001, 1)
  ginskip@global:k init 0                      // Start in the file, 0 to 1
  glevel@global:k init 0.4                     // Level, 0 to 1
  gLoopStart@global:k init 0                   // Beginning
  gLoopLen@global:k init 0                     // Length
  gPchBndRng@global:k init 2                   // Pitch bend, 0 to 24

  // show or hide widgets
  change:k = changed(gmode)
  if (change == 1) then
  if gmode == 1 then

  endif
  if gmode == 2 then

  endif
  if gmode == 3 then

  endif
  endif

  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)           // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then                      // if a new file has been loaded...
  event "i", 99, 0, 0                          // call instrument to update sample storage function table
  endif

  trig:k = trigger(gPlayStop, 0.5, 0)
  schedkwhen trig, 0, 0, 2, 0, -1

  // mouse scrubbing
  gMOUSE_DOWN_RIGHT@global:k = chnget:k("MOUSE_DOWN_RIGHT") // Read in mouse left click status
  StartScrub:k = trigger(gMOUSE_DOWN_RIGHT, 0.5, 0)
  if gMOUSE_DOWN_RIGHT == 1 then
  gmode = 2
  if StartScrub == 1 then
  reinit RAMP_FUNC
  endif
RAMP_FUNC:
  rampup:k = linseg:k(0, 0.001, 1)
  rireturn
  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  MOUSE_X = (MOUSE_X - 5) / 825
  MOUSE_Y = portk(1 - ((MOUSE_Y - 5) / 175), rampup * 0.05) // SOME SMOOTHING OF DENSITY CHANGES VIA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
  // ;printk2 kMOUSE_Y
  gptr@global:k = limit:k(MOUSE_X, 0, 1)
  glevel = limit:k(MOUSE_Y^2, 0, 1)
  gtranspose = ((MOUSE_Y * 2) - 1) * gtranspose // , -gktranspose, gktranspose
  schedkwhen StartScrub, 0, 0, 2, 0, -1
  else
  ptr:k init 0.5                               // Pointer, 0 to 1
  gptr = portk(ptr, gport * porttime)

  endif

endin

instr 99                                       // load sound file
  gchans = filenchnls(gSfilepath)              // derive the number of channels (mono=1,stereo=2) in the sound file
  gFileLen = filelen(gSfilepath)               // derive the number of channels (mono=1,stereo=2) in the sound file
  gtableL@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, 0, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                                   // if no string has yet been loaded giReady will be zero

endin

instr 2                                        // triggered by 'play/stop' button
  if gPlayStop == 0 && gMOUSE_DOWN_RIGHT == 0 then
  turnoff
  endif
  if gReady=1 then                             // i.e. if a file has been loaded
  AttTim:i = 0.01                              // Attack time, 0 to 5
  RelTim:i = 0.05                              // Release time, 0.01 to 5
  if AttTim > 0 then                           // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0)  // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)               // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)                     // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                        // interpolate and create a-rate envelope

  porttime:k = linseg:k(0, 0.001, 0.02)        // portamento time function. (Rises quickly from zero to a held value.)

  speed:k = portk(gspeed, porttime)
  ptr:k = portk(gptr, porttime)

  transpose:k = portk(gtranspose, porttime * 3)

  trig:k = changed(gshape, goverlap, ggrsize, ggrsizeOS, gmode, ginskip)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:

  wfn:i = i(gshape) + gwfn1 - 1
  imode:i = i(gmode) - 1

  if imode == 0 then                           // timestretch mode
  PMode:i = 0                                  // pointer mode
  warp:k = 1 / (speed * gfreeze)
  beg:i = i(ginskip) * gFileLen
  scrubber:k init beg * sr
  scrubber += speed * ksmps * gfreeze
  elseif imode == 1 then                       // pointer mode
  PMode = 1                                    // pointer mode
  warp = gFileLen * ptr
  beg = 0
  ptrOS:k = random:k(0, (gFileLen - warp) * gptrOS)
  warp = warp + ptrOS
  scrubber = (warp + ptrOS) * sr
  else                                         // region mode
  PMode = 1                                    // sndwarp mode used in region mode will be pointer mode
  warp = random:k(gLoopStart / sr, (gLoopStart + gLoopLen) / sr)
  beg = 0
  scrubber = warp * sr
  endif

  pch:a = interp(semitone(transpose))
  level:k = portk(glevel / (i(goverlap)^0.25), porttime) // apply portamento smoothing to changes in level

  // ; note that:
  // ; 1. grain size offset is expressed as a factor of the grain size
  // ; 2. grain size offsets are *only* added, therefore compensation is made to the grain size so that the average grain size remains the same, regardless of the setting for grain size offset

  if gchans == 1 then                          // if mono...
  a1:a sndwarp level, warp, pch, gtableL, beg, i(ggrsize) - (i(ggrsize) * i(ggrsizeOS) * 0.5), i(ggrsize) * i(ggrsizeOS), i(goverlap), wfn, PMode
  outs (a1 * aenv) * 0.75, (a1 * aenv) * 0.75  // send mono audio to both outputs
  elseif gchans == 2 then                      // otherwise, if stereo...
  a1 sndwarp level, warp, pch, gtableL, beg, i(ggrsize) - (i(ggrsize) * i(ggrsizeOS) * 0.5), i(ggrsize) * i(ggrsizeOS), i(goverlap), wfn, PMode
  a2:a sndwarp level, warp, pch, gtableR, beg, i(ggrsize) - (i(ggrsize) * i(ggrsizeOS) * 0.5), i(ggrsize) * i(ggrsizeOS), i(goverlap), wfn, PMode
  outs (a1 * aenv) * 0.75, (a2 * aenv) * 0.75  // send stereo signal to outputs
  endif
  rireturn
  endif

  // print scrubber
  if (metro(10) == 1) then

  endif

endin

instr 3                                        // MIDI triggered instrument
  cps:i = cpsmidinn(p4)                        // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                         // read in midi velocity (as a value within the range 0 - 1)
  PchBnd:k = 0                                 // Read in pitch bend
  PchBnd *= gPchBndRng
  AttTim:i = 0.01                              // Attack time, 0 to 5
  RelTim:i = 0.05                              // Release time, 0.01 to 5
  MidiRef:i = 60                               // MidiRef, 0 to 127
  FrqRatio:i = cps / cpsmidinn(MidiRef)        // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

  if gReady=1 then                             // i.e. if a file has been loaded
  AttTim = 0.01                                // Attack time, 0 to 5
  RelTim = 0.05                                // Release time, 0.01 to 5
  if AttTim > 0 then                           // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0)  // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)               // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)                     // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                        // interpolate and create a-rate envelope

  porttime:k = linseg:k(0, 0.001, 0.05)        // portamento time function. (Rises quickly from zero to a held value.)

  speed:k = portk(gspeed, porttime)
  ptr:k = portk(gptr, porttime)
  PchBnd = portk(PchBnd, porttime)

  trig:k = changed(gshape, goverlap, ggrsize, ggrsizeOS, gmode, ginskip)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:

  wfn:i = i(gshape) + gwfn1 - 1
  imode:i = i(gmode) - 1

  if imode == 0 then                           // timestretch mode
  warp:k = 1 / (speed * gfreeze)
  beg:i = i(ginskip) * gFileLen
  scrubber:k init beg * sr
  scrubber += speed * ksmps * gfreeze
  elseif imode == 1 then                       // pointer mode
  warp = gFileLen * ptr
  ptrOS:k = random:k(0, (gFileLen - warp) * gptrOS)
  warp = warp + ptrOS
  beg = 0
  scrubber = (warp + ptrOS) * sr
  else                                         // region mode
  imode = 1                                    // sndwarp mode used in region mode will be pointer mode
  warp = random:k(gLoopStart / sr, (gLoopStart + gLoopLen) / sr)
  beg = 0
  scrubber = warp * sr
  endif

  level:k = portk(glevel / (i(goverlap)^0.25), porttime) // apply portamento smoothing to changes in level

  if gchans == 1 then                          // if mono...
  a1:a sndwarp level * amp, warp, a(FrqRatio * semitone:k(PchBnd)), gtableL, beg, i(ggrsize) - (i(ggrsize) * i(ggrsizeOS) * 0.5), i(ggrsize) * i(ggrsizeOS), i(goverlap), wfn, imode
  outs (a1 * aenv) * 0.75, (a1 * aenv) * 0.75  // send mono audio to both outputs
  elseif gchans == 2 then                      // otherwise, if stereo...
  a1 sndwarp level * amp, warp, a(FrqRatio * semitone:k(PchBnd)), gtableL, beg, i(ggrsize) - (i(ggrsize) * i(ggrsizeOS) * 0.5), i(ggrsize) * i(ggrsizeOS), i(goverlap), wfn, imode
  a2:a sndwarp level * amp, warp, a(FrqRatio * semitone:k(PchBnd)), gtableR, beg, i(ggrsize) - (i(ggrsize) * i(ggrsizeOS) * 0.5), i(ggrsize) * i(ggrsizeOS), i(goverlap), wfn, imode
  outs (a1 * aenv) * 0.75, (a2 * aenv) * 0.75  // send stereo signal to outputs
  endif
  rireturn
  endif

  iactive:i = active:i(p1)
  if iactive == 1 then
  if imode == 0 then                           // timestretch mode
  scrubber init 0
  scrubber += speed * ksmps * gfreeze
  else                                         // pointer mode
  ptrOS = random:k(0, (gFileLen - warp) * gptrOS)
  warp = warp + ptrOS
  scrubber = (warp + ptrOS) * sr
  endif

  // print scrubber
  if (metro(10) == 1) then

  endif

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
