<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-grain3-player-modern.csd: Granular Player with Grain3
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gchans@global:i = 0
gReady@global:i = 0
gSfilepath@global:S = "808loop.wav"

// windowing functions used to dynamically shape the grains
// num | init_time | size | gen_routine | partial_num | strength | phase
// grain envelope window function tables:
gwfn1@global:i = ftgen(0, 0, 131072, 20, 2, 1)  // hanning
Time:i = 15000
gwfn2@global:i = ftgen(0, 0, 131072, 7, 0, Time, 1, 131072 - Time, 0) // percussive - GEN08
gwfn3@global:i = ftgen(0, 0, 131072, 7, 0, 3072, 1, 128000, 0) // percussive - straight segments
gwfn4@global:i = ftgen(0, 0, 131072, 5, 0.001, 3072, 1, 128000, 0.001) // percussive - exponential segments
gwfn5@global:i = ftgen(0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0) // gate - with de-clicking ramp up and ramp down segments
gwfn6@global:i = ftgen(0, 0, 131072, 7, 0, 131072 - Time, 1, Time, 0) // reverse percussive - GEN08
gwfn7@global:i = ftgen(0, 0, 131072, 7, 0, 128000, 1, 3072, 0) // reverse percussive - straight segments
gwfn8@global:i = ftgen(0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001) // reverse percussive - exponential segments

gTriangle@global:i = ftgen(0, 0, 4097, 20, 3)

opcode Grain3b(pch:k, kphs:k, spd:k, freeze:k, range:k, shape:k, fmd:k, pmd:k, dur:k, dens:k, maxovr:i, sfn:i, wfn:i, frpow:k, prpow:k, iseed:i, imode:i, PhsMode:i, DensRnd:k, SizeRnd:k):a

  if PhsMode == 1 then
  ptr:k = kphs * (nsamp(sfn) / ftlen(sfn))      // MATHEMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE

  elseif PhsMode == 2 then
  spd *= 1 - freeze
  if shape == 1 then
  ptr = phasor:k((spd * sr) / (nsamp(sfn) * range))
  pch = pch - spd
  elseif shape == 2 then
  ptr = oscili:k(1, (spd * sr) / (nsamp(sfn) * range * 2), gTriangle)
  ptrPrev:k init 0
  pch = ptr > ptrPrev ? pch - spd : pch + spd
  ptrPrev = ptr
  endif
  ptr *= range
  ptr = mirror:k(ptr + kphs, 0, 1)

  ptr = ptr * (nsamp(sfn) / ftlen(sfn))         // MATHEMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE

  endif

  pch = (sr * pch) / (ftlen(sfn))               // MATHEMATICALLY REINTERPRET USER INPUTTED PITCH RATIO VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE - ftlen(x) FUNCTION RETURNS THE LENGTH OF A FUNCTION TABLE (no. x), REFER TO MANUAL FOR MORE INFO.
  // kfmd          =        (sr * (kfmd * kpch)) / ftlen(isfn)
  fmd = (sr * (fmd)) / ftlen(sfn)

  trig:k = metro(dens)                          // triggers in sync with grain generation

  DensRnd = trandom(trig, -DensRnd, DensRnd)    // create a random offset factor that will be applied to for density
  dens *= octave(DensRnd)

  SizeRnd = trandom(trig, -SizeRnd, SizeRnd)    // create a random offset factor that will be applied to for density
  dur *= octave(SizeRnd)

  sig:a = grain3(pch, ptr, fmd, pmd, dur, dens, maxovr, sfn, wfn, frpow, prpow, iseed, imode)
  xout sig

endop

opcode NextPowerOf2i(InVal:i):i
  icount:i = 1
LOOP:
  if 2^icount > InVal then
  goto DONE
  else
  icount = icount + 1
  goto LOOP
  endif
DONE:
  xout 2^icount
endop

opcode FileNameFromPath, S, S                   // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                                    // Read in the file path string
  cnt:i = strlen(Ssrc)                          // Get the length of the file path string
LOOP:                                           // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)                    // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE                     // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP                       // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                         // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1)           // Create a new string of just the file name
  xout Sname                                    // Send it back to the caller instrument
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
  PortTime:k = linseg:k(0, 0.01, 0.001)
  gloop@global:k = chnget:k("loop")
  gPlayStop@global:k init 0                     // Play/stop

  gPhsMode@global:k init 2                      // Ptr mode, 1 to 2: Manual | Speed

  glevel@global:k = 0.7                         // Control level, 0 to 3
  glevel = port(glevel, 0.05)
  gdur@global:k init 0.15                       // Size, 0.01 to 5
  gpch@global:k = 1                             // Transpose, -2 to 2
  gpch = portk(gpch, PortTime)
  gLPF@global:k init 0                          // Lowpass

  gwfn@global:k init 1                          // Window, 1 to 8: Hanning | Perc. 1 | Perc. 2 | Perc. 3 | Gate | Rev Perc. 1 | Rev.Perc 2 | Rev.Perc 3

  gspd@global:k init 1                          // Speed, -2 to 2
  gfreeze@global:k init 0                       // Freeze
  grange@global:k init 1                        // Range, 0.01 to 1
  gshape@global:k init 1                        // Shape, 1 to 2: phasor | tri.
  gfmd@global:k init 0                          // Randomize: Transposition modulation, 0 to 0.3
  gpmd@global:k init 0                          // Randomize: Ptr modulation, 0 to 1
  gDensRnd@global:k init 0                      // Randomize: Density modulation, 0 to 2
  gSizeRnd@global:k init 0                      // Randomize: Size modulation, 0 to 8
  gDensLFODep@global:k init 0                   // LFO: Density, -4 to 4
  gAmpLFODep@global:k init 0                    // LFO: Amplitude, -1 to 1
  gSizeLFODep@global:k init 0                   // LFO: Size, -2 to 2
  gLFORte@global:k init 0.1                     // LFO: Rate, 0.01 to 8
  gDualOnOff@global:k init 0                    // Voice 2: On
  gDensRatio@global:k = ParallelWidgets("DensRatio", "DensRatioN")
  gPtrDiff@global:k = ParallelWidgets("PtrDiff", "PtrDiffN")
  gTransDiff@global:k = ParallelWidgets("TransDiff", "TransDiffN")
  gDelay@global:k = 0                           // Voice 2: Delay, 0 to 1
  gDelay = port(gDelay, 0.1)

  if changed(gPhsMode) == 1 then
  if gPhsMode == 1 then

  elseif gPhsMode == 2 then

  endif
  endif

  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)            // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then                       // if a new file has been loaded...
  event "i", 99, 0, 0                           // call instrument to update sample storage function table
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
  rampup:k = linseg:k(0, 0.001, 1)
  rireturn
  MOUSE_X:k = chnget:k("MOUSE_X")
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  MOUSE_X = (MOUSE_X - 5) / 930
  MOUSE_Y = portk(1 - ((MOUSE_Y - 5) / 170), rampup * 0.05) // SOME SMOOTHING OF DENSITY CHANGES VIA THE MOUSE ENHANCES PERFORMANCE RESULTS. MAKE ANY ADJUSTMENTS WITH ADDITIONAL CONSIDERATION OF guiRefresh VALUE
  gphs@global:k = limit:k(MOUSE_X, 0, 1)
  gdens@global:k = limit:k(((MOUSE_Y^3) * 499) + 1, 1, 500)
  schedkwhen StartScrub, 0, 0, 2, 0, -1
  else
  gphs init 0                                   // Manual, 0 to 1
  gdens init 20                                 // Density, 0.2 to 500
  endif

endin

instr 99                                        // load sound file
  gchans = filenchnls(gSfilepath)               // derive the number of channels (mono=1,stereo=2) in the sound file
  iFtlen:i = NextPowerOf2i(filelen:i(gSfilepath) * sr)
  gtableL@global:i = ftgen(1, 0, iFtlen, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, iFtlen, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                                    // if no string has yet been loaded giReady will be zero

  // write file name to gui
  Sname:S = FileNameFromPath(gSfilepath)        // Call UDO to extract file name from the full path

endin

instr 2                                         // triggered by 'play/stop' button

  if gPlayStop == 0 && gMOUSE_DOWN_RIGHT == 0 then
  turnoff
  endif
  if gReady=1 then                              // i.e. if a file has been loaded

  // envelope
  AttTim:i = 0                                  // Envelope: Attack, 0 to 5
  RelTim:i = 0.05                               // Envelope: Release, 0.01 to 5
  if AttTim > 0 then                            // is amplitude envelope attack time is greater than zero...
  env:a = cossegr:a(0, AttTim, 1, RelTim, 0)    // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  env = cossegr:a(1, RelTim, 0)                 // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif

  porttime:k = linseg:k(0, 0.001, 0.05)         // portamento time function. (Rises quickly from zero to a held value.)

  kSwitch:k = changed(gPhsMode, gwfn)
  if kSwitch == 1 then                          // if i-rate variable change trigger is '1'...
  reinit START                                  // begin a reinitialisation pass from label 'start'
  endif
START:
  wfn:i = gwfn1 + i(gwfn) - 1

  // LFO
  DensLFO:k = poscil:k(gDensLFODep, gLFORte)
  dens:k = gdens * octave(DensLFO)
  AmpLFO:k = poscil:k(gAmpLFODep * 0.5, gLFORte)
  level:k = glevel * (1 - ((AmpLFO + (abs(gAmpLFODep) * 0.5))^2))
  SizeLFO:k = poscil:k(gSizeLFODep, gLFORte)
  dur:k = gdur * octave(SizeLFO)

  PhsMode:i = i(gMOUSE_DOWN_RIGHT) == 1 ? 1:i(gPhsMode)

  if gchans == 1 then                           // if mono...
  a1:a = Grain3b(gpch, gphs, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDualOnOff == 1 then
  a1b:a = Grain3b(gpch + gTransDiff, gphs + gPtrDiff, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens * gDensRatio, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / dens, 5000)
  endif
  a1 += a1b
  endif
  if gLPF == 1 then                             // anti-quantisation filter
  kcf:k = limit:k(abs(gpch), 0.001, 1)^2
  a1 = butlp(a1, (sr / 2) * a(kcf))
  endif
  outs (a1 * env * level) * 0.12, (a1 * env * level) * 0.12 // send mono audio to both outputs
  elseif gchans == 2 then                       // otherwise, if stereo...
  a1 = Grain3b(gpch, gphs, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  a2:a = Grain3b(gpch, gphs, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens, 600, 2, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDualOnOff == 1 then
  a1b = Grain3b(gpch + gTransDiff, gphs + gPtrDiff, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens * gDensRatio, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  a2b:a = Grain3b(gpch + gTransDiff, gphs + gPtrDiff, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens * gDensRatio, 600, 2, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / dens, 5000)
  a2b = vdelay(a2b, (gDelay * 1000) / dens, 5000)
  endif
  a1 += a1b
  a2 += a2b
  endif
  if gLPF == 1 then                             // anti-quantisation filter
  kcf = limit:k(abs(gpch), 0.001, 1)^2
  a1 = butlp(a1, (sr / 2) * a(kcf))
  a2 = butlp(a2, (sr / 2) * a(kcf))
  endif
  outs (a1 * env * level) * 0.12, (a2 * env * level) * 0.12 // send stereo signal to outputs
  endif
  rireturn

  endif
endin

instr 3                                         // MIDI note triggered version
  cps:i = cpsmidinn(p4)                         // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                          // read in midi velocity (as a value within the range 0 - 1)
  Bend:k init 0
  AttTim:i = 0                                  // Envelope: Attack, 0 to 5
  RelTim:i = 0.05                               // Envelope: Release, 0.01 to 5
  MidiRef:i = 60                                // MidiRef, 0 to 127

  if gReady=1 then                              // i.e. if a file has been loaded
  AttTim = 0                                    // Envelope: Attack, 0 to 5
  RelTim = 0.05                                 // Envelope: Release, 0.01 to 5
  if AttTim > 0 then                            // is amplitude envelope attack time is greater than zero...
  env:a = cossegr:a(0, AttTim, 1, RelTim, 0)    // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  env = cossegr:a(1, RelTim, 0)                 // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif

  porttime:k = linseg:k(0, 0.001, 0.05)         // portamento time function. (Rises quickly from zero to a held value.)

  Bend = portk(Bend, porttime)
  dens:k = cps * semitone(Bend) * (cpsmidinn(MidiRef) / cpsmidinn(60))

  kSwitch:k = changed(gPhsMode, gwfn)
  if kSwitch == 1 then                          // if i-rate variable change trigger is '1'...
  reinit START                                  // begin a reinitialisation pass from label 'start'
  endif
START:
  wfn:i = gwfn1 + i(gwfn) - 1

  // LFO
  DensLFO:k = poscil:k(gDensLFODep, gLFORte)
  dens = dens * octave(DensLFO)
  AmpLFO:k = poscil:k(gAmpLFODep * 0.5, gLFORte)
  level:k = glevel * (1 - ((AmpLFO + (abs(gAmpLFODep) * 0.5))^2))
  SizeLFO:k = poscil:k(gSizeLFODep, gLFORte)
  dur:k = gdur * octave(SizeLFO)

  PhsMode:i = i(gMOUSE_DOWN_RIGHT) == 1 ? 1:i(gPhsMode)

  if gchans == 1 then                           // if mono...
  a1:a = Grain3b(gpch, gphs, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDualOnOff == 1 then
  a1b:a = Grain3b(gpch + gTransDiff, gphs + gPtrDiff, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens * gDensRatio, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / dens, 5000)
  endif
  a1 += a1b
  endif
  outs (a1 * env * level) * 0.12, (a1 * env * level) * 0.12 // send mono audio to both outputs
  if gLPF == 1 then                             // anti-quantisation filter
  kcf:k = limit:k(abs(gpch), 0.001, 1)^2
  a1 = butlp(a1, (sr / 2) * a(kcf))
  endif
  elseif gchans == 2 then                       // otherwise, if stereo...
  a1 = Grain3b(gpch, gphs, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  a2:a = Grain3b(gpch, gphs, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens, 600, 2, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDualOnOff == 1 then
  a1b = Grain3b(gpch + gTransDiff, gphs + gPtrDiff, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens * gDensRatio, 600, 1, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  a2b:a = Grain3b(gpch + gTransDiff, gphs + gPtrDiff, gspd, gfreeze, grange, gshape, gfmd, gpmd, dur, dens * gDensRatio, 600, 2, wfn, -2, -2, rnd(1000), 8, PhsMode, gDensRnd, gSizeRnd)
  if gDelay > 0 then
  a1b = vdelay(a1b, (gDelay * 1000) / dens, 5000)
  a2b = vdelay(a2b, (gDelay * 1000) / dens, 5000)
  endif
  a1 += a1b
  a2 += a2b
  endif
  if gLPF == 1 then                             // anti-quantisation filter
  kcf = limit:k(abs(gpch), 0.001, 1)^2
  a1 = butlp(a1, (sr / 2) * a(kcf))
  a2 = butlp(a2, (sr / 2) * a(kcf))
  endif
  outs (a1 * env * level) * 0.12, (a2 * env * level) * 0.12 // send stereo signal to outputs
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
