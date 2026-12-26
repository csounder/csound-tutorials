<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-loscil-player-modern.csd: Sample Player with Loops
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gchans@global:i = 0
gReady@global:i = 0
gSfilepath@global:S = "808loop.wav"
gTabLen@global:k init 2

instr 1
  gloop@global:k init 1                  // Looping mode, 1 to 3: None | Forward | Fwd./Bwd.
  LoopStart:k init 0                     // Start, 0 to 1
  LoopEnd:k = 1                          // End, 0 to 1
  LoopEnd = limit:k(LoopEnd, LoopStart + 0.01, 1) // limit loop end to prevent crashes
  beg:k init 0                           // Beginning
  len:k init 0                           // Length

  // loop points defined by sliders or click and drag...
  TrigSlid:k = changed(LoopStart, LoopEnd)
  TrigCAD:k = changed(beg, len)
  if TrigSlid == 1 then
  gLoopStart@global:k = LoopStart
  gLoopEnd@global:k = LoopEnd
  elseif TrigCAD == 1 then
  gLoopStart = beg / gTabLen
  gLoopEnd = (beg + len) / gTabLen
  endif

  gPlayStop@global:k init 0              // Play/stop
  gtranspose@global:k init 0             // Transpose, -24 to 24
  gspeed@global:k init 1                 // Speed, 0 to 4
  glevel@global:k init 1                 // Level, 0 to 3

  gSfilepath = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)     // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then                // if a new file has been loaded...
  event "i", 99, 0, 0                    // call instrument to update sample storage function table
  endif

  trig:k = trigger(gPlayStop, 0.5, 0)    // if play button changes to 'play', generate a trigger
  schedkwhen trig, 0, 0, 2, 0, -1        // start instr 2 playing a held note

  trig1:k = changed(gtranspose)          // if 'transpose' button is changed generate a '1' trigger
  trig2:k = changed(gspeed)              // if 'speed' button is changed generate a '1' trigger

  if trig1 == 1 then                     // if transpose control has been changed...
  chnset semitone(gtranspose), "speed"   // set speed according to transpose value
  elseif trig2 == 1 then                 // if speed control has been changed...
  chnset log2(gspeed) * 12, "transpose"  // set transpose control according to speed value
  endif

endin

instr 99                                 // load sound file
  gtable@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 0) // load sound file into a GEN 01 function table
  gchans = filenchnls(gSfilepath)        // derive the number of channels (mono=1,stereo=2) in the sound file
  gReady = 1                             // if no string has yet been loaded giReady will be zero
  gTabLen init ftlen(gtable) / gchans    // table length in sample frames

endin

instr 2                                  // sample triggered by 'play/stop' button
  if gPlayStop == 0 then
  turnoff
  endif
  trig:k = changed(gloop, gLoopStart, gLoopEnd)
  if trig == 1 then
  reinit RESTART
  endif
RESTART:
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
  speed:k = portk(gspeed, porttime)      // apply portamento smoothing to changes in speed
  level:k = portk(glevel, porttime)      // apply portamento smoothing to changes in level
  if gchans == 1 then                    // if mono...
  a1:a loscil3 level, speed, gtable, 1, i(gloop) - 1, nsamp(gtable) * i(gLoopStart), nsamp(gtable) * i(gLoopEnd) // use a mono loscil3
  outs a1 * aenv, a1 * aenv              // send mono audio to both outputs
  elseif gchans == 2 then                // otherwise, if stereo...
  a1, a2:a loscil3 level, speed, gtable, 1, i(gloop) - 1, nsamp(gtable) * i(gLoopStart), nsamp(gtable) * i(gLoopEnd) // use stereo loscil3
  outs a1 * aenv, a2 * aenv              // send stereo signal to outputs
  endif
  endif
endin

instr 3                                  // sample triggered by midi note
  cps:i = cpsmidinn(p4)                  // read in midi note data as cycles per second
  amp:i = 1 * p5 / 127                   // read in midi velocity (as a value within the range 0 - 1)
  MidiRef:i = 60                         // MidiRef, 0 to 127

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
  speed:i = cps / cpsmidinn(MidiRef)     // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)
  level:k = portk(glevel, porttime)      // apply portamento smoothing to changes in level
  if gchans == 1 then                    // if mono...
  a1:a loscil3 level * aenv * amp, speed, gtable, 1, i(gloop) - 1, nsamp(gtable) * i(gLoopStart), nsamp(gtable) * i(gLoopEnd) // use a mono loscil3
  outs a1, a1                            // send mono audio to both outputs
  elseif gchans == 2 then                // otherwise, if stereo...
  a1, a2:a loscil3 level * aenv * amp, speed, gtable, 1, i(gloop) - 1, nsamp(gtable) * i(gLoopStart), nsamp(gtable) * i(gLoopEnd) // use stereo loscil3
  outs a1, a2                            // send stereo signal to outputs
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
