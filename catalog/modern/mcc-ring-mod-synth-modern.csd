<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-ring-mod-synth-modern.csd: Two Sines and a Ring Modulator
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

zakinit 2, 2

// waveforms
gsine@global:i = ftgen(1, 0, 4096, 10, 1)
gwave2@global:i = ftgen(2, 0, 4096, 10, 1, 0.5)
gwave3@global:i = ftgen(3, 0, 4096, 10, 1, 1)

grnd@global:i = ftgen(4, 0, 512, 21, 6, 1)                // gaussian distribution

opcode FreqShifterSimple(sig:a, fshift:k, ifn:i):a        // simple frequency shifter
  // read in input arguments
  areal:a, aimag:a hilbert sig                            // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  res:a = (mod1 - mod2)                                   // mix outputs (inverted with respect to each other)
  xout res                                                // send audio back to caller instrument
endop

instr 2
  note:i = p4

  KybdNote:i = 64                                         // Scale: Note, 0 to 127
  KybdAmt:i = 3.5                                         // Scale: Amount, 0 to 5
  KybdScal:i = limit:i(1 + (((KybdNote - note) / 127) * KybdAmt), 0, 5) // scaling value

  DurScal:i = limit:i(1 + (((64 - note) / 127) * 3), 0.01, 5) // duration scaling (higher notes shorter, lower notes longer). No user control.

  NoteOS:i = table:i(note, grnd)                          // random fundemental offset value from table
  RndTune:i = 0.1                                         // Random: Fundamental, 0 to 10
  note += NoteOS * RndTune                                // add random offset

  SpecOS:i = table:i(note + 128, grnd)                    // spectral offset value from table
  RndSpec:i = 0.1                                         // Random: Spectrum, 0 to 10
  Spec:i = SpecOS * RndSpec                               // scale random value from table by GUI control

  VelAmt:i = 0.4                                          // Velocity: Amount, 0 to 1
  VelOS:i = 0                                             // Velocity: Offset, 0 to 1

  vel:i = (p5 / 127)^4                                    // velocity response shaped by being raised to the power of 4
  Dec:i = 2                                               // Osc 1: Decay, 0.01 to 12
  PDec:i = 0.2                                            // Osc 2: Decay, 0.001 to 1
  RDec:i = 0.1                                            // Modulation: Decay, 0.001 to 1
  Rel:i = 0.2                                             // Osc 1: Release, 0.01 to 12

  // frequency ratios
  if0:i = 1                                               // 1st partial (fundemental)
  if1:i = 3.37                                            // Osc 2: Ratio, 0.1 to 30
  imod:i = 2.77                                           // Modulation: Ratio, 0.1 to 30

  // amplitude envelopes
  SusLev:i = 0                                            // Global: Sustain level, 0 to 1
  SusLev += 0.0001
  env1:a = expsegr:a(1, Dec * DurScal, SusLev, Rel, 0.0001) // f0
  env2:a = expsegr:a(1, PDec * Dec * DurScal, SusLev, Rel, 0.0001) // f1
  env3:a = expsegr:a(1, RDec * Dec * DurScal, SusLev, Rel, 0.0001) // mod

  // envelope smoothing (specifically attack)
  AttTim:i = 0                                            // Attack: Time, 0 to 0.5
  AttSmooth:i = 0.5                                       // Attack: Smoothing, 0 to 1
  if AttTim > 0 then
  env1 = delay(env1, rnd(AttTim * 0.5) + (AttTim * 0.5))
  env2 = delay(env2, rnd(AttTim * 0.5) + (AttTim * 0.5))
  env3 = delay(env3, rnd(AttTim * 0.5) + (AttTim * 0.5))
  AttSmooth = cpsoct(8 - (AttSmooth * 7))
  env1 = tone(env1, AttSmooth)
  env2 = tone(env2, AttSmooth)
  env3 = tone(env3, AttSmooth)
  xtratim AttTim + Rel
  endif

  // partial oscillators
  part1:a = oscili:a((env1 - 0.0001) * 1, cpsmidinn(note) * if0, gsine) // fundemental oscillato
  part2:a = oscili:a((env2 - 0.0001) * ((vel * VelAmt) + VelOS) * KybdScal, cpsmidinn(note + Spec) * if1, gsine) // partial 2 will be doubly affected by velocity (see further down) thereby creating a velocity-timbre mapping

  // mixer
  mix:a = sum:a((part1 + part2) * vel * 0.3)              // mix the two main oscillators

  // ring modulation
  amod:a = poscil:a(env3, cpsmidinn(note + Spec) * imod, gsine) // ring modulation oscillators
  Level:i = 0.7                                           // Global: Level, 0 to 1
  mix = mix * Level * (1 - (amod * ((vel * VelAmt) + VelOS) * KybdScal)) // amount of ring modulation dependent upon velocity

  // detuning
  DtnRnd:i = 0                                            // Detune: Random, 0 to 100
  DtnMan:i = 0                                            // Detune: Manual, -50 to 50
  DtnVel:i = 0                                            // Detune: Velocity, 0 to 1
  if (DtnRnd > 0) || (DtnMan != 0) then
  FSfrq:i = table:i(note + 256, grnd)
  FSfrq = ntrpol:i(DtnMan + (FSfrq * DtnRnd), (DtnMan + (FSfrq * DtnRnd)) * vel, DtnVel)
  aFS:a = FreqShifterSimple(mix, FSfrq, gsine)
  mix = (mix + aFS) * 0.8
  endif

  SpatMix:i = 1                                           // Space: Mix, 0 to 1
  SpatWidth:i = 0.03                                      // Space: Width, 0.001 to 0.05
  DelL:i = 0.0001 + ((1 - (note / 127)) * SpatWidth)      // derive delay times according to note played
  DelR:i = 0.0001 + ((note / 127) * SpatWidth)
  aCL:a = comb(mix, 0.01, DelL)
  aCR:a = comb(mix, 0.01, DelR)
  aL:a = ntrpol:a(mix, aCL, SpatMix)                      // mix
  aR:a = ntrpol:a(mix, aCR, SpatMix)
  zawm aL, 1                                              // send to zak channels
  zawm aR, 2
endin

instr 3                                                   // output instrument (always on)
  aL:a = zar(1)
  aR:a = zar(2)
  LPF:k init 12000                                        // Global: High cut, 100 to 12000
  if LPF < 12000 then                                     // low pass filter if control is below maximum
  aL = butlp(aL, LPF)
  aR = butlp(aR, LPF)
  endif
  outs aL * 5.7, aR * 5.7
  zacl 1, 2                                               // clear zak channels
endin

instr 99

  preset:k init 1                                         // Global: Preset, 1 to 10: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10
  if changed(preset) == 1 then
  reinit UPDATE
  endif
UPDATE:
  if i(preset) == 1 then

  chnset 2, "Dec"
  chnset 0.2, "Rel"
  chnset 3.37, "PRat"
  chnset 0.2, "PDec"
  chnset 2.77, "MRat"
  chnset 0.2, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 0.4, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 0.1, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 0, "AttTim"
  chnset 0.5, "AttSmooth"
  chnset 0, "DtnRnd"
  chnset 0, "DtnMan"
  chnset 0, "DtnVel"
  chnset 12000, "LPF"
  chnset 0, "SusLev"
  elseif i(preset) == 2 then
  chnset 6.4, "Dec"
  chnset 0.2, "Rel"
  chnset 5.31, "PRat"
  chnset 0.2, "PDec"
  chnset 2.77, "MRat"
  chnset 0.2, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 0.4, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 0.1, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 1.5, "AttTim"
  chnset 0.82, "AttSmooth"
  chnset 14, "DtnRnd"
  chnset 0, "DtnMan"
  chnset 0, "DtnVel"
  chnset 12000, "LPF"
  chnset 0, "SusLev"
  elseif i(preset) == 3 then
  chnset 6.4, "Dec"
  chnset 0.2, "Rel"
  chnset 5.31, "PRat"
  chnset 0.2, "PDec"
  chnset 2.77, "MRat"
  chnset 0.2, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 0.4, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 0.1, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 0.001, "AttTim"
  chnset 0.15, "AttSmooth"
  chnset 25, "DtnRnd"
  chnset 0, "DtnMan"
  chnset 1, "DtnVel"
  chnset 12000, "LPF"
  chnset 0, "SusLev"
  elseif i(preset) == 4 then
  chnset 6.4, "Dec"
  chnset 2.3, "Rel"
  chnset 3.71, "PRat"
  chnset 0.09, "PDec"
  chnset 5.43, "MRat"
  chnset 0.09, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 1, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 10, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 0.5, "AttTim"
  chnset 1, "AttSmooth"
  chnset 25, "DtnRnd"
  chnset -5.6, "DtnMan"
  chnset 0.25, "DtnVel"
  chnset 3000, "LPF"
  chnset 0.12, "SusLev"
  elseif i(preset) == 5 then
  chnset 6.4, "Dec"
  chnset 0.5, "Rel"
  chnset 2.07, "PRat"
  chnset 0.2, "PDec"
  chnset 1.01, "MRat"
  chnset 0.34, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 1, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 0.1, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 0.005, "AttTim"
  chnset 0.38, "AttSmooth"
  chnset 25, "DtnRnd"
  chnset 0, "DtnMan"
  chnset 1, "DtnVel"
  chnset 12000, "LPF"
  chnset 0.13, "SusLev"
  elseif i(preset) == 6 then
  chnset 9.5, "Dec"
  chnset 0.2, "Rel"
  chnset 8, "PRat"
  chnset 0.2, "PDec"
  chnset 30, "MRat"
  chnset 0.2, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 0.9, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 0.1, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 0, "AttTim"
  chnset 0.5, "AttSmooth"
  chnset 8, "DtnRnd"
  chnset 0, "DtnMan"
  chnset 0.5, "DtnVel"
  chnset 1200, "LPF"
  chnset 0, "SusLev"
  elseif i(preset) == 7 then
  chnset 8, "Dec"
  chnset 0.2, "Rel"
  chnset 2, "PRat"
  chnset 0.18, "PDec"
  chnset 14, "MRat"
  chnset 0.15, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 0.9, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 0.1, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 0, "AttTim"
  chnset 0.5, "AttSmooth"
  chnset 8, "DtnRnd"
  chnset 0, "DtnMan"
  chnset 0.5, "DtnVel"
  chnset 1200, "LPF"
  chnset 0, "SusLev"
  elseif i(preset) == 8 then
  chnset 0.18, "Dec"
  chnset 0.2, "Rel"
  chnset 5.22, "PRat"
  chnset 1, "PDec"
  chnset 5.33, "MRat"
  chnset 1, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 0.9, "VelAmt"
  chnset 0, "VelOS"
  chnset 10, "RndTune"
  chnset 10, "RndSpec"
  chnset 60, "KybdNote"
  chnset 5, "KybdScal"
  chnset 0.08, "AttTim"
  chnset 0.24, "AttSmooth"
  chnset 100, "DtnRnd"
  chnset 3.6, "DtnMan"
  chnset 1, "DtnVel"
  chnset 12000, "LPF"
  chnset 0.18, "SusLev"
  elseif i(preset) == 9 then
  chnset 8, "Dec"
  chnset 0.2, "Rel"
  chnset 2, "PRat"
  chnset 0.4, "PDec"
  chnset 7.5, "MRat"
  chnset 0.009, "MDec"
  chnset 1, "SpatMix"
  chnset 0.05, "SpatWidth"
  chnset 1, "VelAmt"
  chnset 0, "VelOS"
  chnset 0.1, "RndTune"
  chnset 0.1, "RndSpec"
  chnset 64, "KybdNote"
  chnset 3.5, "KybdScal"
  chnset 0, "AttTim"
  chnset 0.5, "AttSmooth"
  chnset 8, "DtnRnd"
  chnset 0, "DtnMan"
  chnset 0.5, "DtnVel"
  chnset 1200, "LPF"
  chnset 0, "SusLev"
  elseif i(preset) == 10 then
  chnset 0.18, "Dec"
  chnset 0.2, "Rel"
  chnset 5.22, "PRat"
  chnset 1, "PDec"
  chnset 5.33, "MRat"
  chnset 1, "MDec"
  chnset 1, "SpatMix"
  chnset 0.03, "SpatWidth"
  chnset 0.9, "VelAmt"
  chnset 0, "VelOS"
  chnset 10, "RndTune"
  chnset 10, "RndSpec"
  chnset 60, "KybdNote"
  chnset 5, "KybdScal"
  chnset 0.322, "AttTim"
  chnset 0.24, "AttSmooth"
  chnset 100, "DtnRnd"
  chnset 3.6, "DtnMan"
  chnset 1, "DtnVel"
  chnset 12000, "LPF"
  chnset 0, "SusLev"
  endif
  rireturn
endin
</CsInstruments>
<CsScore>
i 3  0 40
i 99 0 40
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
