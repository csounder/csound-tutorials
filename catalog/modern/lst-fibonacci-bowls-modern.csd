<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-fibonacci-bowls-modern.csd: Pads, Low Tone and Crystal Bowls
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
  // Ultra-rich, immersive space to meld nature and the FM sidebands
  RevL:a, RevR:a reverbsc gToRevL, gToRevR, 0.96, 3500
  outs RevL * 0.4, RevR * 0.4

  // Clear the global bus
  gToRevL = 0
  gToRevR = 0
endin

// ; INSTRUMENT 2: THE ECO-SOUNDSCAPE (Sea, Filtered Wind, Crickets, Fire)
instr 6
  Dur:i = p3
  MasterEnv:k = linsegr:k(0, 8, 1, 13, 0)

  // Balanced Nature Bed (Lowered slightly to let pads breathe)
  SeaLFO:k = oscil:k(0.4, 0.06)
  Pink:a = pinkish(0.08 * (0.5 + (SeaLFO * 0.5)))
  White:a = noise(0.02 * (0.3 + (SeaLFO * 0.7)), 0)
  CutLPF:k = 200 + (SeaLFO * 400)
  WaveL:a = butterlp(Pink + White, CutLPF)
  WaveR:a = butterlp(Pink + White, CutLPF + 30)

  // Filtered Wind (Softer, airier)
  WindNoise:a = pinkish(0.02)
  Wind1:a = reson(WindNoise, 417, 30, 1)
  Wind2:a = reson(WindNoise, 741, 25, 1)
  WindMix:a = balance((Wind1 + Wind2), WindNoise)

  // Sacramental Fire
  Crackles:a = dust2:a(0.15, 6)
  TunedFire:a = reson(Crackles, 396, 15, 1)
  FireBal:a = balance(TunedFire, Crackles)
  Flames:a = butterlp(pinkish(0.05), 90)
  FireMix:a = Flames + FireBal

  // Output the organic soundstage
  aL:a = (WaveL + WindMix * 0.3 + FireMix * 0.2) * MasterEnv
  aR:a = (WaveR + WindMix * 0.3 + FireMix * 0.15) * MasterEnv
  outs aL * 0.4, aR * 0.4
endin

// ; INSTRUMENT 3: DISTANT FIBONACCI THUNDER (Low-frequency soft booms)
instr 7
  // Long, natural decay envelope for a rolling thunder clap
  Env:k = linseg:k(0, 0.5, 1, 4, 0.3, 8, 0)

  // Generate dense rumble using dust and pink noise
  Rumble:a = dust2:a(0.8, 40)
  Body:a = pinkish(0.4)

  // Steep low-pass filter at 80Hz removes all harshness, leaving a distant "boom"
  Thunder:a = butterlp((Rumble + Body) * Env, 80)

  // Pan slightly left-heavy for spatial realism
  outs (Thunder * 0.25) * 0.4, (Thunder * 0.15) * 0.4

  // Send heavily into the reverb pool to give it massive environmental distance
  gToRevL = gToRevL + (Thunder * 0.8)
  gToRevR = gToRevR + (Thunder * 0.7)
endin

// ; instrument 4: sacred crystal bowls / pedal enhancer
instr 8
  Freq:i = p4
  // Pure, glass-like striking envelope
  Env:k = expseg:k(0.001, 0.01, 0.05, p3 - 0.01, 0.001)

  // Pure sine wave with zero modulation to inject crystalline clarity
  Sine:a = poscil:a(Env, Freq)

  // Subtle panning LFO
  kPan:k = oscil:k(0.5, 0.1)

  gToRevL = gToRevL + (Sine * (0.5 + kPan))
  gToRevR = gToRevR + (Sine * (0.5 - kPan))
endin

// ; instrument 5: the moving bass & fibonacci FM-pad
instr 10
  Freq:i = p4
  CarNum:i = p5
  ModNum:i = p6
  MaxIndex:i = p7
  Dur:i = p3

  // 1. Golden Ratio Envelope: 13-second luxury fade-in, 21-second release
  AmpEnv:k = linsegr:k(0, 13, 0.05, 21, 0)

  // 2. Tamed Timbral Evolution (Keeps indices lower for a warmer, velvet tone)
  IndEnv:k = linseg:k(0, Dur / 2, 1.0, Dur / 2, 0)
  Index:k = 1.0 + (IndEnv * (MaxIndex - 1.0))

  // 3. Math-Locked Dual Modulator Calculations
  ModFreq:i = Freq * (ModNum / CarNum)
  ModDev:k = Index * ModFreq

  // Left Channel Voice Engine
  ModL:a = poscil:a(ModDev, ModFreq + 0.1)
  CarL:a = poscil:a(AmpEnv, Freq + ModL)

  // Right Channel Voice Engine
  ModR:a = poscil:a(ModDev, ModFreq - 0.1)
  CarR:a = poscil:a(AmpEnv, Freq + ModR)

  // 4. Warm Dynamic Filter Sweep
  Cutoff:k = Freq * (1.2 + (IndEnv * 1.5))
  FilterL:a = moogladder(CarL, Cutoff, 0.15)
  FilterR:a = moogladder(CarR, Cutoff, 0.15)

  // Route the shifting pads entirely into the stereo reverb pool
  gToRevL = gToRevL + FilterL
  gToRevR = gToRevR + FilterR
endin

// ; instrument 6: evolving sub-bass anchor
instr 11
  // Ultra-smooth amplitude envelope
  Amp:k = linsegr:k(0, 8, 0.06, 13, 0)

  // The bass note shifts cleanly between 132 Hz and 176 Hz halfway through
  Freq:k = linseg:k(132, p3 / 2, 132, 2, 176, p3 / 2, 176)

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

// Continuous Systems
i 5 0 90  // Reverb matrix
i 6 0 75.4  // Nature soundscape

// Moving Sub-Bass Anchor
i 11 0 75.4

// Distant Thunder Claps (Triggered precisely on Fibonacci structural markings)
//  Opcode  Inst  Start   Duration
i 7 6.8  12
i 7 17.8 12
i 7 46.6 12
i 7 75.4 12

// Crystal Bowls (Gently accentuating transitions to pull out the "pedal")
//  Opcode  Inst  Start   Duration  Freq
i 8 11   13  528
i 8 28.8 4.2 639
i 8 46.6 6.8 741

// Evolving Pad Score Block
//  Opcode  Inst  Start(Fib)  Dur(Fib)  Freq  CarRatio  ModRatio  MaxIndex
i 10 6.8 39.8 396 2 3 2
i 10 6.8 39.8 528 3 5 3

i 10 11 52.4 417 3 5 2
i 10 11 52.4 639 5 8 2

i 10 17.8 57.6 528 2 3 4
i 10 17.8 57.6 741 3 5 3
i 10 17.8 57.6 852 5 8 2
</CsScore>
</CsoundSynthesizer>
