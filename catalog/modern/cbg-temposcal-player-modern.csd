<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-temposcal-player-modern.csd: Speed and Pitch Apart with Temposcal
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gchans@global:i = 0
gReady@global:i = 0               // flag to indicate function table readiness

giFFTSizes@global:i[] = array(32768, 16384, 8192, 4096, 2048, 1024, 512, 256, 128, 64, 32, 16, 8, 4) // an array is used to store FFT window sizes

gSfilepath@global:S = "808loop.wav"

opcode FileNameFromPath, S, S     // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                      // Read in the file path string
  cnt:i = strlen(Ssrc)            // Get the length of the file path string
LOOP:                             // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)      // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE       // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP         // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                           // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1) // Create a new string of just the file name
  xout Sname                      // Send it back to the caller instrument
endop

instr 1
  gPlayStop@global:k init 0       // Play/stop
  gloop@global:k = chnget:k("loop")
  gtranspose@global:k init 0      // Transpose, -48 to 48
  gPchBndRng@global:k init 2      // Pitch bend, 0 to 24
  glevel@global:k init 0.7        // Level, 0 to 3
  gspeed@global:k init 1          // Speed, -2 to 2
  glock@global:k init 1           // Phase lock
  gfreeze@global:k = 0            // Freeze
  gfreeze = 1 - gfreeze
  gFFTSize@global:k init 4        // FFT size, 1 to 14: 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32 | 16 | 8 | 4
  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath) // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then         // if a new file has been loaded...
  event "i", 99, 0, 0             // call instrument to update sample storage function table
  endif

  trig:k = trigger(gPlayStop, 0.5, 0)
  schedkwhen trig, 0, 0, 2, 0, -1
endin

instr 99                          // load sound file
  gchans = filenchnls(gSfilepath) // derive the number of channels (mono=1,stereo=2) in the sound file
  gtableL@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, 0, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                      // if no string has yet been loaded giReady will be zero

  // write file name to gui
  Sname:S = FileNameFromPath(gSfilepath) // Call UDO to extract file name from the full path

endin

instr 2
  if gPlayStop == 0 then
  turnoff
  endif
  if gReady=1 then                // i.e. if a file has been loaded
  AttTim:i = 0                    // Attack time, 0 to 5
  RelTim:i = 0.05                 // Release time, 0.01 to 5
  if AttTim > 0 then
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0)
  else
  kenv = linsegr:k(1, RelTim, 0)  // attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
  endif
  kenv = expcurve(kenv, 8)        // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)           // interpolate and create a-rate envelope

  porttime:k = linseg:k(0, 0.001, 0.05)
  transpose:k = portk(gtranspose, porttime)

  trig:k = changed(gFFTSize)
  if trig == 1 then
  reinit RESTART
  endif
RESTART:
  if gchans=1 then
  a1:a = temposcal:a(gspeed * gfreeze, glevel, semitone(transpose), gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  outs (a1 * aenv) * 2.2, (a1 * aenv) * 2.2
  elseif gchans=2 then
  a1 = temposcal:a(gspeed * gfreeze, glevel, semitone(transpose), gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  a2:a = temposcal:a(gspeed * gfreeze, glevel, semitone(transpose), gtableR, glock, giFFTSizes[i(gFFTSize) - 1])
  outs (a1 * aenv) * 2.2, (a2 * aenv) * 2.2
  endif
  endif

  // print scrubber
  scrubber:k = phasor:k((gspeed * gfreeze * sr) / ftlen(gtableL))
  if (metro(20) == 1) then

  endif

endin

instr 3                           // midi triggered instrument
  if gReady=1 then                // i.e. if a file has been loaded
  cps:i = cpsmidinn(p4)           // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127            // read in midi velocity (as a value within the range 0 - 1)
  PchBnd:k = 0                    // Read in pitch bend
  PchBnd *= gPchBndRng
  porttime:k = linseg:k(0, 0.001, 0.05) // portamento time function. (Rises quickly from zero to a held value.)
  PchBnd = portk(PchBnd, porttime)
  Sus:k init 0.5                  // controller 64, 0 to 1

  MidiRef:i = 60                  // MidiRef, 0 to 127
  FrqRatio:i = cps / cpsmidinn(MidiRef) // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)

  AttTim:i = 0                    // Attack time, 0 to 5
  RelTim:i = 0.05                 // Release time, 0.01 to 5
  if AttTim > 0 then
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0)
  else
  kenv = linsegr:k(1, RelTim, 0)  // attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
  endif
  kenv = expcurve(kenv, 8)        // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)           // interpolate and create a-rate envelope

  trig:k = changed(gFFTSize)
  if trig == 1 then
  reinit RESTART
  endif
RESTART:
  if gchans=1 then
  a1:a = temposcal:a(gspeed * gfreeze, glevel * amp, FrqRatio * semitone:k(PchBnd), gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  outs (a1 * aenv) * 2.2, (a1 * aenv) * 2.2
  elseif gchans=2 then
  a1 = temposcal:a(gspeed * gfreeze, glevel * amp, FrqRatio * semitone:k(PchBnd), gtableL, glock, giFFTSizes[i(gFFTSize) - 1])
  a2:a = temposcal:a(gspeed * gfreeze, glevel * amp, FrqRatio * semitone:k(PchBnd), gtableR, glock, giFFTSizes[i(gFFTSize) - 1])
  outs (a1 * aenv) * 2.2, (a2 * aenv) * 2.2
  endif
  endif
endin
</CsInstruments>
<CsScore>
i 99 0 0  // read the sound file
i 1  0 14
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
