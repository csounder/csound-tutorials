<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-fibonacci-thunder-modern.csd: Thunder, Bowls and Pads in Fibonacci Time
// Richard Boulanger. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Global audio routing to master space
gToRevL@global:a init 0
gToRevR@global:a init 0

// ; INSTRUMENT 1: THE REVERBERANT SACRED GEOMETRY (Continuous Space)
instr 1999  // the end
  event_i "e", 0, 94
endin

instr 5
  // Massive, immersive space to push the synth lines deep into the background
  RevL:a, RevR:a reverbsc gToRevL, gToRevR, 0.96, 3000
  outs RevL * 1.7, RevR * 1.7

  // Clear the global bus
  gToRevL = 0
  gToRevR = 0
endin

// ; INSTRUMENT 2: THE IMMERSIVE NATURE BED (Strong & Rich Presence)
instr 6
  Dur:i = p3
  MasterEnv:k = linsegr:k(0, 8, 1, 13, 0)

  // Rich Ocean Waves
  SeaLFO:k = oscil:k(0.4, 0.06)
  Pink:a = pinkish(0.22 * (0.5 + (SeaLFO * 0.5)))
  White:a = noise(0.05 * (0.3 + (SeaLFO * 0.7)), 0)
  CutLPF:k = 250 + (SeaLFO * 400)
  WaveL:a = butterlp(Pink + White, CutLPF)
  WaveR:a = butterlp(Pink + White, CutLPF + 40)

  // Ethereal Solfeggio Wind
  WindNoise:a = pinkish(0.05)
  Wind1:a = reson(WindNoise, 417, 25, 1)
  Wind2:a = reson(WindNoise, 741, 20, 1)
  WindMix:a = balance((Wind1 + Wind2), WindNoise)

  // Fire
  Crackles:a = dust2:a(0.25, 7)
  TunedFire:a = reson(Crackles, 396, 15, 1)
  FireBal:a = balance(TunedFire, Crackles)
  Flames:a = butterlp(pinkish(0.12), 90)
  FireMix:a = Flames + FireBal

  // High Shimmer Crickets
  CrickNoise:a = noise(0.008, 0)
  Clk:k = metro(20)
  CrickPulse:k = linseg:k(0, 0.002, 1, 0.003, 0)
  CrickGated:a = CrickNoise * (Clk * CrickPulse)
  CrickTune:a = reson(CrickGated, 852, 10, 1)
  CrickBal:a = balance(CrickTune, CrickGated)

  // Output a rich, clean environment
  aL:a = (WaveL + WindMix * 0.5 + FireMix * 0.4 + CrickBal * 0.3) * MasterEnv
  aR:a = (WaveR + WindMix * 0.5 + FireMix * 0.3 + CrickBal * 0.5) * MasterEnv
  outs aL * 1.7, aR * 1.7
endin

// ; INSTRUMENT 3: DISTANT THUNDER (Gently Tamed to Eliminate Out-of-Range Audio)
instr 7
  // Generous long, soft envelope window
  Env:k = linseg:k(0, 1.5, 1, 4, 0.15, 9.5, 0)

  // Scaled down basic textures radically to prevent internal distortion
  Rumble:a = dust2:a(0.3, 25)
  Body:a = pinkish(0.15)
  aSum:a = Rumble + Body

  // Strictly low-pass to extract sub-bass energy
  LowThun:a = butterlp(aSum, 70)
  Thunder:a = LowThun * Env

  // Safe master scaling directly to stereo outputs
  outs (Thunder * 0.12) * 1.7, (Thunder * 0.08) * 1.7

  // Balanced send down into the global reverb matrix
  gToRevL = gToRevL + (Thunder * 0.25)
  gToRevR = gToRevR + (Thunder * 0.22)
endin

// ; instrument 4: distant glockenspiel / sacred pedal accents
instr 8
  Freq:i = p4
  Env:k = expseg:k(0.001, 0.01, 0.03, p3 - 0.01, 0.001)
  Sine:a = poscil:a(Env, Freq)
  kPan:k = oscil:k(0.5, 0.08)

  gToRevL = gToRevL + (Sine * (0.5 + kPan))
  gToRevR = gToRevR + (Sine * (0.5 - kPan))
endin

// ; instrument 5: the distant, drifting fibonacci synth voice
instr 10
  VoiceID:i = p4
  CarNum:i = p5
  ModNum:i = p6
  MaxIndex:i = p7
  Dur:i = p3

  AmpEnv:k = linsegr:k(0, 13, 0.006, 21, 0)

  // Step Sequencer Logic (Calculated safely at k-rate)
  if VoiceID == 1 then
  TargetFreq:k = linseg:k(396, 55, 396, 13, 417, 89, 417, 13, 528, 207, 528)
  elseif VoiceID == 2 then
  TargetFreq = linseg:k(528, 89, 528, 13, 396, 55, 396, 13, 639, 207, 639)
  else
  TargetFreq = linseg:k(639, 34, 639, 13, 741, 144, 741, 13, 852, 173, 852)
  endif

  Freq:k = portk(TargetFreq, 13.0)

  // Timbral Index Evolution
  IndEnv:k = linseg:k(0, Dur / 2, 1.0, Dur / 2, 0)
  Index:k = 1.0 + (IndEnv * (MaxIndex - 1.0))

  ModFreq:k = Freq * (ModNum / CarNum)
  ModDev:k = Index * ModFreq

  // Stereo Multi-Voice Engine
  ModL:a = poscil:a(ModDev, ModFreq + 0.15)
  CarL:a = poscil:a(AmpEnv, Freq + ModL)

  ModR:a = poscil:a(ModDev, ModFreq - 0.15)
  CarR:a = poscil:a(AmpEnv, Freq + ModR)

  // Soft Moog Filter Sweep
  Cutoff:k = Freq * (1.2 + (IndEnv * 1.5))
  FilterL:a = moogladder(CarL, Cutoff, 0.25)
  FilterR:a = moogladder(CarR, Cutoff, 0.25)

  // Route exclusively into the deep background reverb pool
  gToRevL = gToRevL + FilterL
  gToRevR = gToRevR + FilterR
endin

// ; instrument 6: the grounding low bass anchor
instr 11
  Amp:k = linsegr:k(0, 13, 0.025, 21, 0)

  // Bass note shifts beautifully from 132Hz to 176Hz halfway through the piece
  Freq:k = linseg:k(132, 144, 132, 13, 176, 144, 176)

  Bass:a = poscil:a(Amp, Freq)

  gToRevL = gToRevL + (Bass * 0.5)
  gToRevR = gToRevR + (Bass * 0.5)
endin
</CsInstruments>
<CsScore>
i 1999 0 94  // stops after 94 seconds
// The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
// the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
// Master score: explicit fibonacci temporal orchestration

// Continuous Environmental Systems
i 5 0 90
i 6 0 75.4

// Deep Bass Movement
i 11 0 75.4

// Distant Thunder Points (Fibonacci Structural Nodes)
i 7 4.2  15
i 7 11   15
i 7 28.8 15
i 7 46.6 15
i 7 75.4 15

//  Pedal Accent Bells
i 8 6.8   8      528
i 8 17.8  8      639
i 8 46.6  8      741

// Distant Drifting Fibonacci Pad Matrix Block
//  Opcode  Inst  Start   Dur   VoiceID   CarRatio  ModRatio  MaxIndex
i 10 0 75.4 1 2 3 2
i 10 0 75.4 2 3 5 2
i 10 0 75.4 3 5 8 2
</CsScore>
</CsoundSynthesizer>
