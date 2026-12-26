<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-hsboscil-synth-modern.csd: Octave Stacks: The Hsboscil Synth
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host
seed 0

// Author: Iain McCurdy (2012)

gsine@global:i = ftgen(0, 0, 131072, 10, 1) // a sine wave
goctfn@global:i = ftgen(0, 0, 1024, -19, 1, 0.5, 270, 0.5) // a hanning-type window
gsendL@global:a, gsendR@global:a init 0

opcode FreqShifter(ain:a, fshift:k, ifn:i):a
  // read in input arguments
  areal:a, aimag:a hilbert ain              // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  aFS:a = (mod1 - mod2)
  xout aFS                                  // send audio back to caller instrument
endop

instr 1                                     // read in widgets
  gamplfo@global:k init 2                   // Amplitude: Modulation shape, 1 to 4: sine | splines | S+H | square
  gbritelfo@global:k init 2                 // Brightness: Modulation shape, 1 to 4: sine | splines | S+H | square
  gChoMix@global:k init 1                   // Chorus: Mix, 0 to 1
  gChoDep@global:k init 0.01                // Chorus: Depth, 0 to 0.1
  gChoRte@global:k init 4                   // Chorus: Rate, 0 to 20
  gRvbMix@global:k init 0.3                 // Reverb: Mix, 0 to 1
  gRvbSize@global:k init 0.82               // Reverb: Size, 0 to 1
  gFShift@global:k init -1000               // Frequency shift, -1000 to 1000
  gNRte@global:k init 1000                  // Noise: Rate, 16 to 10000
  gNDep@global:k init 0.05                  // Noise: Depth, 0 to 1
  gpitchlfo@global:k init 1                 // Pitch modulation: Modulation shape, 1 to 4: sine | splines | S+H | square
  gPDel@global:k init 0                     // Pitch modulation: Delay, 0 to 2
  gPRis@global:k init 0.1                   // Pitch modulation: Rise, 0 to 2
  gPRte@global:k init 0                     // Pitch modulation: Rate, 0 to 16
  gPDep@global:k init 0                     // Pitch modulation: Depth, 0 to 1
endin

instr 2                                     // hsboscil instrument. MIDI notes are directed here.
  porttime:k = linseg:k(0, 0.001, 0.01)     // portamento time value rises quickly from zero to a held value
  amp:k init 0.3                            // Amplitude: Amplitude, 0 to 1
  AAtt:i = 0.3                              // Amplitude: Attack, 0 to 8
  ADec:i = 0.01                             // Amplitude: Decay, 0 to 8
  ASus:i = 0.5                              // Amplitude: Sustain, 0 to 1
  ARel:i = 0.3                              // Amplitude: Release, 0.01 to 8
  env:a = linsegr:a(0.001, AAtt + 0.001, 1, ADec + 0.001, ASus, ARel + 0.001, 0.001) // amplitude envelope
  ADel:i = 0                                // Amplitude: Delay, 0 to 2
  ARis:i = 0.1                              // Amplitude: Rise, 0 to 2
  ADep:k init 1                             // Amplitude: Depth, 0 to 1
  ARte:k init 4                             // Amplitude: Rate, 0 to 16
  brite:k = -2                              // Brightness: Brightness, -6 to 6
  brite = portk(brite, porttime)
  octcnt:k init 3                           // Brightness: Octave cents, 2 to 20
  BVelDep:i = 3                             // Brightness: Velocity, 0 to 6

  BAtt:i = 0.1                              // Brightness: Attack, 0 to 8
  BAttLev:i = 1                             // Brightness: Attack level, -6 to 6
  BDec:i = 0.1                              // Brightness: Decay, 0 to 8
  BSus:i = 0                                // Brightness: Sustain, -6 to 6
  BRel:i = 0.01                             // Brightness: Release, 0 to 8
  BRelLev:i = 0                             // Brightness: Release level, -4 to 4
  BEnv:k = linsegr:k(0, BAtt + 0.001, BAttLev, BDec + 0.001, BSus, BRel + 0.001, BRelLev) // 'brightness' envelope
  BDel:i = 0.5                              // Brightness: Delay, 0 to 2
  BRis:i = 1.5                              // Brightness: Rise, 0 to 4
  BDep:k init 2                             // Brightness: Depth, 0 to 6
  BRte:k init 4                             // Brightness: Rate, 0 to 30

  TRate:k init 0                            // Pitch modulation: Risset, -3 to 3

  basfreq:i = cpsmidinn(p4)                 // read MIDI note pitch

  trig:k = changed(octcnt)                  // if 'number of octaves' as defined by widget changes generate a trigger
  if trig == 1 then                         // if 'number of octaves' change trigger has been generated...
  reinit UPDATE                             // begin a reinitialisation pass from label 'update'
  endif                                     // end of conditional
UPDATE:                                     // label 'update'. reinitialisation pass begins from here

  // amplitude LFO
  depth:k = linseg:k(0, ADel + 0.001, 0, ARis + 0.001, 1) // depth of modulation envelope
  if gamplfo == 1 then
  ALFO:k = lfo:k((depth * ADep) / 2, ARte, 0) // LFO (sine)
  elseif gamplfo == 2 then
  ALFO = jspline:k((depth * ADep) / 2, ARte, ARte)
  elseif gamplfo == 3 then
  ALFO = randomh:k(-(depth * ADep) / 2, (depth * ADep) / 2, ARte)
  ALFO = port(ALFO, 0.001)                  // smooth out the clicks
  else
  ALFO = lfo:k((depth * ADep) / 2, ARte, 2) // LFO (bi-square)
  ALFO = port(ALFO, 0.001)                  // smooth out the clicks
  endif

  ALFO = (ALFO + 0.5) + (1 - ADep)          // offset and rescale LFO function

  // velocity to amplitude
  VelAmp:i = 0.2 + p5 * (1 - (0.2)) / 127   // read in MIDI note velocity as a value within the range 0.2 to 1

  // brightness LFO
  depth = linseg:k(0, BDel + 0.001, 0, BRis + 0.001, 1) // depth of modulation envelope
  if gbritelfo == 1 then
  BLFO:k = lfo:k(depth * BDep, BRte, 0)     // LFO (sine)
  elseif gbritelfo == 2 then
  BLFO = jspline:k(depth * BDep, BRte, BRte)
  elseif gbritelfo == 3 then
  BLFO = randomh:k(-depth * BDep, depth * BDep, BRte)
  BLFO = port(BLFO, 0.004)                  // smooth out the clicks
  else
  BLFO = lfo:k(depth * BDep, BRte, 2)       // LFO (bi-square)
  BLFO = port(BLFO, 0.004)                  // smooth out the clicks
  endif

  // velocity to brightness
  BVel:i = BVelDep * p5 / 127               // MIDI note velocity used to derive a value that will influence 'brightness'

  // noise
  knoise:k = gaussi:k(1, gNDep, gNRte)

  // risset
  Risset:k = lfo:k(1, TRate, 4)             // 'risset glissando' function

  // pitch modulation
  PDepth:k = linseg:k(0, i(gPDel) + 0.001, 0, i(gPRis) + 0.001, 1) // depth of modulation envelope
  if gpitchlfo == 1 then
  PLFO:k = lfo:k(gPDep * PDepth, gPRte, 0)  // LFO
  elseif gpitchlfo == 2 then
  PLFO = jspline:k(gPDep * PDepth, gPRte, gPRte)
  elseif gpitchlfo == 3 then
  PLFO = randomh:k(-gPDep * PDepth, gPDep * PDepth, gPRte)
  PLFO = port(PLFO, 0.002)                  // smooth out the clicks
  else
  PLFO = lfo:k(gPDep * PDepth, gPRte, 2)    // LFO (bi-square)
  PLFO = port(PLFO, 0.002)                  // smooth out the clicks
  endif

  aL:a = hsboscil(amp * ALFO * VelAmp, PLFO + Risset + knoise, brite + BEnv + BLFO + BVel, basfreq, gsine, goctfn, i(octcnt), rnd(1)) // CREATE AN hsboscil TONE FOR THE LEFT CHANNEL. RANDOM INITIAL PHASE CREATE STEREO EFFECT.
  aR:a = hsboscil(amp * ALFO * VelAmp, PLFO + Risset + knoise, brite + BEnv + BLFO + BVel, basfreq, gsine, goctfn, i(octcnt), rnd(1)) // CREATE AN hsboscil TONE FOR THE RIGHT CHANNEL. RANDOM INITIAL PHASE CREATE STEREO EFFECT.
  aL = aL * env                             // APPLY AMPLITUDE ENVELOPE TO AUDIO OUTPUT OF hsboscil
  aR = aR * env                             // APPLY AMPLITUDE ENVELOPE TO AUDIO OUTPUT OF hsboscil
  rireturn

  // frequency shifter
  if gFShift == 0 kgoto SKIP_FSHIFT         // if f.shift value = 0, bypass the effect
  FShift:k = portk(gFShift, porttime)
  aL = FreqShifter(aL, FShift, gsine)
  aR = FreqShifter(aR, FShift, gsine)
SKIP_FSHIFT:

  outs aL * 2.2, aR * 2.2                   // send audio to outputs
  gsendL = gsendL + aL
  gsendR = gsendR + aR
endin

instr 3                                     // Chorus effect
  if gChoMix == 0 goto SKIP_CHORUS
  porttime:k = linseg:k(0, 0.001, 1)
  porttime = porttime / gChoRte
  kdlt1:k = randomi:k(ksmps / sr, gChoDep, gChoRte, 1)
  kdlt1 = portk(kdlt1, porttime)
  adlt1:a = interp(kdlt1)
  cho1:a = vdelay(gsendL, adlt1 * 1000, 1 * 1000)

  kdlt2:k = randomi:k(ksmps / sr, gChoDep, gChoRte, 1)
  kdlt2 = portk(kdlt2, porttime)
  adlt2:a = interp(kdlt2)
  cho2:a = vdelay(gsendR, adlt2 * 1000, 1 * 1000)

  pan1:k = randomi:k(0, 1, gChoRte, 1)
  kpan2:k = randomi:k(0, 1, gChoRte, 1)
  a1L:a, a1R:a pan2 cho1, pan1
  a2L:a, a2R:a pan2 cho2, kpan2
  choL:a = a1L + a2L
  choR:a = a1R + a2R
  outs (choL * gChoMix) * 2.2, (choR * gChoMix) * 2.2

  gsendL = (gsendL + choL) * gRvbMix
  gsendR = (gsendR + choR) * gRvbMix
SKIP_CHORUS:
  gsendL = gsendL * gRvbMix
  gsendR = gsendR * gRvbMix
endin

instr 4                                     // reverb
  if gRvbMix == 0 goto SKIP_REVERB
  aL:a, aR:a reverbsc gsendL, gsendR, gRvbSize, 12000
  outs aL * 2.2, aR * 2.2
SKIP_REVERB:
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1 0 40
i 3 0 40
i 4 0 40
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
