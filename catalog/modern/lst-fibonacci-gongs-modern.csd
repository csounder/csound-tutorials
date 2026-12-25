<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-fibonacci-gongs-modern.csd: Gongs in Fibonacci Time
// Richard Boulanger. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Pure Sine Wave Table for Oscillators

// Global audio routing to master space
gToRevL@global:a init 0
gToRevR@global:a init 0

// ; INSTRUMENT 1: THE REVERBERANT SACRED GEOMETRY (Continuous Space)
instr 1999     // the end
  event_i "e", 0, 94
endin

instr 5
  // Soft master reverb pool for pads, bells, and gongs
  RevL:a, RevR:a reverbsc gToRevL, gToRevR, 0.95, 2500
  outs RevL, RevR

  // Clear the global bus
  gToRevL = 0
  gToRevR = 0
endin

// ; instrument 2: the immersive nature bed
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

  // Output clean environment
  aL:a = (WaveL + WindMix * 0.5 + FireMix * 0.4 + CrickBal * 0.3) * MasterEnv
  aR:a = (WaveR + WindMix * 0.5 + FireMix * 0.3 + CrickBal * 0.5) * MasterEnv
  outs aL, aR
endin

// ; INSTRUMENT 3: ISOLATED DEEP THUNDER (Heavy Sub-Bass Rumble)
instr 7
  Env:k = linseg:k(0, 2.0, 1, 4, 0.4, 9.0, 0)
  Rumble:a = dust2:a(0.8, 45)
  Body:a = pinkish(0.6)

  Low1:a = butterlp(Rumble + Body, 65)
  Low2:a = butterlp(Low1, 65)
  ThunSig:a = Low2 * Env

  ThunRevL:a, ThunRevR:a reverbsc ThunSig, ThunSig, 0.85, 100

  OutL:a = (ThunSig * 0.5) + (ThunRevL * 0.4)
  OutR:a = (ThunSig * 0.4) + (ThunRevR * 0.4)

  outs OutL * 0.8, OutR * 0.8
endin

// ; instrument 4: distant glockenspiel / sacred pedal bells
instr 8
  Freq:i = p4
  // Pure, sweet, instant strike crystal bell envelope
  Env:k = expseg:k(0.001, 0.005, 0.04, p3 - 0.005, 0.001)
  Sine:a = poscil:a(Env, Freq)
  kPan:k = oscil:k(0.4, 0.05)

  gToRevL = gToRevL + (Sine * (0.5 + kPan))
  gToRevR = gToRevR + (Sine * (0.5 - kPan))
endin

// ; INSTRUMENT 9: SACRED WARM GONG TIMBRE (Additive Dynamic FM)
instr 9
  Freq:i = p4  // Grounded Solfeggio Fundamental
  Dur:i = p3

  // 1. Master Volume Envelope: Smooth, soft mallet strike (not harsh)
  AmpEnv:k = expseg:k(0.001, 0.15, 0.07, Dur - 0.15, 0.001)

  // 2. Metallic Blossom Modulation Envelope:
  // The overtones explode and peak *after* the mallet hits (around 1.5 seconds in),
  // replicating the chaotic phase-shifter bloom of a heavy wind gong.
  ModEnv:k = expseg:k(1.0, 1.5, 3.8, Dur - 1.5, 1.0)

  // Main Complex Gong Body (Non-integer ratios create the metallic, rich jar)
  GongBody:a = foscili(AmpEnv, Freq, 1.0, 1.414, ModEnv, 1)

  // Deep Sub-Bass Hum Component (Provides the physical warmth)
  HumEnv:k = expseg:k(0.001, 0.05, 0.05, Dur - 0.05, 0.001)
  GongHum:a = poscil:a(HumEnv, Freq * 0.5)

  aSum:a = GongBody + GongHum

  // Darken the gong tone slightly to keep it velvety and distant
  GongMix:a = butterlp(aSum, Freq * 2.5)

  // Dynamic spatial panning (The gong washes slowly from left to right as it decays)
  kPan:k = linseg:k(0.2, Dur * 0.4, 0.7, Dur * 0.6, 0.5)

  // Send into the stereo outputs and wash it deeply into the global master space
  outs GongMix * kPan, GongMix * (1.0 - kPan)
  gToRevL = gToRevL + (GongMix * 0.4)
  gToRevR = gToRevR + (GongMix * 0.4)
endin

// ; instrument 5: the re-balanced drifting synth pads
instr 10
  VoiceID:i = p4
  CarNum:i = p5
  ModNum:i = p6
  MaxIndex:i = p7
  Dur:i = p3

  if VoiceID == 1 then
  VoiceGain:i = 0.014
  IndexCap:i = MaxIndex
  elseif VoiceID == 2 then
  VoiceGain = 0.008
  IndexCap = MaxIndex * 0.8
  else
  VoiceGain = 0.002
  IndexCap = 1.15
  endif

  AmpEnv:k = linsegr:k(0, 13, VoiceGain, 21, 0)

  // Step Sequencer Logic (Calculated at k-rate)
  if VoiceID == 1 then
  TargetFreq:k = linseg:k(396, 55, 396, 13, 417, 89, 417, 13, 528, 207, 528)
  elseif VoiceID == 2 then
  TargetFreq = linseg:k(528, 89, 528, 13, 396, 55, 396, 13, 639, 207, 639)
  else
  TargetFreq = linseg:k(639, 34, 639, 13, 741, 144, 741, 13, 852, 173, 852)
  endif

  Freq:k = portk(TargetFreq, 13.0)

  IndEnv:k = linseg:k(0, Dur / 2, 1.0, Dur / 2, 0)
  Index:k = 1.0 + (IndEnv * (IndexCap - 1.0))

  ModFreq:k = Freq * (ModNum / CarNum)
  ModDev:k = Index * ModFreq

  ModL:a = poscil:a(ModDev, ModFreq + 0.12)
  CarL:a = poscil:a(AmpEnv, Freq + ModL)

  ModR:a = poscil:a(ModDev, ModFreq - 0.12)
  CarR:a = poscil:a(AmpEnv, Freq + ModR)

  Cutoff:k = Freq * (1.1 + (IndEnv * 1.1))
  FilterL:a = moogladder(CarL, Cutoff, 0.2)
  FilterR:a = moogladder(CarR, Cutoff, 0.2)

  gToRevL = gToRevL + FilterL
  gToRevR = gToRevR + FilterR
endin

// ; instrument 6: the grounding low bass anchor
instr 11
  Amp:k = linsegr:k(0, 13, 0.055, 21, 0)
  Freq:k = linseg:k(132, 144, 132, 13, 176, 144, 176)
  Bass:a = poscil:a(Amp, Freq)
  gToRevL = gToRevL + (Bass * 0.6)
  gToRevR = gToRevR + (Bass * 0.6)
endin
</CsInstruments>
<CsScore>
i 1999 0 94  // stops after 94 seconds
// The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
// the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
// Master score: explicit fibonacci temporal orchestration

// Continuous Systems
i 5 0 90
i 6 0 75.4

// Deep Bass Movement
i 11 0 75.4

// Heavy Isolated Thunder Points (Fibonacci Structural Nodes)
i 7 4.2  15
i 7 11   15
i 7 28.8 15
i 7 46.6 15
i 7 75.4 15

// Warm Bell / Glockenspiel Accents
//  Opcode  Inst  Start   Dur   Freq(Solfeggio)
i 8 6.8  8  528
i 8 17.8 8  639
i 8 28.8 10 741
i 8 46.6 12 852
i 8 75.4 15 528

// Gong Strikes (Interlocking Fibonacci Entrances)
//  Opcode  Inst  Start   Dur   Freq(Solfeggio Foundation)
i 9 2.6  5   296
i 9 11   6.8 396
i 9 17.8 6.8 417
i 9 46.6 11  528
i 9 75.4 6.8 396

//   Distant Drifting Fibonacci Pad Matrix Block
i 10 0       75.4     1         2   3      3
i 10 0       75.4     2         3   5      2
i 10 0       75.4     3         5   8      2
</CsScore>
</CsoundSynthesizer>
