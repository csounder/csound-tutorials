<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-string-feedback-modern.csd: A String in Front of an Amplifier
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0                                         // random number generators seeded from system clock

gsendL@global:a, gsendR@global:a, grvbL@global:a, grvbR@global:a init 0 // initialise global variables to zero
gscal@global:i = ftgen(0, 0, 1024, -16, 1, 1024, 4, 8) // amplitude scaling used in 'overdrive' mechanism
gfbscl@global:i = ftgen(0, 0, 128, -27, 0, 1, 36, 1, 86, 3, 127, 3) // Feedback scaling function table. Higher notes need higher levels of feedback.

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)        // used to smooth GUI control movement
  plk:i = 0.1                                  // pluck position (largely irrelevant)
  amp:i = 1                                    // amplitude
  cps:i = cpsmidinn(p4)                        // midi note played (in cycles-per-second)
  num:i = p4                                   // midi note number
  fbscl:i = table:i(num, gfbscl)               // Feedback scaling. Higher notes need higher levels of feedback. This scaling function is defined earlier in a function table.
  sustain:k init 1                             // String: Sustain, 0.0001 to 1
  // krefl = 1-ksustain  ; string damping (derived from sustain value). Higher values = more damping. Range 0 - 1
  refl:k = 1 - sustain
  del:a init 0                                 // feedback signal from the modulating delay (initial value for the first pass)

  // pick-up position
  auto:k init 0                                // Pick-up: Auto
  if (auto == 0) then                          // if 'auto' button is off pick-up position is set manually
  pick:k = 0.1                                 // Pick-up: Position, 0 to 1
  pick = portk(pick, porttime)                 // smooth changes made to the value to prevent glitches
  else                                         // other 'Auto' pick-up position modulation mode is used
  PickposSpeed:k init 1                        // Pick-up: Speed, 0.001 to 8
  pick = rspline:k(0.01, 0.99, PickposSpeed, PickposSpeed * 2) // pick-up position created using a random spline method
  pick = limit:k(pick, 0.01, 0.99)             // contain possible values. (N.b. rspline will generate values beyond its given limits.)
  endif

  rel:i = 0.01                                 // Output: Release, 0.01 to 8
  InRel:a = linsegr:a(1, 0.001, 1, rel, 0)     // feedback signal release envelope
  adust:a = dust:a(0.1, 1)                     // generate a sparse crackle signal. This is used to help keep the string vibrating.

  fback:k init 0.8                             // String: Feedback, 0 to 8
  sig:a = repluck(plk, amp, cps, pick, refl, ((del * fback * fbscl) + ((grvbL + grvbR) * 0.1) + adust) * InRel) // vibrating string model

  // overdrive
  Drive:k init 0.25                            // String: Drive, 0 to 1
  trig:k = changed(Drive)                      // if 'Drive' knob is moved generate a trigger. Reinitialisation will be needed to refresh the 'clip' opcode.
  if (trig == 1) then                          // if 'Drive' knob has been moved...
  reinit UPDATE                                // reinitialise from 'UPDATE' label
  endif
UPDATE:                                        // a label. Reinitialise from here.
  ClipLev:i = 1 - (i(Drive) * 0.9)             // clip level remapped from 0 to 1 remapped to 1 to 0.1.
  sig = clip(sig, 0, ClipLev)                  // clip the audio signal
  igain:i = table:i(i(Drive), gscal, 1)        // get amplitude compensation value according to the current 'Drive' setting
  sig = sig * igain                            // compensate for gain loss
  rireturn

  // filtering
  LPF:k = 16                                   // String: Brightness, 1 to 32
  LPF = portk(LPF, porttime)                   // smooth changes
  LPF = limit:k(cps * LPF, 20, sr / 2)         // derive cycles-per-second filter cutoff value (and protect against out of range values which would cause the filter to 'blow up')
  sig = butlp(sig, LPF)                        // lowpass filter the signal
  HPF:k = 1                                    // String: Cut, 0 to 32
  HPF = portk(HPF, porttime)
  HPF = limit:k(cps * HPF, 1, sr / 2)
  sig = buthp(sig, HPF)

  // amplitude enveloping
  StrRel:i = 5                                 // Output: Str release, 0.1 to 15
  AmpEnv:a = expsegr:a(0.001, 0.1, 1, rel + StrRel, 0.001) // amplitude envelope (extend note duration a little beyond the when the feedback signal envelope ends)
  sig = sig * AmpEnv                           // apply amplitude envelope

  // delay (this controls how different harmonics are accentuated in the feedback process)
  speed:k init 0.1                             // Movement speed, 0.001 to 1
  DelMin:i = ksmps / sr                        // delay minimum...
  DelMax:i = 0.05                              // ...and maximum. These could maybe be brought out as GUI controls
  kdeltim:k = rspline:k(DelMin, DelMax, speed, speed * 2) // random spline for delay time (k-rate)
  kdeltim = limit:k(kdeltim, DelMin, DelMax)   // limit value (n.b. rspline will generate values beyond its given minimum and maximum)
  adeltim:a = interp(kdeltim)                  // interpolate to create a-rate verion for delay time (a-rate will give smoother results)
  del = vdelay(sig, adeltim * 1000, 1000)      // create modulating delay signal

  // stereo spatialisation - this gives the dry (unreverberated) signal some stereo width
  kdelL:k = rspline:k(0.001, 0.01, 0.05, 0.1)  // left channel spatialising delay
  kdelR:k = rspline:k(0.001, 0.01, 0.05, 0.1)  // right channel spatialising delay
  kdelL = limit:k(kdelL, 0.001, 0.01)          // limit left channel delay times (n.b. rspline will generate values beyond its given minimum and maximum)
  kdelR = limit:k(kdelR, 0.001, 0.01)          // limit right channel delay times (n.b. rspline will generate values beyond its given minimum and maximum)
  adelL:a = interp(kdelL)                      // create a-rate of left channel delay time version using interpolation
  adelR:a = interp(kdelR)                      // create a-rate of right channel delay time version using interpolation
  aL:a = vdelay(del, adelL * 1000, 10)         // delay signal left channel
  aR:a = vdelay(del, adelR * 1000, 10)         // delay signal right channel

  // create reverb send signals (stereo)
  level:k init 0.5                             // Output: Level, 0 to 1
  gsendL = gsendL + (aL * level)               // left channel reverb send signal accumulated with audio from this note
  gsendR = gsendR + (aR * level)               // right channel reverb send signal accumulated with audio from this note
endin

instr Reverb
  iComp:i = ftgen(0, 0, 1024, -16, 1, 1024, -6, 0.3)
  kGain:k init 1                               // Output: Gain, 1 to 10
  if kGain > 0 then
  kComp:k = table:k(((kGain - 1) / 9), iComp, 1)
  gsendL = tanh(gsendL * kGain) * kComp
  gsendR = tanh(gsendR * kGain) * kComp
  endif

  room:k init 0.85                             // Reverb: Room, 0.5 to 0.99
  grvbL, grvbR reverbsc gsendL, gsendR, room, 7000 // apply reverb
  DryLev:i = 0.1                               // dry signal level
  RvbLev:k init 0.1                            // Reverb: Distance, 0 to 1
  outs ((grvbL * RvbLev * 0.2) + (gsendL * DryLev * (1 - RvbLev))) * 13, ((grvbR * RvbLev * 0.2) + (gsendR * DryLev * (1 - RvbLev))) * 13
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i "Reverb" 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
