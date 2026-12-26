<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-mincer-player-modern.csd: Scrubbing a Recording with Mincer
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gchans@global:i = 0
gReady@global:i = 0                   // flag to indicate function table readiness

giFFTSizes@global:i[] = array(32768, 16384, 8192, 4096, 2048, 1024, 512, 256, 128, 64, 32, 16, 8, 4) // an array is used to store FFT window sizes
gTriangle@global:i = ftgen(0, 0, 4097, 7, 0, 2048, 1, 2048, 0)
gRectSine@global:i = ftgen(0, 0, 4097, 19, 1, 0.5, 0, 1)
gSfilepath@global:S = "808loop.wav"
gFileLen@global:k init 0

opcode FileNameFromPath, S, S         // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                          // Read in the file path string
  cnt:i = strlen(Ssrc)                // Get the length of the file path string
LOOP:                                 // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)          // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE           // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP             // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                               // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1) // Create a new string of just the file name
  xout Sname                          // Send it back to the caller instrument
endop

opcode mincerStack, a, akkikikkip
  pointer:a, level:k, transpose:k, itable:i, lock:k, FFTsize:i, StackIntvl:k, porttime:k, Stack:i, iCount:i xin
  StackIntvlL:k = portk(StackIntvl, randomi:k(porttime * 0.5, porttime * 2, 1, 1), i(StackIntvl))
  a1:a = mincer:a(pointer, level, transpose * semitone((iCount - 1) * StackIntvlL), itable, lock, FFTsize, Stack)
  Mix:a = a(0)
  if iCount < Stack then
  Mix = mincerStack(pointer, level, transpose, itable, lock, FFTsize, StackIntvl, porttime, Stack, iCount + 1)
  endif
  xout a1 + Mix
endop

instr 1                               // always on
  // portamento time function
  gporttimeW@global:k init 0.05       // Portamento time, 0 to 20
  rampup:k = linseg:k(0, 0.001, 1)
  porttime:k = rampup * gporttimeW

  // show hide interval mode (semitones or ratio) widgets
  IntervalMode:k init 1               // Interval mode, 1 to 2: Semitone | Ratio
  if changed(IntervalMode) == 1 then  // semitones mode
  if IntervalMode == 1 then

  else                                // ratio mode

  endif
  endif
  // define transposition ratio based on interval mode choice
  if IntervalMode == 1 then           // semitones mode
  Semitones:k = 0                     // Semitones, -48 to 48
  Semitones = portk(Semitones, porttime)
  gtranspose@global:k = semitone(Semitones)
  else                                // ratio mode
  Numerator:k init 3                  // Ratio: Numerator, 1 to 99
  Denominator:k init 2                // Ratio: Denominator, 1 to 99
  gRatio@global:k = Numerator / Denominator
  gtranspose = portk(gRatio, porttime)
  endif

  gkr1@global:k init 0                // R1
  gkr2@global:k init 1                // Mouse scrubber
  gkr3@global:k init 0                // Loop region
  gmode@global:k = (gkr1) + (gkr2 * 2) + (gkr3 * 3)
  gloop@global:k = chnget:k("loop")
  gMIDI@global:k init 0               // MIDI
  glock@global:k init 0               // Lock
  gfreeze@global:k = chnget:k("freeze")
  gfreeze = 1 - gfreeze
  glevel@global:k = 1                 // Output level, 0 to 1
  gFFTSize@global:k init 5            // FFT size, 1 to 14: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32 | 16 | 8 | 4
  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)  // if a new file is loaded generate a trigger
  gLoopStart@global:k init 0          // Beginning
  gLoopLen@global:k init 0            // Length
  // printks  "%f\t   %f\n",1,gkLoopStart,gkLoopLen

  // gkLoopLen   limit     gkLoopLen,1,gkFileLen
  gLoopMode@global:k init 1           // Loop region: Shape, 1 to 4: Forward | Backward | Triangle | Sine
  gSpeed@global:k = 1                 // Loop region: Speed, -2 to 2
  if 0 == 1 then
  gSpeed *= 10
  endif
  gModRange@global:k init 0           // Loop region: Modulation range, 0 to 2
  if gModRange > 0 then
  gRate1@global:k init 1              // Loop region: Rate 1, 0 to 30
  gRate2@global:k init 2              // Loop region: Rate 2, 0 to 30
  Mod:k = jspline:k(gModRange, gRate1, gRate2)
  Speed2:k = gSpeed + Mod
  gSpeed = Speed2
  endif
  gPtrModRange@global:k init 0        // Pointer modulation: Modulation range, 0 to 1
  gPtrRate1@global:k init 1           // Pointer modulation: Rate 1, 0 to 500
  gPtrRate2@global:k init 2           // Pointer modulation: Rate 2, 0 to 500
  gStack@global:k init 1              // Stack, 1 to 30
  gStackIntvl@global:k init 1         // Interval, -12 to 12

  gMOUSE_DOWN_RIGHT@global:k = chnget:k("MOUSE_DOWN_RIGHT") // Read in mouse right click status
  StartScrub:k = trigger(gMOUSE_DOWN_RIGHT, 0.5, 0) // generate a momentary trigger whenver right mouse button is clicked

  if gMOUSE_DOWN_RIGHT == 1 && gmode == 2 then
  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  if StartScrub == 1 then             // prevent initial portamento when a new note is started using right click
  reinit RAMP_FUNC
  endif
RAMP_FUNC:
  rampup = linseg:k(0, 0.001, 1)
  rireturn
  MOUSE_X = portk((MOUSE_X - 5) / 990, porttime) // Mouse X to pointer position
  MOUSE_Y = limit:k(((MOUSE_Y - 5) / 150), 0, 1) // Mouse Y transposition
  gpointer@global:a = interp(MOUSE_X)
  Semitones = 0                       // Semitones, -48 to 48
  gtranspose = portk(((MOUSE_Y * 2) - 1) * Semitones, porttime) // Transposition is scaled using transposition value derived either from 'Semitone' slider or 'Ratio' nslideres
  gtranspose = semitone(gtranspose)
  glevel = portk(MOUSE_Y * glevel + (1 - glevel), porttime * rampup)
  schedkwhen StartScrub, 0, 0, 2, 0, -1
  else
  pointer:k = 0.1                     // Pointer, 0 to 1
  pointer = portk(pointer, porttime)
  gpointer = interp(pointer)
  endif

  if NewFileTrg == 1 then             // if a new file has been loaded...
  event "i", 99, 0, 0                 // call instrument to update sample storage function table
  endif

  if changed(gmode + gMIDI) == 1 then
  if gmode == 1 || gmode == 3 && gMIDI == 0 then
  event "i", 2, 0, -1
  endif
  endif
endin

instr 99                              // load sound file
  gchans = filenchnls(gSfilepath)     // derive the number of channels (mono=1,stereo=2) in the sound file
  gtableL@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, 0, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                          // if no string has yet been loaded giReady will be zero
  gFileLen init ftlen(1)

  // write file name to gui
  Sname:S = FileNameFromPath(gSfilepath) // Call UDO to extract file name from the full path

endin

instr 2                               // non-midi
  if gmode != 1 && gmode != 3 && gMOUSE_DOWN_RIGHT != 1 || gMIDI == 1 then
  turnoff
  endif
  if gReady=1 then                    // i.e. if a file has been loaded
  env:a = linsegr:a(0, 0.01, 1, 0.01, 0) // simple de-click envelope

  iFileLen:i = filelen(gSfilepath)

  if i(gmode) == 3 then
  if gLoopMode == 1 then              // forward
  pointer:a = phasor:a((sr * gSpeed) / gLoopLen)
  elseif gLoopMode == 2 then          // backward
  pointer = phasor:a(-(sr * gSpeed) / gLoopLen)
  elseif gLoopMode == 3 then          // tri
  pointer = poscil:a(1, (sr * gSpeed) / gLoopLen, gTriangle)
  elseif gLoopMode == 4 then          // sine
  pointer = poscil:a(1, (sr * gSpeed) / gLoopLen, gRectSine)
  endif
  pointer = (pointer * (gLoopLen / sr)) + (gLoopStart / sr)
  else
  pointer = gpointer * iFileLen
  endif

  // random pointer modulation
  if gPtrModRange > 0 then
  RndPtrRate:k init random(i(gPtrRate1), i(gPtrRate2))
  RndPtrTrig:k = metro(RndPtrRate)
  RndPtrRate = trandom(RndPtrTrig, gPtrRate1, gPtrRate2)
  RndPtrPos:k = trandom(RndPtrTrig, -gPtrModRange * iFileLen, gPtrModRange * iFileLen)
  pointer += interp(RndPtrPos)
  endif

  trig:k = changed(gFFTSize)
  if trig == 1 then
  reinit RESTART
  endif
RESTART:
  if gchans=1 then

  if gStack == 1 then
  a1:a = mincer:a(pointer, glevel, gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  else
  if changed:k(gStack) == 1 then
  reinit RESTART_STACK1
  endif
RESTART_STACK1:
  a1 = mincerStack(pointer, glevel, gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1], gStackIntvl, gporttimeW, i(gStack))
  endif

  outs a1 * env, a1 * env
  elseif gchans=2 then
  if gStack == 1 then
  a1 = mincer:a(pointer, glevel, gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  a2:a = mincer:a(pointer, glevel, gtranspose, gtableR, glock, giFFTSizes[i(gFFTSize) - 1])
  else
  if changed:k(gStack) == 1 then
  reinit RESTART_STACK1
  endif
RESTART_STACK1:
  a1 = mincerStack(pointer, glevel, gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1], gStackIntvl, gporttimeW, i(gStack))
  a2 = mincerStack(pointer, glevel, gtranspose, gtableR, glock, giFFTSizes[i(gFFTSize) - 1], gStackIntvl, gporttimeW, i(gStack))
  endif
  outs a1 * env, a2 * env
  endif
  endif
endin

instr 3                               // midi triggered instrument
  if gReady == 1 then                 // i.e. if a file has been loaded
  cps:i = cpsmidinn(p4)               // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                // read in midi velocity (as a value within the range 0 - 1)
  MidiRef:i = 60                      // MidiRef, 0 to 127
  FrqRatio:i = cps / cpsmidinn(MidiRef) // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

  AttTim:i = 0                        // Attack time, 0 to 5
  RelTim:i = 0.05                     // Release time, 0.01 to 5
  if AttTim > 0 then
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0)
  else
  kenv = linsegr:k(1, RelTim, 0)      // attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
  endif
  kenv = expcurve(kenv, 8)            // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)               // interpolate and create a-rate envelope

  iFileLen:i = filelen(gSfilepath)

  if i(gmode) == 3 then
  if gLoopMode == 1 then
  pointer:a = phasor:a((sr * gSpeed) / gLoopLen)
  elseif gLoopMode == 2 then
  pointer = phasor:a(-(sr * gSpeed) / gLoopLen)
  elseif gLoopMode == 3 then
  pointer = poscil:a(1, (sr * gSpeed * 0.5) / gLoopLen, gTriangle)
  elseif gLoopMode == 4 then
  pointer = poscil:a(1, (sr * gSpeed * 0.5) / gLoopLen, gRectSine)
  endif
  pointer = (pointer * (gLoopLen / sr)) + (gLoopStart / sr)
  else
  pointer = gpointer * iFileLen
  endif

  // random pointer modulation
  if gPtrModRange > 0 then
  RndPtrRate:k init random(i(gPtrRate1), i(gPtrRate2))
  RndPtrTrig:k = metro(RndPtrRate)
  RndPtrRate = trandom(RndPtrTrig, gPtrRate1, gPtrRate2)
  RndPtrPos:k = trandom(RndPtrTrig, -gPtrModRange * iFileLen, gPtrModRange * iFileLen)
  pointer += interp(RndPtrPos)
  endif

  trig:k = changed(gFFTSize)
  if trig == 1 then
  reinit RESTART
  endif
RESTART:
  if gchans=1 then
  if gStack == 1 then
  a1:a = mincer:a(pointer, glevel * amp, FrqRatio * gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  else
  if changed:k(gStack) == 1 then
  reinit RESTART_STACK1
  endif
RESTART_STACK1:
  a1 = mincerStack(pointer, glevel * amp, FrqRatio * gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1], gStackIntvl, gporttimeW, i(gStack))
  endif
  outs a1 * aenv, a1 * aenv
  elseif gchans=2 then
  if gStack == 1 then
  a1 = mincer:a(pointer, glevel * amp, FrqRatio * gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  a2:a = mincer:a(pointer, glevel * amp, FrqRatio * gtranspose, gtableR, glock, giFFTSizes[i(gFFTSize) - 1])
  else
  if changed:k(gStack) == 1 then
  reinit RESTART_STACK1
  endif
RESTART_STACK1:
  a1 = mincerStack(pointer, glevel * amp, FrqRatio * gtranspose, gtableL, glock, giFFTSizes[i(gFFTSize) - 1], gStackIntvl, gporttimeW, i(gStack))
  a1 = mincerStack(pointer, glevel * amp, FrqRatio * gtranspose, gtableR, glock, giFFTSizes[i(gFFTSize) - 1], gStackIntvl, gporttimeW, i(gStack))
  endif
  outs a1 * aenv, a2 * aenv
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
