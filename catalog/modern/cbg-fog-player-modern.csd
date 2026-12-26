<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-fog-player-modern.csd: Granular Player with FOG
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gchans@global:i = 0
gReady@global:i = 0
gSfilepath@global:S = "808loop.wav"

gTriangle@global:i = ftgen(0, 0, 4097, 20, 3)

// cure used to form attack and decay portions of each grain
// num | init_time | size | gen_routine |  PARTIAL_NUMBER_1 | STRENGTH_1 | PHASE_1 | DC_OFFSET_1
gattdec@global:i = ftgen(0, 0, 524288, 19, 0.5, 0.5, 270, 0.5) // i.e. a rising sigmoid

opcode NextPowerOf2i(Inval:i):i
  icount:i = 1
LOOP:
  if 2^icount > Inval then
  goto DONE
  else
  icount = icount + 1
  goto LOOP
  endif
DONE:
  xout 2^icount
endop

opcode FileNameFromPath, S, S              // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                               // Read in the file path string
  cnt:i = strlen(Ssrc)                     // Get the length of the file path string
LOOP:                                      // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)               // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE                // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP                  // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                    // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1)      // Create a new string of just the file name
  xout Sname                               // Send it back to the caller instrument
endop

opcode ParallelWidgets(SStr1:S, SStr2:S):k
  k1:k = chnget:k(SStr1)
  k2:k = chnget:k(SStr2)
  if changed:k(k1) == 1 then
  chnset k1, SStr2
  elseif changed:k(k2) == 1 then
  chnset k2, SStr1
  endif
  xout k1
endop

instr 1
  kRampUp:k = linseg:k(0, 0.001, 1)
  gport@global:k init 0.01                 // Voice 2: Portamento, 0 to 30
  gloop@global:k = chnget:k("loop")
  gPlayStop@global:k init 0                // Voice 2: Play/stop
  gPhsMode@global:k init 2                 // Voice 2: Ptr mode, 1 to 2: Manual | Speed

  glevel@global:k = 0.7                    // Control level, 0 to 3
  glevel = port(glevel, 0.05)
  gpch@global:k = 1                        // Voice 2: Transpose, -2 to 2
  gpch = portk(gpch, kRampUp * 1)          // 0.1
  gspd@global:k init 1                     // Voice 2: Speed, -2 to 2
  gfreeze@global:k init 0                  // Voice 2: Freeze
  grange@global:k init 1                   // Voice 2: Range, 0.01 to 1
  gshape@global:k init 1                   // Voice 2: Shape, 1 to 3: phasor | tri. | sine
  gTransMode@global:k init 1               // Voice 2: Transposition mode, 1 to 2: Grain by Grain | Continuous

  gOctDiv@global:k init 0                  // Voice 2: Octave division, 0 to 8
  gband@global:k init 3                    // Grain envelope: Bandwidth, 0 to 100
  gris@global:k init 0.01                  // Grain envelope: Rise, 0.001 to 0.2
  gdec@global:k init 0.01                  // Grain envelope: Decay, 0.001 to 0.2
  gdur@global:k init 0.2                   // Grain envelope: Duration, 0.01 to 2
  gfmd@global:k init 0                     // Randomize: Transposition modulation, 0 to 1
  gpmd@global:k init 0.0055                // Randomize: Ptr modulation, 0 to 1
  gDensRnd@global:k init 0                 // Randomize: Density modulation, 0 to 2
  gAmpRnd@global:k init 0                  // Randomize: Amplitude modulation, 0 to 1
  gDensLFODep@global:k init 0              // LFO: Density, -2 to 2
  gAmpLFODep@global:k init 0               // LFO: Amplitude, -1 to 1
  gLFORte@global:k init 0.1                // LFO: Rate, 0.01 to 8
  gDualOnOff@global:k init 0               // Voice 2: On
  gDensRatio@global:k = ParallelWidgets("DensRatio", "DensRatioN")
  gPtrDiff@global:k = ParallelWidgets("PtrDiff", "PtrDiffN")
  gTransDiff@global:k = ParallelWidgets("TransDiff", "TransDiffN")
  gPtrDiff = port(gPtrDiff, 0.1)
  gDelay@global:k = 0                      // Voice 2: Delay, 0 to 1
  gDelay = port(gDelay, 0.1)

  if changed(gPhsMode) == 1 then
  if gPhsMode == 1 then

  elseif gPhsMode == 2 then

  endif
  endif

  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)       // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then                  // if a new file has been loaded...
  event "i", 99, 0, 0                      // call instrument to update sample storage function table
  endif

  // start/stop sounding instrument
  trig:k = trigger(gPlayStop, 0.5, 0)
  schedkwhen trig, 0, 0, 2, 0, -1

  // mouse scrubbing
  gMOUSE_DOWN_RIGHT@global:k = chnget:k("MOUSE_DOWN_RIGHT") // Read in mouse left click status
  StartScrub:k = trigger(gMOUSE_DOWN_RIGHT, 0.5, 0)
  if gMOUSE_DOWN_RIGHT == 1 then
  if StartScrub == 1 then
  reinit RAMP_FUNC
  endif
RAMP_FUNC:
  krampup:k = linseg:k(0, 0.001, 1)
  rireturn
  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_X = portk(MOUSE_X, gport * kRampUp)
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  MOUSE_X = (MOUSE_X - 5) / 1120
  MOUSE_Y = portk(1 - ((MOUSE_Y - 5) / 175), krampup * 0.05) // SOME SMOOTHING OF DENSITY CHANGES IA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
  gphs@global:k = limit:k(MOUSE_X, 0, 1)
  gdens@global:k = limit:k(((MOUSE_Y^3) * 502) - 2, 0, 500)
  schedkwhen StartScrub, 0, 0, 2, 0, -1
  else
  gphs = 0                                 // Voice 2: Manual, 0 to 1
  gphs = portk(gphs, gport * kRampUp)
  gdens init 50                            // Voice 2: Density, 1 to 500
  endif

  // Record
  RecOut:k init 0                          // Voice 2: REC
  if changed:k(RecOut) == 1 then
  if RecOut == 1 then
  event "i", 1000, 0, -1
  else
  turnoff2 1000, 0, 1
  endif
  endif

endin

instr 99                                   // load sound file
  gchans = filenchnls(gSfilepath)          // derie the number of channels (mono=1,stereo=2) in the sound file
  iFtlen:i = NextPowerOf2i(filelen:i(gSfilepath) * sr)
  gtableL@global:i = ftgen(1, 0, iFtlen, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, iFtlen, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                               // if no string has yet been loaded giReady will be zero

  // write file name to gui
  Sname:S = FileNameFromPath(gSfilepath)   // Call UDO to extract file name from the full path

endin

instr 2                                    // triggered by 'play/stop' button
  if gPlayStop == 0 && gMOUSE_DOWN_RIGHT == 0 then
  turnoff
  endif
  if gReady=1 then                         // i.e. if a file has been loaded

  // enelope
  AttTim:i = 0                             // Envelope: Attack, 0 to 5
  RelTim:i = 0.05                          // Envelope: Release, 0.01 to 5
  if AttTim > 0 then                       // is amplitude enelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude enelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)           // create an amplitude enelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)                 // remap amplitude value with a more natural cure
  aenv:a = interp(kenv)                    // interpolate and create a-rate enelope

  porttime:k = linseg:k(0, 0.001, 0.05)    // portamento time function. (Rises quickly from zero to a held value.)

  kSwitch:k = changed(gTransMode)
  if kSwitch == 1 then                     // if i-rate ariable change trigger is '1'...
  reinit START                             // begin a reinitialisation pass from label 'start'
  endif
START:

  PmdRnd:k = unirand:k(gpmd)

  if gPhsMode == 1 || gMOUSE_DOWN_RIGHT == 1 then
  kptr:k = portk(gphs + PmdRnd, porttime)  // portamento is applied to smooth value changes ia the fltk sliders
  kptr = mirror:k(kptr, 0, 1)
  kptr = kptr * (nsamp(1) / ftlen(1))
  aptr:a = interp(kptr)                    // A NEW A-RATE ARIABLE (aptr) IS CREATED BASE ON kptr
  else
  if gshape == 1 then
  kptr = phasor:k((gspd * sr * (1 - gfreeze)) / (nsamp(1) * grange))
  elseif gshape == 2 then
  kptr = oscili:k(1, (gspd * sr * (1 - gfreeze)) / (nsamp(1) * grange), gTriangle)
  elseif gshape == 3 then
  kptr = oscili:k(0.5, (gspd * sr * (1 - gfreeze)) / (nsamp(1) * grange))
  kptr += 0.5
  endif
  kptr = kptr * (nsamp(1) / ftlen(1)) * grange
  kptr += (gphs + PmdRnd) * (nsamp(1) / ftlen(1))
  kptr = mirror:k(kptr, 0, nsamp(1) / ftlen(1))
  endif
  aptr = interp(kptr)

  NumOverLaps:i = 2000
  totdur:i = 3600

  PchRnd:k = bexprnd:k(gfmd)               // random pitch
  pch:k = gpch * octave(PchRnd)

  RndTrig:k init 1
  // kdens        init    30                    ; set to initial widget value
  DensRnd:k = bexprnd:k(gDensRnd)          // randomh -gkDensRnd, gkDensRnd, kdens
  dens:k = gdens * octave(DensRnd)
  RndTrig = metro(dens)

  // amplitude random modulation
  AmpRnd:k = random:k(0, gAmpRnd)
  level:k = glevel - sqrt(AmpRnd)

  // LFO
  DensLFO:k = poscil:k(gDensLFODep, gLFORte)
  dens = dens * octave(DensLFO)
  AmpLFO:k = poscil:k(gAmpLFODep * 0.5, gLFORte)
  level *= 1 - ((AmpLFO + (abs(gAmpLFODep) * 0.5))^2)

  if gchans == 1 then                      // if mono...
  a1:a = fog(level, dens, pch, aptr, gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDualOnOff == 1 then
  a1b:a = fog(level, dens * gDensRatio, pch * octave(gTransDiff), aptr + (gPtrDiff * nsamp(1) / ftlen(1)), gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / gdens, 1000)
  endif
  a1 += a1b
  endif
  outs (a1 * aenv) * 2.3, (a1 * aenv) * 2.3 // send mono audio to both outputs
  elseif gchans == 2 then                  // otherwise, if stereo...
  a1 = fog(level, dens, pch, aptr, gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  a2:a = fog(level, dens, pch, aptr, gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 2, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDualOnOff == 1 then
  a1b = fog(level, dens * gDensRatio, pch * octave(gTransDiff), aptr + (gPtrDiff * nsamp(1) / ftlen(1)), gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  a2b:a = fog(level, dens * gDensRatio, pch * octave(gTransDiff), aptr + (gPtrDiff * nsamp(1) / ftlen(1)), gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 2, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / gdens, 1000)
  a2b = vdelay(a2b, (gDelay * 1000) / gdens, 1000)
  endif
  a1 += a1b
  a2 += a2b
  endif
  outs (a1 * aenv) * 2.3, (a2 * aenv) * 2.3 // send stereo signal to outputs
  endif
  rireturn

  endif
endin

instr 3
  cps:i = cpsmidinn(p4)                    // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                     // read in midi elocity (as a value within the range 0 - 1)
  Bend:k init 0
  AttTim:i = 0                             // Envelope: Attack, 0 to 5
  RelTim:i = 0.05                          // Envelope: Release, 0.01 to 5
  MidiRef:i = 60                           // MidiRef, 0 to 127
  FrqRatio:i = cps / cpsmidinn(MidiRef)    // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

  if gReady=1 then                         // i.e. if a file has been loaded
  AttTim = 0                               // Envelope: Attack, 0 to 5
  RelTim = 0.05                            // Envelope: Release, 0.01 to 5
  if AttTim > 0 then                       // is amplitude enelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude enelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)           // create an amplitude enelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)                 // remap amplitude value with a more natural cure
  aenv:a = interp(kenv)                    // interpolate and create a-rate enelope

  porttime:k = linseg:k(0, 0.001, 0.05)    // portamento time function. (Rises quickly from zero to a held value.)

  Bend = portk(Bend, porttime)

  kSwitch:k = changed(gTransMode)
  if kSwitch == 1 then                     // if i-rate ariable change trigger is '1'...
  reinit START                             // begin a reinitialisation pass from label 'start'
  endif
START:

  PmdRnd:k = unirand:k(gpmd)

  if gPhsMode == 1 then
  kptr:k = portk(gphs + PmdRnd, porttime)  // portamento is applied to smooth value changes ia the fltk sliders
  kptr = mirror:k(kptr, 0, 1)
  kptr = kptr * (nsamp(1) / ftlen(1))
  aptr:a = interp(kptr)                    // A NEW A-RATE ARIABLE (aptr) IS CREATED BASE ON kptr
  else
  if gshape == 1 then
  kptr = phasor:k((gspd * sr * (1 - gfreeze)) / (nsamp(1) * grange))
  elseif gshape == 2 then
  kptr = oscili:k(1, (gspd * sr * (1 - gfreeze)) / (nsamp(1) * grange), gTriangle)
  elseif gshape == 3 then
  kptr = oscili:k(0.5, (gspd * sr * (1 - gfreeze)) / (nsamp(1) * grange))
  kptr += 0.5
  endif
  kptr = kptr * (nsamp(1) / ftlen(1)) * grange
  kptr += (gphs + PmdRnd) * (nsamp(1) / ftlen(1))
  kptr = mirror:k(kptr, 0, nsamp(1) / ftlen(1))
  endif
  aptr = interp(kptr)

  NumOverLaps:i = 2000
  totdur:i = 3600

  PchRnd:k = bexprnd:k(gfmd)               // random pitch
  pch:k = FrqRatio * octave(PchRnd)
  glevel *= amp

  RndTrig:k init 1
  DensRnd:k = bexprnd:k(gDensRnd)
  dens:k = gdens * octave(DensRnd)
  RndTrig = metro(dens)

  // amplitude random modulation
  AmpRnd:k = random:k(0, gAmpRnd)
  level:k = glevel - sqrt(AmpRnd)

  // LFO
  DensLFO:k = poscil:k(gDensLFODep, gLFORte)
  dens = gdens * octave(DensLFO)
  AmpLFO:k = poscil:k(gAmpLFODep * 0.5, gLFORte)
  level *= 1 - ((AmpLFO + (abs(gAmpLFODep) * 0.5))^2)

  if gchans == 1 then                      // if mono...
  a1:a = fog(level, dens, pch * semitone(Bend), aptr, gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDualOnOff == 1 then
  a1b:a = fog(level, dens * gDensRatio, pch * octave(gTransDiff) * semitone(Bend), aptr + (gPtrDiff * nsamp(1) / ftlen(1)), gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / gdens, 1000)
  endif
  a1 += a1b
  endif
  outs (a1 * aenv) * 2.3, (a1 * aenv) * 2.3 // send mono audio to both outputs
  elseif gchans == 2 then                  // otherwise, if stereo...
  a1 = fog(level, dens, pch * semitone(Bend), aptr, gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  a2:a = fog(level, dens, pch * semitone(Bend), aptr, gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 2, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDualOnOff == 1 then
  a1b = fog(level, dens * gDensRatio, pch * octave(gTransDiff) * semitone(Bend), aptr + (gPtrDiff * nsamp(1) / ftlen(1)), gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 1, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  a2b:a = fog(level, dens * gDensRatio, pch * octave(gTransDiff) * semitone(Bend), aptr + (gPtrDiff * nsamp(1) / ftlen(1)), gOctDiv, gband, gris, gdur, gdec, NumOverLaps, 2, gattdec, totdur, 0, i(gTransMode) - 1, 1)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / gdens, 1000)
  a2b = vdelay(a2b, (gDelay * 1000) / gdens, 1000)
  endif
  a1 += a1b
  a2 += a2b
  endif
  outs (a1 * aenv) * 2.3, (a2 * aenv) * 2.3 // send stereo signal to outputs
  endif
  rireturn

  endif

endin

// record
instr 1000
  a1:a, a2:a monitor

  len:i = strlen(gSfilepath)               // Derive string length.
  SOutputName:S = strsub(gSfilepath, 0, len - 4) // Remove ".wav"
  SOutputName = strcat(SOutputName, "_Fog_") // Add suffix
  iDate:i = date:i()
  SDate:S = sprintf("%i", iDate)
  SOutputName = strcat(SOutputName, SDate) // Add date
  SOutputName = strcat(SOutputName, ".wav") // Add extension
  fout SOutputName, 8, a1, a2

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
