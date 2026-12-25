<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-fibonacci-pads-modern.csd: FM Pads in Fibonacci Time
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
  // Ultra-rich, slow-moving space to meld the FM sidebands
  RevL:a, RevR:a reverbsc gToRevL, gToRevR, 0.95, 4500
  outs RevL * 2.8, RevR * 2.8

  // Clear the global bus
  gToRevL = 0
  gToRevR = 0
endin

// ; INSTRUMENT 2: THE ECO-SOUNDSCAPE (Sea, Wind, Crickets, Fire)
instr 6
  // Capture structural duration
  Dur:i = p3
  MasterEnv:k = linsegr:k(0, 8, 1, 13, 0)

  // Balanced Nature Bed
  SeaLFO:k = oscil:k(0.5, 0.07)
  Pink:a = pinkish(0.12 * (0.5 + (SeaLFO * 0.5)))
  White:a = noise(0.03 * (0.3 + (SeaLFO * 0.7)), 0)
  CutLPF:k = 250 + (SeaLFO * 450)
  WaveL:a = butterlp(Pink + White, CutLPF)
  WaveR:a = butterlp(Pink + White, CutLPF + 30)

  // Filtered Wind
  WindNoise:a = pinkish(0.03)
  Wind1:a = reson(WindNoise, 417, 20, 1)
  Wind2:a = reson(WindNoise, 741, 15, 1)
  WindMix:a = balance((Wind1 + Wind2), WindNoise)

  // Sacramental Fire
  Crackles:a = dust2:a(0.3, 8)
  TunedFire:a = reson(Crackles, 396, 12, 1)
  FireBal:a = balance(TunedFire, Crackles)
  Flames:a = butterlp(pinkish(0.08), 100)
  FireMix:a = Flames + FireBal

  // Output the organic soundstage
  aL:a = (WaveL + WindMix * 0.4 + FireMix * 0.3) * MasterEnv
  aR:a = (WaveR + WindMix * 0.4 + FireMix * 0.2) * MasterEnv
  outs aL * 2.8, aR * 2.8
endin

// ; instrument 3: the complimentary chorusing fibonacci FM-pad
// p4 = Carrier Frequency (Tone)
// p5 = Fibonacci Ratio C:M Number 1 (e.g., 3)
// p6 = Fibonacci Ratio C:M Number 2 (e.g., 5)
// p7 = Peak Modulation Index Threshold (Fibonacci number, e.g., 5 or 8)
instr 10
  Freq:i = p4
  CarNum:i = p5
  ModNum:i = p6
  MaxIndex:i = p7
  Dur:i = p3

  // 1. Golden Ratio Envelope: 13-second luxury fade-in, 21-second release
  AmpEnv:k = linsegr:k(0, 13, 0.04, 21, 0)

  // 2. Timbral Evolution: Replaced problematic oscil with an explicit linear arc
  // Index starts at 0, climbs smoothly to maximum at mid-life, then returns to 0
  IndEnv:k = linseg:k(0, Dur / 2, 1.0, Dur / 2, 0)
  Index:k = 1.0 + (IndEnv * (MaxIndex - 1.0))

  // 3. Math-Locked Dual Modulator Calculations
  ModFreq:i = Freq * (ModNum / CarNum)
  ModDev:k = Index * ModFreq

  // Left Channel Voice Engine
  ModL:a = poscil:a(ModDev, ModFreq + 0.15)
  CarL:a = poscil:a(AmpEnv, Freq + ModL)

  // Right Channel Voice Engine
  ModR:a = poscil:a(ModDev, ModFreq - 0.15)
  CarR:a = poscil:a(AmpEnv, Freq + ModR)

  // 4. Dynamic Fibonacci Filter Sweep
  Cutoff:k = Freq * (1.5 + (IndEnv * 3))
  FilterL:a = moogladder(CarL, Cutoff, 0.25)
  FilterR:a = moogladder(CarR, Cutoff, 0.25)

  // Route the shifting pads entirely into the stereo reverb pool
  gToRevL = gToRevL + FilterL
  gToRevR = gToRevR + FilterR
endin
</CsInstruments>
<CsScore>
i 1999 0 94  // stops after 94 seconds
// The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
// the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
// Master score: explicit fibonacci temporal orchestration

// Continuous Systems
i 5 0 90  // Reverb matrix spans past the final pad tail
i 6 0 75.4  // Nature soundscape runs exactly through the 377 frame

// Evolving Pad Score Block
//  Opcode  Inst  Start(Fib)  Dur(Fib)  Freq  CarRatio  ModRatio  MaxIndex
i 10 6.8 39.8 396 2 3 5
i 10 6.8 39.8 528 3 5 8

i 10 11 52.4 417 3 5 5
i 10 11 52.4 639 5 8 8

i 10 17.8 57.6 528 2 3 8
i 10 17.8 57.6 741 3 5 5
i 10 17.8 57.6 852 5 8 8
</CsScore>
</CsoundSynthesizer>
