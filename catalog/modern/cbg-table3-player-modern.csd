<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-table3-player-modern.csd: Table Player with Moving Loop Points
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gchans@global:i = 0
gFileLen@global:i = 0
gReady@global:i = 0
gSfilepath@global:S = "808loop.wav"
gTabLen@global:k init 2
gtri@global:i = ftgen(0, 0, 131072, 7, 0, 131072 / 2, 1, 131072 / 2, 0)
gEditMode@global:k init 2                    // 1 = CAD 2 = sliders

opcode FileNameFromPath, S, S                // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                                 // Read in the file path string
  cnt:i = strlen(Ssrc)                       // Get the length of the file path string
LOOP:                                        // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)                 // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE                  // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP                    // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                      // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1)        // Create a new string of just the file name
  xout Sname                                 // Send it back to the caller instrument
endop

instr 1                                      // Read in widgets

  gloop@global:k = chnget:k("loop")

  gLoopStart@global:k init 0                 // Beginning
  gLoopLen@global:k init 0                   // Length

  gLoopStart2@global:k init 0                // Start, 0 to 1
  gLoopEnd2@global:k init 1                  // End, 0 to 1
  gPortamento@global:k init 0.01             // Portamento, 0 to 0.1

  gMOUSE_DOWN_LEFT@global:k = chnget:k("MOUSE_DOWN_LEFT")
  gMOUSE_DOWN_RIGHT@global:k = chnget:k("MOUSE_DOWN_RIGHT") // Read in mouse left click status

  if changed(gLoopStart, gLoopLen) == 1 then
  gEditMode = 1                              // Click-and-drag
  elseif changed(gLoopStart2, gLoopEnd2) == 1 || gMOUSE_DOWN_RIGHT == 1 then
  gEditMode = 2                              // sliders
  endif

  gPlayStop@global:k init 0                  // Play/stop
  gtranspose@global:k = 0                    // Transpose, -24 to 24
  gspeed@global:k init 1                     // Speed, 0 to 4
  gPchBndRng@global:k init 2                 // Pitch bend, 0 to 24
  glevel@global:k init 1                     // Level, 0 to 3
  gmode@global:k init 1                      // Mode, 1 to 3: Forward | Backward | Fwd./Bwd.

  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)         // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then                    // if a new file has been loaded...
  event "i", 99, 0, 0                        // call instrument to update sample storage function table
  endif

  trig:k = trigger(gPlayStop, 0.5, 0)        // if play button changes to 'play', generate a trigger
  schedkwhen trig, 0, 0, 2, 0, -1            // start instr 2 playing a held note

  trig1:k = changed(gtranspose)              // if 'transpose' button is changed generate a '1' trigger
  trig2:k = changed(gspeed)                  // if 'speed' button is changed generate a '1' trigger

  if trig1 == 1 then                         // if transpose control has been changed...
  chnset semitone(gtranspose), "speed"       // set speed according to transpose value
  elseif trig2 == 1 then                     // if speed control has been changed...
  chnset log2(abs(gspeed)) * 12, "transpose" // set transpose control according to speed value
  endif

  // mouse scrubbing
  StartScrub:k = trigger(gMOUSE_DOWN_RIGHT, 0.5, 0)
  if gMOUSE_DOWN_RIGHT == 1 then
  if StartScrub == 1 then
  reinit RAMP_FUNC
  endif
RAMP_FUNC:
  rampup:k = linseg:k(0, 0.001, 1)
  rireturn
  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  MOUSE_X = (MOUSE_X - 5) / 730
  MOUSE_Y = portk(1 - ((MOUSE_Y - 5) / 175), rampup * 0.05) // SOME SMOOTHING OF DENSITY CHANGES VIA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
  gLoopStart2 = limit:k(MOUSE_X, 0, 1)
  gLoopEnd2 = limit:k(((MOUSE_Y^2) * (1 - MOUSE_X)) + MOUSE_X, 0, 1)
  gtranspose = ((MOUSE_Y * 2) - 1) * gtranspose // , -gktranspose, gktranspose
  schedkwhen StartScrub, 0, 0, 2, 0, -1
  else
  gptr@global:k = chnget:k("ptr")

  endif

endin

instr 99                                     // load sound file
  gchans = filenchnls(gSfilepath)            // derive the number of channels (mono=1,stereo=2) in the sound file
  gtableL@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 1)
  gFileSamps@global:i = nsamp(gtableL)       // derive the file duration in samples
  gFileLen = filelen(gSfilepath)             // derive the file duration in seconds
  gTabLen init ftlen(gtableL)                // table length in sample frames
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, 0, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                                 // if no string has yet been loaded giReady will be zero

  // write file name to gui
  Sname:S = FileNameFromPath(gSfilepath)     // Call UDO to extract file name from the full path

endin

instr 2                                      // Sample triggered by 'play/stop' button
  if gPlayStop == 0 && gMOUSE_DOWN_RIGHT == 0 then
  turnoff
  endif

  if gReady=1 then                           // i.e. if a file has been loaded

  AttTim:i = 0.01                            // Attack time, 0 to 5
  RelTim:i = 0.05                            // Release time, 0.01 to 5
  if AttTim > 0 then                         // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)             // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)                   // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                      // interpolate and create a-rate envelope
  porttime:k = linseg:k(0, 0.001, 1)         // portamento time function. (Rises quickly from zero to a held value.)
  speed:k = portk(gspeed, porttime * gPortamento) // apply portamento smoothing to changes in speed
  level:k = portk(glevel, porttime * 0.1)    // apply portamento smoothing to changes

  if gEditMode == 1 then                     // click and drag edit mode
  gLoopLen = limit:k(gLoopLen, 1, gFileSamps) // prevent loop lengths of zero
  krate:k = (speed * sr) / gLoopLen
  arate:a = interp(krate)
  if gmode == 1 then
  aphasor:a = phasor:a(arate)
  elseif gmode == 2 then
  aphasor = phasor:a(-arate)
  else
  aphasor = poscil:a(1, -arate * 0.5, gtri)
  endif
  rireturn
  aLoopStart:a = interp(gLoopStart)
  aLoopEnd:a = interp(gLoopLen)
  aphasor = (aphasor * aLoopEnd) + aLoopStart
  if gchans == 1 then                        // if mono...
  a1:a = table3:a(aphasor, gtableL)
  outs a1 * aenv * level, a1 * aenv * level  // send mono audio to both outputs
  elseif gchans == 2 then                    // otherwise, if stereo...
  a1 = table3:a(aphasor, gtableL)
  a2:a = table3:a(aphasor, gtableR)
  outs a1 * aenv * level, a2 * aenv * level  // send stereo signal to outputs
  endif

  elseif gEditMode == 2 then                 // sliders edit mode
  kLoopStart:k = portk(gLoopStart2, porttime * gPortamento)
  kLoopEnd:k = portk(gLoopEnd2, porttime * gPortamento)
  kLoopEnd = (kLoopEnd=kLoopStart ? kLoopEnd + 0.001 : kLoopEnd)

  kLoopLen:k = abs(kLoopEnd - kLoopStart)
  dir:k = (kLoopEnd > kLoopStart ? 1 : -1)

  krate = divz:k(speed, kLoopLen * gFileLen, 1)
  arate = interp(krate)
  if gmode == 1 then                         // fwd
  aphasor = phasor:a(arate * dir)
  elseif gmode == 2 then                     // bwd
  aphasor = phasor:a(-arate * dir)
  else                                       // fwd-bwd
  aphasor = poscil:a(1, -arate * 0.5 * dir, gtri)
  endif
  // aphasor     phasor    arate*kdir
  kLoopStart = min:k(kLoopStart, kLoopEnd)
  aLoopStart = interp(kLoopStart)
  aLoopLen:a = interp(kLoopLen)
  aphasor = (aphasor * aLoopLen) + aLoopStart

  if gchans == 1 then                        // if mono...
  a1 = table3:a(aphasor, gtableL, 1)
  outs a1 * aenv * level, a1 * aenv * level  // send mono audio to both outputs
  elseif gchans == 2 then                    // otherwise, if stereo...
  a1 = table3:a(aphasor, gtableL, 1)
  a2 = table3:a(aphasor, gtableR, 1)
  outs a1 * aenv * level, a2 * aenv * level  // send stereo signal to outputs
  endif

  endif

  endif

  // print scrubber
  if (metro(20) == 1) then
  scrubber:k = downsamp(aphasor)

  endif

endin

instr 3                                      // sample triggered by midi note
  porttime:k = linseg:k(0, 0.001, 0.05)      // portamento time function. (Rises quickly from zero to a held value.)
  cps:i = cpsmidinn(p4)                      // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                       // read in midi velocity (as a value within the range 0 - 1)
  MidiRef:i = 60                             // MidiRef, 0 to 127
  PchBnd:k = 0                               // Read in pitch bend
  PchBnd *= gPchBndRng
  PchBnd = portk(PchBnd, porttime)

  if gReady=1 then                           // i.e. if a file has been loaded
  AttTim:i = 0.01                            // Attack time, 0 to 5
  RelTim:i = 0.05                            // Release time, 0.01 to 5
  if AttTim > 0 then                         // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)             // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)                   // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                      // interpolate and create a-rate envelope
  speed:i = cps / cpsmidinn(MidiRef)         // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)
  level:k = portk(glevel, porttime)          // apply portamento smoothing to changes in level

  if gEditMode == 1 then                     // click and drag edit mode
  gLoopLen = limit:k(gLoopLen, 1, gFileSamps) // prevent loop lengths of zero
  krate:k = speed * sr / gLoopLen
  arate:a = interp(krate)
  if gmode == 1 then
  aphasor:a = phasor:a(arate)
  elseif gmode == 2 then
  aphasor = phasor:a(-arate)
  else
  aphasor = poscil:a(1, -arate * 0.5, gtri)
  endif
  aLoopStart:a = interp(gLoopStart)
  aLoopEnd:a = interp(gLoopLen)
  aphasor = (aphasor * aLoopEnd) + aLoopStart
  if gchans == 1 then                        // if mono...
  a1:a = table3:a(aphasor, gtableL)
  outs a1 * aenv * level * amp * (1 - gMOUSE_DOWN_LEFT), a1 * aenv * level * amp * (1 - gMOUSE_DOWN_LEFT) // send mono audio to both outputs
  elseif gchans == 2 then                    // otherwise, if stereo...
  a1 = table3:a(aphasor, gtableL)
  a2:a = table3:a(aphasor, gtableR)
  outs a1 * aenv * level * amp * (1 - gMOUSE_DOWN_LEFT), a2 * aenv * level * amp * (1 - gMOUSE_DOWN_LEFT) // send stereo signal to outputs
  endif

  elseif gEditMode == 2 then                 // sliders edit mode
  kLoopStart:k = portk(gLoopStart2, porttime)
  kLoopEnd:k = portk(gLoopEnd2, porttime)
  kLoopEnd = (kLoopEnd=kLoopStart ? kLoopEnd + 0.001 : kLoopEnd)
  kLoopLen:k = abs(kLoopEnd - kLoopStart)
  dir:k = (kLoopEnd > kLoopStart ? 1 : -1)
  krate = divz:k(speed, kLoopLen * gFileLen, 1)
  arate = interp(krate)
  if gmode == 1 then                         // fwd
  aphasor = phasor:a(arate * dir)
  elseif gmode == 2 then                     // bwd
  aphasor = phasor:a(-arate * dir)
  else                                       // fwd-bwd
  aphasor = poscil:a(1, -arate * 0.5 * dir, gtri)
  endif
  kLoopStart = min:k(kLoopStart, kLoopEnd)
  aLoopStart = interp(kLoopStart)
  aLoopLen:a = interp(kLoopLen)
  aphasor = (aphasor * aLoopLen) + aLoopStart

  if gchans == 1 then                        // if mono...
  a1 = table3:a(aphasor, gtableL, 1)
  outs a1 * aenv * level * amp, a1 * aenv * level * amp // send mono audio to both outputs
  elseif gchans == 2 then                    // otherwise, if stereo...
  a1 = table3:a(aphasor, gtableL, 1)
  a2 = table3:a(aphasor, gtableR, 1)
  outs a1 * aenv * level * amp, a2 * aenv * level * amp // send stereo signal to outputs
  endif
  endif
  endif

  if active(p1) == 1 then                    // only print scrubber for first note
  if (metro(20) == 1) then
  scrubber:k = downsamp(aphasor)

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
