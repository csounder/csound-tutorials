<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-gbuzz-synth-modern.csd: Gbuzz Synth
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host
seed 0

// Author: Iain McCurdy (2012)

gcos@global:i = ftgen(0, 0, 131072, 9, 1, 1, 90) // function table that stores a single cycle of a cosine wave
gsine@global:i = ftgen(0, 0, 131072, 10, 1) // a sine wave. used by the lfos.
gwave@global:i = ftgen(999, 0, 131073, 10, 1, 0, 1) // user waveform

gsendL@global:a, gsendR@global:a init 0

// function table used to re-map the relationship between velocity and attack time
gattscl@global:i = ftgen(0, 0, 128, -16, 2, 128, -10, 0.005)
gNAttScl@global:i = ftgen(0, 0, 128, -16, 8, 128, -4, 0.25)

gactive@global:k init 0              // Will contain number of active instances of instr 3 when legato mode is chosen. NB. notes in release stage will not be regarded as active.

opcode FreqShifter(ain:a, fshift:k, ifn:i):a
  // read in input arguments
  areal:a, aimag:a hilbert ain       // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  aFS:a = (mod1 - mod2)
  xout aFS                           // send audio back to caller instrument
endop

opcode SsplinePort, k, KkkO          // define opcode
  num:k, porttime:k, curve:k, opt:i xin // read in input arguments
  kout:k init i(num)                 // initialise to output value (portamento applied value)
  trig:k = changed(num)              // ...generate a trigger is a new note number is generated (from instr. 1)
  if trig=1 then                     // if a new (legato) note has been pressed
  reinit S_CURVE                     // begin a reinitialisation pass from label
  endif                              // end of conditional branch
S_CURVE:                             // a label. reinitialisation begins from here.
  if opt != 0 then                   // if absolute/proportional switch is on... (i.e. proportional)
  idiff:i = 1 + abs(i(num) - i(kout)) // absolute difference between old note and new note in steps (+ 1)
  porttime = porttime * idiff        // scale portamento time according to the note gap
  endif                              // end of conditional branch
  mid:i = i(kout) + ((i(num) - i(kout)) / 2) // spline mid point value
  sspline:i = ftgentmp(0, 0, 4096, -16, i(kout), 4096 * 0.5, i(curve), mid, (4096 / 2) - 1, -i(curve), i(num)) // generate 's' spline
  spd:k = i(porttime) / porttime     // pointer speed as a ratio (with reference to the original duration)
  ptr:k = 0                          // pointer initial value
  kout = tablei:k(ptr, sspline)      // read value from table
  ptr = limit:k(ptr + ((ftlen(sspline) / (i(porttime) * kr)) * spd), 0, ftlen(sspline) - 1) // increment the pointer by the required number of table points in one control cycle and limit it between first and last table point - final value will be held if pointer attempts to exceed table duration
  rireturn                           // return from reinitialisation pass
  xout kout                          // send portamentoed values back to caller instrument
endop

instr 1                              // read in widgets
  porttime:k = linseg:k(0, 0.001, 0.05)

  gmul@global:k init 0.1             // Main: Power, 0 to 0.97
  gklh@global:k init 3               // Main: Lowest, 1 to 40
  gknh@global:k init 10              // Main: Number, 1 to 200
  gjitter@global:k init 0.4          // Main: Jitter, 0 to 1
  gwaveform@global:k init 3          // Main: Waveform, 1 to 3: cosine | sine | user
  goctave@global:k init 0            // Main: Octave, -8 to 8
  gpart1@global:k init 1             // Main: Partial 1
  gpart2@global:k init 0             // Main: Partial 2
  gpart3@global:k init 1             // Main: Partial 3
  gpart4@global:k init 0             // Main: Partial 4
  gpart5@global:k init 0             // Main: Partial 5
  gpart6@global:k init 0             // Main: Partial 6
  gpart7@global:k init 1             // Main: Partial 7
  gpart8@global:k init 0             // Main: Partial 8
  gpart9@global:k init 0             // Main: Partial 9
  gpart10@global:k init 1            // Main: Partial 10
  gpart11@global:k init 1            // Main: Partial 11
  gpart12@global:k init 0            // Main: Partial 12
  trig:k = changed(gpart1, gpart2, gpart3, gpart4, gpart5, gpart6, gpart7, gpart8, gpart9, gpart10, gpart11, gpart12)
  if trig == 1 then
  reinit USER_WAVEFORM
  endif
USER_WAVEFORM:
  gwave = ftgen(999, 0, 131073, 10, i(gpart1), i(gpart2), i(gpart3), i(gpart4), i(gpart5), i(gpart6), i(gpart7), i(gpart8), i(gpart9), i(gpart10), i(gpart11), i(gpart12)) // user waveform
  rireturn

  gmonopoly@global:k init 1          // Polyphony: On
  gLegTim@global:k init 0.05         // Polyphony: Legato time, 0.01 to 15
  gPortMode@global:k init 1          // Polyphony: Mode, 1 to 2: Fixed | Proportional

  gpan@global:k init 0.5             // Main: Pan, 0 to 1
  glevel@global:k init 10            // Main: Level, 0 to 20
  gRvbMix@global:k init 0.3          // Reverb: Mix, 0 to 1
  gRvbSize@global:k init 0.7         // Reverb: Size, 0.3 to 1

  gMAtt@global:k init 0.01           // Multiplier envelope: Attack, 0 to 8
  gMLev@global:k init 0.6            // Multiplier envelope: Level, 0 to 1
  gMDec@global:k init 3              // Multiplier envelope: Decay, 0 to 8
  gMSus@global:k init 0              // Multiplier envelope: Sustain, 0 to 1
  gMRel@global:k init 0.1            // Multiplier envelope: Release, 0 to 8

  gAAtt@global:k init 0              // Amplitude envelope: Attack, 0 to 8
  gALev@global:k init 1              // Amplitude envelope: Level, 0 to 1
  gADec@global:k init 3              // Amplitude envelope: Decay, 0 to 8
  gASus@global:k init 0              // Amplitude envelope: Sustain, 0 to 1
  gARel@global:k init 0.05           // Amplitude envelope: Release, 0 to 8

  gLowCutOnOff@global:k init 0       // Low cut: On
  gLowCut@global:k init 0            // Low cut: Cut, 0 to 30
  gLowPoles@global:k init 2          // Low cut: Poles, 2 to 30
  gHighCutOnOff@global:k init 1      // High cut: On
  gHighCut@global:k init 7           // High cut: Cut, 1 to 100
  gHighPoles@global:k init 8         // High cut: Poles, 2 to 30

  gmod@global:k init 0.7             // Modulation: Depth, 0 to 1
  gVDel@global:k init 0              // Modulation: Delay, 0 to 4
  gVRis@global:k init 1.5            // Modulation: Rise, 0 to 5
  gVRate@global:k init 2.7           // Modulation: Rate, 0 to 30
  gVRatRnd@global:k init 0.5         // Modulation: Rate random, 0 to 2
  gVibDep@global:k init 0.2          // Modulation: Vibrato depth, 0 to 1
  gTremDep@global:k init 0.3         // Modulation: Tremolo depth, 0 to 0.5
  gToneDep@global:k init 0           // Modulation: Tone depth, 0 to 4

  gNoiseAmp@global:k init 0          // Noise: Depth, 0 to 300
  gNoiseDamp@global:k init 1000      // Noise: Damp, 15 to 10000

  gPBend@global:k init 0             // PBend, -1 to 1
  MOUSE_DOWN_LEFT:k = chnget:k("MOUSE_DOWN_LEFT")
  Off:k init 0
  if trigger(MOUSE_DOWN_LEFT, 0.5, 1) == 1 then
  chnset Off, "PBend"
  endif
  gBendRange@global:k init 12        // Bend range, 1 to 24
  gPchBend@global:k = portk((gPBend) * gBendRange, porttime)
endin

instr 2                              // triggered via MIDI
  gNoteTrig@global:k init 1          // at the beginning of a new note set note trigger flag to '1'
  inum:i = p4                        // read in midi note number
  gvel@global:i = veloc(0, 1)        // read in midi note velocity
  gnum@global:k = inum               // update a global krate variable for note pitch

  if i(gmonopoly) == 0 then          // if we are *not* in legato mode...

  // METHOD 1: calling sub-instruments using event_1, fractional p1s and turnoff2s. (problematic on windows)
  // event_i    "i",p1+1+(inum*0.001),0,-1,inum        ; call sound producing instr
  // krel    release                        ; release flag (1 when note is released, 0 otherwise)
  // if krel==1 then                    ; when note is released...
  // turnoff2    p1+1+(inum*0.001),4,1            ; turn off the called instrument
  // endif                            ; end of conditional

  // METHOD 2: using subinstr (problematic on windows and mac)
  // a1,a2    subinstr    3,inum
  // outs        a1,a2

  // METHOD 3: all instr code within the same instrument (the safest option on windows and mac, if rather inelegant)
  porttime:k = linseg:k(0, 0.001, 1) // portamento time function rises quickly from zero to a held value
  glisstime:k = porttime * gLegTim   // scale portamento time function with value from GUI knob widget

  // modulation
  rate:k = randomi:k(gVRate - gVRatRnd, gVRate + gVRatRnd, 1, 1)
  ModRise:k = linseg:k(0, i(gVDel) + 0.0001, 0, i(gVRis) + 0.0001, 1)
  mod:k = lfo:k(gmod * ModRise, rate, 0)

  porttime = linseg:k(0, 0.001, 1)   // create a function that rises rapidly from zero to a fixed value that will be used for portamento time

  // pitch jitter (this will be used to add human-player realism)
  // amp             | min_freq. | max_freq
  PitchJit:k = jitter(0.05 * gjitter * 4, 1, 20)

  // amplitude jitter (this will be used to add human-player realism)
  // amp            | min_freq. | max_freq
  AmpJit:k = jitter(0.1 * gjitter * 4, 0.2, 1)
  AmpJit = AmpJit + 1                // offset so it modulates about '1' instead of about zero

  knum:k = inum + PitchJit           // derive k-rate note number value incorporating pitch bend, vibrato, and pitch jitter

  // oscillator
  mul:k = portk(gmul, porttime * 0.1)
  // kMulEnv    linsegr  0, i(gkMAtt)+0.0001, i(gkMLev), i(gkMDec)+0.0001, i(gkMSus), i(gkMRel)+0.0001, 0
  MulEnv:k = expsegr:k(0.001, i(gMAtt) + 0.0001, i(gMLev) + 0.001, i(gMDec) + 0.0001, i(gMSus) + 0.001, i(gMRel) + 0.0001, 0.001)
  MulEnv = MulEnv + 0.001            // offset
  mul = mul + MulEnv + (mod * gToneDep)
  mul = limit:k(mul, 0, 0.9)
  knum = knum + gPchBend + (mod * gVibDep)
  ifn:i = (i(gwaveform) < 3 ? (gcos + i(gwaveform) - 1) : gwave)
  knum = knum + (goctave * 12)
  sig:a = gbuzz((AmpJit * 0.1) * (1 + (mod * gTremDep * 0.9)), cpsmidinn(limit(knum, 0, 127)), gknh, gklh, mul, ifn) // gicos+i(gkwaveform)-1

  // noise
  NoiseAmp:k = expcurve(mul, 40)
  NoiseAmp = scale(NoiseAmp, 2, 0.1)
  anoise:a = gauss:a(NoiseAmp * gNoiseAmp)
  anoise = butlp(anoise, gNoiseDamp)
  sig = sig * (1 + anoise)

  // low cut / high cut filters
  // filter
  if gLowCutOnOff=1 then
  LowCut:k = portk(gLowCut, porttime * 0.1)
  LowCut = limit:k(cpsmidinn(limit(knum, 0, 127)) * LowCut, 20, sr / 2)
  trig:k = changed(gLowPoles)
  if trig=1 then
  reinit RESTART_LOWCUT
  endif
RESTART_LOWCUT:
  sig = clfilt(sig, LowCut, 1, i(gLowPoles))
  rireturn
  endif
  if gHighCutOnOff == 1 then
  HighCut:k = portk(gHighCut, porttime * 0.1)
  HighCut = limit:k(cpsmidinn(limit(knum, 0, 127)) * HighCut, 20, sr / 2)
  trig = changed(gHighPoles)
  if trig=1 then
  reinit RESTART_HIGHCUT
  endif
RESTART_HIGHCUT:
  sig = clfilt(sig, HighCut, 0, i(gHighPoles))
  rireturn
  endif

  env:a = linsegr:a(0, i(gAAtt) + 0.0001, i(gALev), i(gADec), i(gASus), i(gARel), 0) // amplitude envelope
  sig = sig * env
  level:k = portk(glevel, porttime * 0.1)
  kpan:k = portk(gpan, porttime * 0.1)
  RvbMix:k = portk(gRvbMix, porttime * 0.1)
  aL:a, aR:a pan2 sig * level, kpan  // scale amplitude level and create stereo panned signal
  outs (aL * (1 - gRvbSize)) * 2.8, (aR * (1 - gRvbSize)) * 2.8 // send audio to the outputs
  gsendL = gsendL + aL * RvbMix
  gsendR = gsendR + aR * RvbMix

  else                               // otherwise... (i.e. legato mode)
  // iactive    active p1+1                ;check to see if there is already a note active...
  iactive:i = i(gactive)             // number of active notes of instr 3 (note in release are disregarded)
  if iactive == 0 then               // ...if no notes are active
  event_i "i", p1 + 1, 0, -1         // ...start a new held note
  endif
  endif
endin

instr 3                              // gbuzz instrument. MIDI notes are directed here.
  porttime:k = linseg:k(0, 0.001, 1) // portamento time function rises quickly from zero to a held value
  glisstime:k = porttime * gLegTim   // scale portamento time function with value from GUI knob widget

  // modulation
  rate:k = randomi:k(gVRate - gVRatRnd, gVRate + gVRatRnd, 1, 1)
  if gNoteTrig == 1 then
  reinit RESTART_MOD_ENV
  endif
RESTART_MOD_ENV:
  ModRise:k = linseg:k(0, i(gVDel) + 0.0001, 0, i(gVRis) + 0.0001, 1)
  mod:k = lfo:k(gmod * ModRise, rate, 0)
  rireturn
  gNoteTrig = 0                      // reset new-note trigger (in case it was '1')

  if i(gmonopoly) == 1 then          // if we are in legato mode...
  rel:k = release()                  // sense when note has been released
  gactive = 1 - rel                  // if note is in release, gkactive=0, otherwise =1
  num:k = SsplinePort(gnum, glisstime, 1, i(gPortMode) - 1)
  kactive:k = active:k(p1 - 1)       // ...check number of active midi notes (previous instrument)
  if kactive == 0 then               // if no midi notes are active...
  turnoff                            // ... turn this instrument off
  endif
  else                               // otherwise... (polyphonic / non-legato mode)
  num = p4                           // pitch equal to the original note pitch
  endif
  vel:i = gvel

  // pitch jitter (this will be used to add human-player-like instability)
  // amp             | min_freq. | max_freq
  PitchJit:k = jitter(0.05 * gjitter * 4, 1, 20)

  // amplitude jitter (this will be used to add human-player-like instability)
  // amp            | min_freq. | max_freq
  AmpJit:k = jitter(0.1 * gjitter * 4, 0.2, 1)
  AmpJit = AmpJit + 1                // offset so it modulates about '1' instead of about zero

  num = num + PitchJit               // derive k-rate note number value incorporating pitch bend, vibrato, and pitch jitter

  // oscillator
  mul:k = portk(gmul, porttime * 0.1)
  // kMulEnv     linsegr    0, i(gkMAtt)+0.0001, i(gkMLev), i(gkMDec)+0.0001, i(gkMSus), i(gkMRel)+0.0001, 0
  MulEnv:k = expsegr:k(0.001, i(gMAtt) + 0.0001, i(gMLev) + 0.001, i(gMDec) + 0.0001, i(gMSus) + 0.001, i(gMRel) + 0.0001, 0.001)
  MulEnv = MulEnv + 0.001            // offset
  mul = mul + MulEnv + (mod * gToneDep)
  mul = limit:k(mul, 0, 0.9)
  num = num + gPchBend + (mod * gVibDep)
  ifn:i = (i(gwaveform) < 3 ? (gcos + i(gwaveform) - 1) : gwave)
  sig:a = gbuzz((AmpJit * 0.1) * (1 + (mod * gTremDep * 0.9)), cpsmidinn(limit(num + (goctave * 12), 0, 127)), gknh, gklh, mul, ifn) // gicos+i(gkwaveform)-1

  // noise
  NoiseAmp:k = expcurve(mul, 40)
  NoiseAmp = scale(NoiseAmp, 2, 0.1)
  anoise:a = gauss:a(NoiseAmp * gNoiseAmp)
  anoise = butlp(anoise, gNoiseDamp)
  sig = sig * (1 + anoise)

  // low cut / high cut filters
  // filter
  if gLowCutOnOff=1 then
  LowCut:k = portk(gLowCut, porttime * 0.1)
  LowCut = limit:k(cpsmidinn(limit(num, 0, 127)) * LowCut, 20, sr / 2)
  trig:k = changed(gLowPoles)
  if trig=1 then
  reinit RESTART_LOWCUT
  endif
RESTART_LOWCUT:
  sig = clfilt(sig, LowCut, 1, i(gLowPoles))
  endif
  if gHighCutOnOff == 1 then
  HighCut:k = portk(gHighCut, porttime * 0.1)
  HighCut = limit:k(cpsmidinn(limit(num, 0, 127)) * HighCut, 20, sr / 2)
  trig = changed(gHighPoles)
  if trig=1 then
  reinit RESTART_HIGHCUT
  endif
RESTART_HIGHCUT:
  sig = clfilt(sig, HighCut, 0, i(gHighPoles))
  rireturn
  endif

  env:a = linsegr:a(0, i(gAAtt) + 0.0001, i(gALev), i(gADec), i(gASus), i(gARel), 0) // amplitude envelope
  sig = sig * env
  level:k = portk(glevel, porttime * 0.1)
  kpan:k = portk(gpan, porttime * 0.1)
  RvbMix:k = portk(gRvbMix, porttime * 0.1)
  aL:a, aR:a pan2 sig * level, kpan  // scale amplitude level and create stereo panned signal
  outs (aL * (1 - gRvbSize)) * 2.8, (aR * (1 - gRvbSize)) * 2.8 // send audio to the outputs
  gsendL = gsendL + aL * RvbMix
  gsendR = gsendR + aR * RvbMix
endin

instr 5                              // reverb
  if gRvbMix == 0 kgoto SKIP_REVERB
  aL:a, aR:a reverbsc gsendL, gsendR, gRvbSize, 12000
  outs aL * 2.8, aR * 2.8
  clear gsendL, gsendR
SKIP_REVERB:
endin
</CsInstruments>
<CsScore>
i 1 0 14  // read widgets
i 5 0 14  // reverb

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
