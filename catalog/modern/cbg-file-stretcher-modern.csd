<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-file-stretcher-modern.csd: Time Stretch That Keeps the Attack
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gchans@global:i = 0
gReady@global:i = 0                                       // flag to indicate function table readiness
gSfilepath@global:S = "808loop.wav"
giFFTSizes@global:i[] = array(32768, 16384, 8192, 4096, 2048, 1024, 512, 256, 128, 64, 32) // an array is used to store FFT window sizes

// fn_num | init_time | size | gen_routine | num_grades | repeat |  base_freq  | base_key_midi | tuning_ratios:-0-|----1----|---2----|----3----|----4----|----5----|----6----|----7----|----8----|----9----|----10-----|---11----|---12---|---13----|----14---|----15---|---16----|----17---|---18----|---19---|----20----|---21----|---22----|---23---|----24----|----25----|----26----|----27----|----28----|----29----|----30----|----31----|----32----|----33----|----34----|----35----|----36----|
gTTable1@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 1.059463, 1.1224619, 1.1892069, 1.2599207, 1.33483924, 1.414213, 1.4983063, 1.5874001, 1.6817917, 1.7817962, 1.8877471, 2) // standard
gTTable2@global:i = ftgen(0, 0, 64, -2, 24, 2, cpsmidinn(60), 60, 1, 1.0293022, 1.059463, 1.0905076, 1.1224619, 1.1553525, 1.1892069, 1.2240532, 1.2599207, 1.2968391, 1.33483924, 1.3739531, 1.414213, 1.4556525, 1.4983063, 1.54221, 1.5874001, 1.6339145, 1.6817917, 1.73107, 1.7817962, 1.8340067, 1.8877471, 1.9430623, 2) // quarter tones
gTTable3@global:i = ftgen(0, 0, 64, -2, 12, 0.5, cpsmidinn(60), 60, 2, 1.8877471, 1.7817962, 1.6817917, 1.5874001, 1.4983063, 1.414213, 1.33483924, 1.2599207, 1.1892069, 1.1224619, 1.059463, 1) // standard reversed
gTTable4@global:i = ftgen(0, 0, 64, -2, 24, 0.5, cpsmidinn(60), 60, 2, 1.9430623, 1.8877471, 1.8340067, 1.7817962, 1.73107, 1.6817917, 1.6339145, 1.5874001, 1.54221, 1.4983063, 1.4556525, 1.414213, 1.3739531, 1.33483924, 1.2968391, 1.2599207, 1.2240532, 1.1892069, 1.1553525, 1.1224619, 1.0905076, 1.059463, 1.0293022, 1) // quarter tones reversed
gTTable5@global:i = ftgen(0, 0, 64, -2, 10, 2, cpsmidinn(60), 60, 1, 1.0717734, 1.148698, 1.2311444, 1.3195079, 1.4142135, 1.5157165, 1.6245047, 1.7411011, 1.8660659, 2) // decatonic
gTTable6@global:i = ftgen(0, 0, 64, -2, 36, 2, cpsmidinn(60), 60, 1, 1.0194406, 1.0392591, 1.059463, 1.0800596, 1.1010566, 1.1224618, 1.1442831, 1.1665286, 1.1892067, 1.2123255, 1.2358939, 1.2599204, 1.284414, 1.3093838, 1.334839, 1.3607891, 1.3872436, 1.4142125, 1.4417056, 1.4697332, 1.4983057, 1.5274337, 1.5571279, 1.5873994, 1.6182594, 1.6497193, 1.6817909, 1.7144859, 1.7478165, 1.7817951, 1.8164343, 1.8517469, 1.8877459, 1.9244448, 1.9618572, 2) // third tones
gTTable7@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable8@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(61), 61, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable9@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(62), 62, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable10@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(63), 63, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable11@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(64), 64, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable12@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(65), 65, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable13@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(66), 66, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable14@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(67), 67, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable15@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(68), 68, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable16@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(69), 69, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable17@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(70), 70, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation
gTTable18@global:i = ftgen(0, 0, 64, -2, 12, 2, cpsmidinn(71), 71, 1, 16 / 15, 9 / 8, 6 / 5, 5 / 4, 4 / 3, 45 / 32, 3 / 2, 8 / 5, 5 / 3, 9 / 5, 15 / 8, 2) // just intonation

opcode FileNameFromPath, S, S                             // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                                              // Read in the file path string
  cnt:i = strlen(Ssrc)                                    // Get the length of the file path string
LOOP:                                                     // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)                              // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE                               // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP                                 // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                                   // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1)                     // Create a new string of just the file name
  xout Sname                                              // Send it back to the caller instrument
endop

instr 1
  gPlayStr@global:k init 0                                // Play str
  gPlayNorm@global:k init 0                               // Play norm
  gRecord@global:k init 0                                 // Record
  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)                      // if a new file is loaded generate a trigger
  gLevel@global:k init 0.9                                // Level, 0 to 1
  gSemitones@global:k init 0                              // Semitones, -48 to 48
  gCents@global:k init 0                                  // Cents, -100 to 100
  gTranspose@global:k = gSemitones + gCents * 0.01
  porttime:k = linseg:k(0, 0.01, 0.05)
  gTranspose = portk(semitone(gTranspose), porttime)
  glock@global:k init 0                                   // Phase lock
  gStrFr@global:k init 1                                  // Stretch/freeze, 1 to 2: Stretch | Freeze
  gAttack@global:k init 0                                 // Beginning
  gLen@global:k init 0                                    // Length
  gRise@global:k init 0.02                                // Rise, 0 to 8
  gHarmony@global:k init 0                                // Harmony

  if trigger(gAttack, 1, 0) == 1 then                     // Hide instruction once stretch area has been selected

  endif

  if NewFileTrg == 1 then                                 // if a new file has been loaded...
  event "i", 99, 0, 0.01                                  // call instrument to update sample storage function table
  endif

  trig:k = trigger(gPlayStr, 0.5, 0)                      // Generate an impulse if PLAY STRETCHED button is clicked
  schedkwhen trig, 0, 0, 2, 0, 0.01, 60

  trig = trigger(gPlayNorm, 0.5, 0)                       // Generate an impulse if PLAY NORM. button is clicked
  schedkwhen trig, 0, 0, 3, 0, 0.01

  trig = trigger(gRecord, 0.5, 0)                         // Generate an impulse if RECORD button is clicked
  schedkwhen trig, 0, 0, 4, 0, 0.1

endin

instr 99                                                  // load sound file

  // write file selection to function tables
  gchans = filenchnls(gSfilepath)                         // derive the number of channels (mono=1,stereo=2) in the sound file
  gtableL@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, 0, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                                              // if no string has yet been loaded giReady will be zero

  // write file name to GUI
  Sname:S = FileNameFromPath(gSfilepath)                  // Call UDO to extract file name from the full path

  if i(gAttack) == 0 then                                 // Reveal instruction when a file is opened for the first time

  endif

endin

instr 2                                                   // play stretched

  if p3 == -1 then                                        // MIDI
  Num:i = p4
  Tuning:i = 1                                            // Tuning, 1 to 18: 12-TET | 24-TET | 12-TET rev. | 24-TET rev. | 10-TET | 36-TET | Just C | Just C# | Just D | Just D# | Just E | Just F | Just F# | Just G | Just G# | Just A | Just A# | Just B
  CPS:i = cpstuni(p4, gTTable1 + Tuning - 1)
  Mlt:i = CPS / cpsmidinn(60)
  else
  Mlt = 1
  endif

  if gReady=1 then                                        // i.e. if a file has been loaded
  Stop:k init 0                                           // Stop
  trig:k = trigger(Stop, 0.5, 0)                          // Generate an impulse if 'STOP' is clicked
  if trig == 1 then
  chnset k(0), "PlayStr"
  turnoff
  endif

  iFileLen:i = ftlen(gtableL) / sr                        // File length in seconds
  AttPnt:i = (i(gAttack) == 0 ? 0.01 : (i(gAttack) / sr)) // If stretch points haven't been set, replace with defaults.
  RelPnt:i = (i(gAttack) == 0 ? 0.01 : ((i(gAttack) + i(gLen)) / sr))
  // iAttPnt     =    i(gkStrt)*iFileLen
  // iRelPnt     =    i(gkEnd)*iFileLen

  Duration:i = 3                                          // Duration, 0.1 to 3600

  FFTSize:i = 5                                           // FFT size, 1 to 11: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32
  FFTSize = giFFTSizes[FFTSize - 1]

  // File reading pointer main shape
  ptr:a = linseg:a(0, AttPnt, AttPnt, Duration - AttPnt - (iFileLen - RelPnt), RelPnt, iFileLen - RelPnt, iFileLen)
  p3 = -1
  if k(ptr) >= iFileLen then
  turnoff
  endif

  // print scrubber

  // File reading pointer jitter
  JitDep:k init 0.2                                       // Jit depth, 0 to 1
  JitRte:k init 2                                         // Jit rate, 0.5 to 100
  rise:i = 0.01
  JitEnv:k = linseg:k(0, AttPnt, 0, rise, 0.1, p3 - AttPnt - (iFileLen - RelPnt) - (2 * rise), 0.1, rise, 0)
  jit:a = jspline:a(JitDep * JitEnv, JitRte * 0.5, JitRte * 2)

  if gchans=1 then                                        // Mono
  a1:a = mincer:a(ptr + jit, 1, gTranspose * Mlt, gtableL, glock, FFTSize)
  a1h:a = mincer:a(ptr + jit, 1, 1 * Mlt, gtableL, glock, FFTSize)
  if gHarmony == 1 then
  a1 += a1h
  endif
  if i(gRise) > 0 then
  Env:a = cossegr:a(0, i(gRise), 1, i(gRise) * 2, 0)
  aCF:a = cossegr:a(4, i(gRise), 14, i(gRise) * 2, 4)
  a1 = tone(a1, cpsoct(aCF))
  a1 *= Env
  endif
  outs a1 * gLevel, a1 * gLevel

  elseif gchans=2 then                                    // Stereo
  a1 = mincer:a(ptr + jit, 1, gTranspose * Mlt, gtableL, glock, FFTSize)
  a1h = mincer:a(ptr + jit, 1, 1 * Mlt, gtableL, glock, FFTSize)
  if gHarmony == 1 then
  a1 += a1h
  endif
  a2:a = mincer:a(ptr + jit, 1, gTranspose * Mlt, gtableR, glock, FFTSize)
  a2h:a = mincer:a(ptr + jit, 1, 1 * Mlt, gtableR, glock, FFTSize)
  if gHarmony == 1 then
  a2 += a2h
  endif
  if i(gRise) > 0 then
  Env = cossegr:a(0, i(gRise), 1, i(gRise) * 2, 0)
  aCF = cossegr:a(4, i(gRise), 14, i(gRise) * 2, 4)
  a1 = tone(a1, cpsoct(aCF))
  a1 *= Env
  a2 = tone(a2, cpsoct(aCF))
  a2 *= Env
  endif
  outs a1 * gLevel, a2 * gLevel
  endif
  endif

  if trigger:k(gPlayStr, 0.5, 1) == 1 then
  turnoff
  endif
  if release:k() == 1 then
  chnset k(0), "PlayStr"
  endif
endin

instr 3                                                   // normal speed playback
  Mlt:i = ftsr(gtableL) / sr                              // scale playback speed for mismatching Cabbage sr and file sample rate
  p3 = ftlen(gtableL) / (sr * i(gTranspose) * Mlt)
  ptr:a = line:a(0, p3, 1)

  // print scrubber

  aL:a = table3:a(ptr, gtableL, 1)
  if gchans == 1 then
  outs aL * gLevel, aL * gLevel
  else
  aR:a = table3:a(ptr, gtableR, 1)
  outs aL * gLevel, aR * gLevel
  endif
  Stop:k init 0                                           // Stop
  trig:k = trigger(Stop, 0.5, 0)                          // Generate an impulse if 'STOP' is clicked
  if trig == 1 then
  chnset k(0), "PlayNorm"
  turnoff
  endif

  if trigger:k(gPlayNorm, 0.5, 1) == 1 then
  turnoff
  endif

  if release:k() == 1 then
  chnset k(0), "PlayNorm"
  endif

endin

instr 4                                                   // record/render
  if gReady=1 then                                        // i.e. if a file has been loaded

  iFileLen:i = ftlen(gtableL) / sr                        // File length in seconds
  AttPnt:i = (i(gAttack) == 0 ? 0.01 : (i(gAttack) / sr)) // If stretch points haven't been set, replace with defaults.
  RelPnt:i = (i(gAttack) == 0 ? 0.01 : ((i(gAttack) + i(gLen)) / sr))
  // iAttPnt     =    i(gkStrt)*iFileLen
  // iRelPnt     =    i(gkEnd)*iFileLen

  Duration:i = 3                                          // Duration, 0.1 to 3600

  p3 = Duration

  len:i = strlen(gSfilepath)                              // Derive string length.
  SOutputName:S = strsub(gSfilepath, 0, len - 4)          // Remove ".wav"
  SOutputName = strcat(SOutputName, "_stretched")         // Add suffix
  iDate:i = date:i()
  SDate:S = sprintf("%i", iDate)
  SOutputName = strcat(SOutputName, SDate)                // Add date
  SOutputName = strcat(SOutputName, ".wav")               // Add extension

  FFTSize:i = 5                                           // FFT size, 1 to 11: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32
  FFTSize = giFFTSizes[FFTSize - 1]

  NKCycles:i = (Duration * sr) / ksmps
  kCount:k init 0

loop:

  // File reading pointer main shape
  ptr:a = linseg:a(0, AttPnt, AttPnt, p3 - AttPnt - (iFileLen - RelPnt), RelPnt, iFileLen - RelPnt, iFileLen)

  // File reading pointer jitter
  JitDep:k init 0.2                                       // Jit depth, 0 to 1
  JitRte:k init 2                                         // Jit rate, 0.5 to 100
  rise:i = 0.01
  JitEnv:k = linseg:k(0, AttPnt, 0, rise, 0.1, p3 - AttPnt - (iFileLen - RelPnt) - (2 * rise), 0.1, rise, 0)
  jit:a = jspline:a(JitDep * JitEnv, JitRte * 0.5, JitRte * 2)

  if gchans=1 then                                        // Mono
  a1:a = mincer:a(ptr + jit, 1, gTranspose, gtableL, glock, FFTSize)
  a1h:a = mincer:a(ptr + jit, 1, 1, gtableL, glock, FFTSize)
  if gHarmony == 1 then
  a1 += a1h
  endif
  if i(gRise) > 0 then
  Env:a = cossegr:a(0, i(gRise), 1, i(gRise) * 2, 0)
  aCF:a = cossegr:a(4, i(gRise), 14, i(gRise) * 2, 4)
  a1 = tone(a1, cpsoct(aCF))
  a1 *= Env
  endif
  fout SOutputName, 8, a1

  elseif gchans=2 then                                    // Stereo
  a1 = mincer:a(ptr + jit, 1, gTranspose, gtableL, glock, FFTSize)
  a1h = mincer:a(ptr + jit, 1, 1, gtableL, glock, FFTSize)
  if gHarmony == 1 then
  a1 += a1h
  endif
  a2:a = mincer:a(ptr + jit, 1, gTranspose, gtableR, glock, FFTSize)
  a2h:a = mincer:a(ptr + jit, 1, 1, gtableR, glock, FFTSize)
  if gHarmony == 1 then
  a2 += a2h
  endif
  // kptr    linseg    0,iAttPnt,iAttPnt, p3-iAttPnt-(iFileLen-iRelPnt), iRelPnt, iFileLen-iRelPnt, iFileLen    ; experimental
  if i(gRise) > 0 then
  Env = cossegr:a(0, i(gRise), 1, i(gRise) * 2, 0)
  aCF = cossegr:a(4, i(gRise), 14, i(gRise) * 2, 4)
  a1 = tone(a1, cpsoct(aCF))
  a1 *= Env
  a2 = tone(a2, cpsoct(aCF))
  a2 *= Env
  endif
  fout SOutputName, 8, a1, a2
  endif

  loop_lt kCount, 1, NKCycles, loop

  turnoff

  endif
endin
</CsInstruments>
<CsScore>
i 99 0 0  // read the sound file
i 1  0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
