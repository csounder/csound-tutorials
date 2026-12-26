<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-granule-player-modern.csd: Granular Player with Granule
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gchans@global:i = 0
gFileLen@global:i = 0
gReady@global:i = 0
gSfilepath@global:S = "808loop.wav"

instr 1
  porttime:k = linseg:k(0, 0.001, 0.02)
  gPlayStop@global:k init 0       // Play/stop
  gfreeze@global:k = chnget:k("freeze")
  gfreeze = 1 - gfreeze
  gAmp@global:k = 0.5             // Level, 0 to 1
  gNVoice@global:k = 32           // N voices, 1 to 128
  gAmp /= gNVoice^0.8
  gNPitches@global:k init 1       // Transpositions: Number of pitches, 0 to 4
  gNVoice = limit:k(gNVoice, gNPitches, 128) // can't be lower than number of pitch shift voices
  gSpeedRatio@global:k init 1     // Speed ratio, 0.01 to 20
  gmode@global:k init 3           // Grain mode, 1 to 3: Reverse | Random | Forward
  gGSize@global:k = 0.05          // Grain size: Size, 0.01 to 1
  gGSize = portk(gGSize, porttime)
  gGSizeOS@global:k init 30       // Grain size: Gr size offset, 0 to 100
  att:k init 30                   // Grain size: Gr attack, 0 to 100
  dec:k init 30                   // Grain size: Gr decay, 0 to 100
  if (att + dec) > 100 then
  gatt@global:k = int(att * (100 / (att + dec)))
  gdec@global:k = int(dec * (100 / (att + dec)))
  else
  gatt = att
  gdec = dec
  endif
  gGap@global:k init 0            // Grain gap, 0 to 10
  gGapOS@global:k init 10         // Gap offset, 0 to 100
  gPitch1@global:k init 0         // Transpositions: Pitch 1, -24 to 24
  gPitch2@global:k init 0         // Transpositions: Pitch 2, -24 to 24
  gPitch3@global:k init 0         // Transpositions: Pitch 3, -24 to 24
  gPitch4@global:k init 0         // Transpositions: Pitch 4, -24 to 24
  gInskip@global:k init 0         // Start, 0 to 0.99
  gInskipOS@global:k init 0       // Start offset, 0 to 1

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
  gFileLen = filelen(gSfilepath)  // derive the number of channels (mono=1,stereo=2) in the sound file
  gtableL@global:i = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 1)
  if gchans == 2 then
  gtableR@global:i = ftgen(2, 0, 0, 1, gSfilepath, 0, 0, 2)
  endif
  gReady = 1                      // if no string has yet been loaded giReady will be zero

endin

instr 2                           // triggered by 'play/stop' button

  if gPlayStop == 0 then
  turnoff
  endif
  if gReady=1 then                // i.e. if a file has been loaded
  AttTim:i = 0.01                 // Attack time, 0 to 5
  RelTim:i = 0.05                 // Release time, 0.01 to 5
  if AttTim > 0 then              // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)  // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)        // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)           // interpolate and create a-rate envelope
  thd:i = 0
  Len:i = ftlen(gtableL) / sr
  iseed:i = 0
  fenv:i = 0

  if changed:k(gNVoice, gNPitches, gSpeedRatio, gmode, gGSizeOS, gatt, gdec, gGapOS, gPitch1, gPitch2, gPitch3, gPitch4, gInskip, gInskipOS) == 1 then
  reinit UPDATE
  endif
UPDATE:
  gskip:i = i(gInskip) * Len
  gskip_os:i = i(gInskipOS)
  length:i = Len - gskip

  if gchans == 1 then             // if mono...
  a1:a = granule(gAmp, i(gNVoice), i(gSpeedRatio), i(gmode) - 2, thd, gtableL, i(gNPitches), gskip, gskip_os, length, gGap, i(gGapOS), gGSize, i(gGSizeOS), i(gatt), i(gdec), iseed, semitone(i(gPitch1)), semitone(i(gPitch2)), semitone(i(gPitch3)), semitone(i(gPitch4)))
  a1 *= aenv
  outs a1, a1
  elseif gchans == 2 then         // otherwise, if stereo...
  a1 = granule(gAmp, i(gNVoice), i(gSpeedRatio), i(gmode) - 2, thd, gtableL, i(gNPitches), gskip, gskip_os, length, gGap, i(gGapOS), gGSize, i(gGSizeOS), i(gatt), i(gdec), iseed, semitone(i(gPitch1)), semitone(i(gPitch2)), semitone(i(gPitch3)), semitone(i(gPitch4)))
  a2:a = granule(gAmp, i(gNVoice), i(gSpeedRatio), i(gmode) - 2, thd, gtableR, i(gNPitches), gskip, gskip_os, length, gGap, i(gGapOS), gGSize, i(gGSizeOS), i(gatt), i(gdec), iseed, semitone(i(gPitch1)), semitone(i(gPitch2)), semitone(i(gPitch3)), semitone(i(gPitch4)))
  a1 *= aenv
  a2 *= aenv
  outs a1, a2
  endif
  rireturn
  endif

endin

instr 3                           // MIDI triggered instrument
  cps:i = cpsmidinn(p4)           // read in midi note data as cycles per second
  MidiRef:i = 60                  // MidiRef, 0 to 127
  FrqRatio:i = cps / cpsmidinn(MidiRef) // derive playback speed from note played in relation to a reference note (MIDI note 60 / middle C)
  amp:i = 1 * p5 / 127            // read in midi velocity (as a value within the range 0 - 1)

  if gReady=1 then                // i.e. if a file has been loaded
  AttTim:i = 0.01                 // Attack time, 0 to 5
  RelTim:i = 0.05                 // Release time, 0.01 to 5
  if AttTim > 0 then              // is amplitude envelope attack time is greater than zero...
  kenv:k = linsegr:k(0, AttTim, 1, RelTim, 0) // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
  else
  kenv = linsegr:k(1, RelTim, 0)  // create an amplitude envelope with a sustain and a release segment (senses realtime release)
  endif
  kenv = expcurve(kenv, 8)        // remap amplitude value with a more natural curve
  aenv:a = interp(kenv)           // interpolate and create a-rate envelope
  thd:i = 0
  Len:i = ftlen(gtableL) / sr
  iseed:i = 0
  fenv:i = 0

  gskip:i = i(gInskip) * Len
  gskip_os:i = i(gInskipOS)
  length:i = Len - gskip

  if gchans == 1 then             // if mono...
  a1:a = granule(gAmp, i(gNVoice), i(gSpeedRatio), i(gmode) - 2, thd, gtableL, i(gNPitches), gskip, gskip_os, length, gGap, i(gGapOS), gGSize, i(gGSizeOS), i(gatt), i(gdec), iseed, semitone(i(gPitch1)) * FrqRatio, semitone(i(gPitch2)) * FrqRatio, semitone(i(gPitch3)) * FrqRatio, semitone(i(gPitch4)) * FrqRatio)
  a1 *= aenv
  outs a1, a1
  elseif gchans == 2 then         // otherwise, if stereo...
  a1 = granule(gAmp, i(gNVoice), i(gSpeedRatio), i(gmode) - 2, thd, gtableL, i(gNPitches), gskip, gskip_os, length, gGap, i(gGapOS), gGSize, i(gGSizeOS), i(gatt), i(gdec), iseed, semitone(i(gPitch1)) * FrqRatio, semitone(i(gPitch2)) * FrqRatio, semitone(i(gPitch3)) * FrqRatio, semitone(i(gPitch4)) * FrqRatio)
  a2:a = granule(gAmp, i(gNVoice), i(gSpeedRatio), i(gmode) - 2, thd, gtableR, i(gNPitches), gskip, gskip_os, length, gGap, i(gGapOS), gGSize, i(gGSizeOS), i(gatt), i(gdec), iseed, semitone(i(gPitch1)) * FrqRatio, semitone(i(gPitch2)) * FrqRatio, semitone(i(gPitch3)) * FrqRatio, semitone(i(gPitch4)) * FrqRatio)
  a1 *= aenv
  a2 *= aenv
  outs a1, a2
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
