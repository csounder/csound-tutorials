<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-diskin-player-modern.csd: A diskin2 Player
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

giInterpArr@global:i[] = array(1, 2, 4, 8)
gSfilepath@global:S = "808loop.wav"

opcode FileNameFromPath, S, S            // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                             // Read in the file path string
  cnt:i = strlen(Ssrc)                   // Get the length of the file path string
LOOP:                                    // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)             // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE              // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP                // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                  // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1)    // Create a new string of just the file name
  xout Sname                             // Send it back to the caller instrument
endop

instr 1
  gPlayStop@global:k init 1              // Controls: Play/stop
  gloop@global:k init 0                  // Controls: Loop
  gtranspose@global:k init 0             // Controls: Transpose, -48 to 24
  gspeed@global:k init 1                 // Controls: Speed, -4 to 4
  ginterp@global:k init 3                // Controls: Interpolation, 1 to 4: No interp. | Linear | Cubic | Point Sinc
  greverse@global:k init 0               // Controls: Reverse
  glevel@global:k init 1                 // Controls: Level, 0 to 3
  gSfilepath = "808loop.wav"             // filename
  gStretchOnOff@global:k init 0          // Stretch: On
  gstretchratio@global:k init 0.25       // Stretch: Str ratio, 0.01 to 8
  gthreshold@global:k init 0.005         // Stretch: Threshold, 0 to 1
  gModRange@global:k init 0              // Speed modulation: Modulation range, 0 to 4
  gRate1@global:k init 1                 // Speed modulation: Rate 1, 0 to 30
  gRate2@global:k init 2                 // Speed modulation: Rate 2, 0 to 30

  if changed:k(gSfilepath) == 1 then     // call instrument to update waveform viewer
  event "i", 99, 0, 0
  endif

  trig:k = trigger(gPlayStop, 0.5, 0)    // if play/stop button toggles from low (0) to high (1) generate a '1' trigger
  schedkwhen trig, 0, 0, 2, 0, -1        // start instrument 2

  trig1:k = changed(gtranspose)          // if 'transpose' button is changed generate a '1' trigger
  trig2:k = changed(gspeed)              // if 'speed' button is changed generate a '1' trigger

  if trig1 == 1 then                     // if transpose control has been changed...
  chnset semitone(gtranspose), "speed"   // set speed according to transpose value
  elseif trig2 == 1 && gspeed >= 0 then  // if speed control has been changed...
  chnset log2(gspeed) * 12, "transpose"  // set transpose control according to speed value
  endif
endin

instr 2

  if gPlayStop == 0 then                 // if play/stop is off (stop)...
  turnoff                                // turn off this instrument
  endif
  iStrLen:i = strlen(gSfilepath)         // derive string length
  if iStrLen > 0 then                    // if string length is greater than zero (i.e. a file has been selected) then...
  AttTim:i = 0                           // Controls: Attack time, 0 to 5
  RelTim:i = 0.05                        // Controls: Release time, 0.01 to 5
  if AttTim > 0 then
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0)
  else
  kenv = linsegr:k(1, RelTim, 0)         // attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
  endif
  kenv = expcurve(kenv, 8)               // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                  // interpolate and create a-rate envelope
  iFileLen:i = filelen(gSfilepath)       // derive chosen sound file length
  NChns:i = filenchnls(gSfilepath)       // derive the number of channels (mono=1 / stereo=2) from the chosen sound file
  inskip:i = 0                           // Controls: In skip, 0 to 1
  loop:i = 0                             // Controls: Loop 2, 0 to 1: off | on
  trig:k = changed(gloop, ginterp)       // if loop setting or interpolation mode setting
  if trig == 1 then                      // if loop setting has been changed...
  reinit RESTART                         // reinitialise from label RESTART
  endif
RESTART:
  porttime:k = linseg:k(0, 0.001, 0.05)  // portamento time function. (Rises quickly from zero to a held value.)
  speed:k = portk(gspeed, porttime)      // apply portamento smoothing to changes in speed

  Mod:k = jspline:k(gModRange, gRate1, gRate2)
  speed *= octave(Mod)

  if gStretchOnOff != 1 kgoto SKIP_STRETCH
  a1:a, a2:a init 0
  krms:k = rms(a1 + a2)
  if krms < gthreshold then
  speed *= gstretchratio
  kmute:k = 0
  else
  kmute = 1
  endif
  amute:a = interp(kmute)
  aenv *= amute
SKIP_STRETCH:

  if NChns == 2 then                     // if stereo...
  a1, a2 diskin2 gSfilepath, speed * (1 - (greverse * 2)), inskip * iFileLen, i(gloop), 0, giInterpArr[i(ginterp) - 1] // use stereo diskin2
  outs (a1 * glevel * aenv) * 0.61, (a2 * glevel * aenv) * 0.61 // send audio to outputs
  elseif NChns == 1 then                 // if mono
  a1 = diskin2:a(gSfilepath, speed * (1 - (greverse * 2)), inskip * iFileLen, i(gloop), 0, giInterpArr[i(ginterp) - 1]) // use mono diskin2
  outs (a1 * glevel * aenv) * 0.61, (a1 * glevel * aenv) * 0.61 // send audio to outputs
  endif
  endif
endin

instr 3
  cps:i = cpsmidinn(p4)                  // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                   // read in midi velocity (as a value within the range 0 - 1)
  iStrLen:i = strlen(gSfilepath)         // derive string length
  if iStrLen > 0 then                    // if string length is greater than zero (i.e. a file has been selected) then...
  MidiRef:i = 60                         // MidiRef, 0 to 127
  inskip:i = 0                           // Controls: In skip, 0 to 1
  loop:i = 0                             // Controls: Loop 2, 0 to 1: off | on
  AttTim:i = 0                           // Controls: Attack time, 0 to 5
  RelTim:i = 0.05                        // Controls: Release time, 0.01 to 5
  if AttTim > 0 then
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0)
  else
  kenv = linsegr:k(1, RelTim, 0)         // attack time is zero so ignore this segment of the envelope (a segment of duration zero is not permitted
  endif
  kenv = expcurve(kenv, 8)               // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)                  // interpolate and create a-rate envelope
  iFileLen:i = filelen(gSfilepath)       // derive chosen sound file length
  speed:i = cps / cpsmidinn(MidiRef)     // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)
  NChns:i = filenchnls(gSfilepath)       // derive the number of channels (mono=1 / stereo=2) from the chosen sound file
  if NChns == 2 then                     // if stereo...
  a1:a, a2:a diskin2 gSfilepath, speed * (1 - (greverse * 2)), inskip * iFileLen, i(gloop), 0, giInterpArr[i(ginterp) - 1] // use stereo diskin2
  outs (a1 * glevel * aenv * amp) * 0.61, (a2 * glevel * aenv * amp) * 0.61 // send audio to outputs
  elseif NChns == 1 then                 // if mono
  a1 = diskin2:a(gSfilepath, speed * (1 - (greverse * 2)), inskip * iFileLen, i(gloop), 0, giInterpArr[i(ginterp) - 1]) // use mono diskin2
  outs (a1 * glevel * aenv * amp) * 0.61, (a1 * glevel * aenv * amp) * 0.61 // send audio to outputs
  endif
  endif
endin

instr 99
  Smessage:S = sprintfk("file(%s)", gSfilepath) // print sound file image to fileplayer
  chnset Smessage, "filer1"

  // write file name to GUI
  Sname:S = FileNameFromPath(gSfilepath) // Call UDO to extract file name from the full path
  Smessage = sprintfk("text(%s)", Sname) // create string to update text() identifier for label widget
  chnset Smessage, "stringbox"           // send string to widget

endin
</CsInstruments>
<CsScore>
i 1 0 14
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
