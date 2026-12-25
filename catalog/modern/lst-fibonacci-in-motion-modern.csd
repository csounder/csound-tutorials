<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-fibonacci-in-motion-modern.csd: Fibonacci Landscape in Motion
// Richard Boulanger. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Global audio routing to master space
gToRevL@global:a init 0
gToRevR@global:a init 0

// ; INSTRUMENT 1: THE REVERBERANT SACRED GEOMETRY (Continuous Space)
instr 1999                                // the end
  event_i "e", 0, 94
endin

instr 5
  RevL:a, RevR:a reverbsc gToRevL, gToRevR, 0.95, 2500
  outs RevL, RevR
  gToRevL = 0
  gToRevR = 0
endin

// ; instrument 2: the immersive, spatially moving nature bed
instr 6
  Dur:i = p3
  MasterEnv:k = linsegr:k(0, 8, 1, 13, 0)

  // 1. SPATIAL OCEAN WAVES (Slowly surges and ebbs across the stage)
  SeaPanLFO:k = oscil:k(0.5, 0.02)        // Very slow 50-second panorama cycle
  SeaPan:k = 0.5 + SeaPanLFO              // Scales between 0.0 (Left) and 1.0 (Right)

  Pink:a = pinkish(0.20 * (0.5 + (oscil(0.3, 0.06) * 0.5)))
  White:a = noise(0.04 * (0.3 + (oscil(0.4, 0.07) * 0.7)), 0)
  CutLPF:k = 230 + (oscil(0.3, 0.05) * 350)
  WaveSig:a = butterlp(Pink + White, CutLPF)

  WaveL:a = WaveSig * sqrt(1 - SeaPan)
  WaveR:a = WaveSig * sqrt(SeaPan)

  // 2. DANCING FIRE (Erratic amplitude and random spatial jumps)
  FirePan:k = randi:k(0.4, 0.25, 0.5)     // Smooth random wandering
  FirePanClamped:k = 0.5 + FirePan
  FireAmpMod:k = randi:k(0.15, 1.5, 0.7)  // Amplitude fluctuation (flicker)

  Crackles:a = dust2:a(0.22, 6)
  TunedFire:a = reson(Crackles, 396, 15, 1)
  FireBal:a = balance(TunedFire, Crackles)
  Flames:a = butterlp(pinkish(0.10), 90)
  FireSig:a = (Flames + FireBal) * (1.0 + FireAmpMod)

  FireL:a = FireSig * sqrt(1 - FirePanClamped)
  FireR:a = FireSig * sqrt(FirePanClamped)

  // 3. DRIFTING WIND & SHIMMER CRICKETS (Independent spatial drift)
  WindPan:k = oscil:k(0.3, 0.035, -1, 0.25) // Out of phase pan
  WindPanC:k = 0.5 + WindPan
  WindNoise:a = pinkish(0.04)
  Wind1:a = reson(WindNoise, 417, 25, 1)
  Wind2:a = reson(WindNoise, 741, 20, 1)
  WindSig:a = balance((Wind1 + Wind2), WindNoise)

  CrickPan:k = randi:k(0.5, 0.05)         // Ultra-slow cricket drift
  CrickPanC:k = 0.5 + CrickPan
  CrickNoise:a = noise(0.006, 0)
  Clk:k = metro(20)
  CrickPulse:k = linseg:k(0, 0.002, 1, 0.003, 0)
  CrickGated:a = CrickNoise * (Clk * CrickPulse)
  CrickTune:a = reson(CrickGated, 852, 10, 1)
  CrickSig:a = balance(CrickTune, CrickGated)

  // Final Mix Synthesis with dynamic stereo spatial tracking
  aL:a = (WaveL + FireL * 0.4 + (WindSig * sqrt(1 - WindPanC)) * 0.4 + (CrickSig * sqrt(1 - CrickPanC)) * 0.25) * MasterEnv
  aR:a = (WaveR + FireR * 0.3 + (WindSig * sqrt(WindPanC)) * 0.4 + (CrickSig * sqrt(CrickPanC)) * 0.35) * MasterEnv
  outs aL, aR
endin

// ; INSTRUMENT 3: ISOLATED DEEP THUNDER (Changes location each strike)
instr 7
  // p4: Random Pan position passed directly from the score
  iPan:i = p4
  // p5: Random Distance modifier (scales direct volume vs reverb send)
  Dist:i = p5

  Env:k = linseg:k(0, 2.0, 1, 4, 0.4, 9.0, 0)
  Rumble:a = dust2:a(0.8, 45)
  Body:a = pinkish(0.6)

  Low1:a = butterlp(Rumble + Body, 65)
  Low2:a = butterlp(Low1, 65)
  ThunSig:a = Low2 * Env

  ThunRevL:a, ThunRevR:a reverbsc ThunSig, ThunSig, 0.85, 100

  // Balance direct sound and reverb based on localized distance parameter
  DirectL:a = ThunSig * sqrt(1 - iPan) * (1.0 - Dist)
  DirectR:a = ThunSig * sqrt(iPan) * (1.0 - Dist)

  outs (DirectL + ThunRevL * Dist) * 0.8, (DirectR + ThunRevR * Dist) * 0.8
endin

// ; INSTRUMENT 4: DISTANT SACRED PEDAL BELLS (Softened and Spatialized)
instr 8
  Freq:i = p4
  iPan:i = p5                             // Assigned randomly per strike
  Distance:i = p6                         // Reverb mix depth

  // Softened impact peak down to 0.015 for a delicate shimmer
  Env:k = expseg:k(0.001, 0.01, 0.015, p3 - 0.01, 0.001)
  Sine:a = poscil:a(Env, Freq)

  DryL:a = Sine * sqrt(1 - iPan) * (1.0 - Distance)
  DryR:a = Sine * sqrt(iPan) * (1.0 - Distance)

  outs DryL, DryR

  // Send more to the global reverb the further away the bell is initialized
  gToRevL = gToRevL + (Sine * Distance * 0.5)
  gToRevR = gToRevR + (Sine * Distance * 0.5)
endin

// ; INSTRUMENT 9: SACRED WARM GONG TIMBRE (Dynamic Positional Blossoming)
instr 9
  Freq:i = p4
  Dur:i = p3
  StartPan:i = p5                         // Strikes at a localized coordinate
  EndPan:i = p6                           // Slowly drifts to an alternate coordinate
  Distance:i = p7

  AmpEnv:k = expseg:k(0.001, 0.15, 0.06, Dur - 0.15, 0.001)
  ModEnv:k = expseg:k(1.0, 1.5, 3.5, Dur - 1.5, 1.0)

  GongBody:a = foscili(AmpEnv, Freq, 1.0, 1.414, ModEnv, 1)

  HumEnv:k = expseg:k(0.001, 0.05, 0.04, Dur - 0.05, 0.001)
  GongHum:a = poscil:a(HumEnv, Freq * 0.5)
  aSum:a = GongBody + GongHum
  GongMix:a = butterlp(aSum, Freq * 2.2)

  // Real-time path trajectory across the soundstage
  kPan:k = linseg:k(StartPan, Dur, EndPan)

  DryL:a = GongMix * sqrt(1 - kPan) * (1.0 - Distance)
  DryR:a = GongMix * sqrt(kPan) * (1.0 - Distance)
  outs DryL, DryR

  gToRevL = gToRevL + (GongMix * Distance * 0.4)
  gToRevR = gToRevR + (GongMix * Distance * 0.4)
endin

// ; INSTRUMENT 5: THE DISTANT DRIFTING SYNTH PADS (Spatially Separated)
instr 10
  VoiceID:i = p4
  CarNum:i = p5
  ModNum:i = p6
  MaxIndex:i = p7
  Dur:i = p3

  if VoiceID == 1 then
  VoiceGain:i = 0.012
  IndexCap:i = MaxIndex
  PadPan:k = oscil:k(0.3, 0.01, -1, 0.0)  // Voice 1 floats on Left field
  elseif VoiceID == 2 then
  VoiceGain = 0.007
  IndexCap = MaxIndex * 0.8
  PadPan = oscil:k(0.2, 0.015, -1, 0.5)   // Voice 2 moves across Center
  else
  VoiceGain = 0.0015
  IndexCap = 1.12
  PadPan = oscil:k(0.4, 0.008, -1, 0.75)  // Voice 3 hangs broad Right field
  endif

  AmpEnv:k = linsegr:k(0, 13, VoiceGain, 21, 0)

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

  // Interweave structural spatial panning loops
  PanActual:k = 0.5 + PadPan
  gToRevL = gToRevL + (FilterL * sqrt(1 - PanActual))
  gToRevR = gToRevR + (FilterR * sqrt(PanActual))
endin

// ; instrument 6: the grounding low bass anchor
instr 11
  Amp:k = linsegr:k(0, 13, 0.050, 21, 0)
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
// Master score: motion-enabled fibonacci temporal orchestration

// Continuous Baselines
i 5  0 90
i 6  0 75.4
i 11 0 75.4

// Heavy Isolated Thunder Points (Varying location/distance parameters)
//  Opcode  Inst  Start   Dur   Pan-1   Distance[0-1 (Deep Wet)]
i 7 4.2  15 0.15 0.35
i 7 11   15 0.80 0.20
i 7 28.8 15 0.30 0.55
i 7 46.6 15 0.70 0.40
i 7 75.4 15 0.50 0.60

// Soft Pedal Bells (Randomized location map, softened amplitude)
//  Opcode  Inst  Start   Dur   Freq    Pan-1   Distance
i 8 6.8  8  528 0.25 0.65
i 8 17.8 8  639 0.75 0.45
i 8 28.8 10 741 0.10 0.70
i 8 46.6 12 852 0.90 0.30
i 8 75.4 15 528 0.45 0.55

// Moving Gongs (Sweeps smoothly between alternate points in space)
//  Opcode  Inst  Start   Dur   Freq    StartPan   EndPan   Distance
i 9 2.6  5   296 0.20 0.50 0.70
i 9 11   6.8 396 0.80 0.30 0.45
i 9 17.8 6.8 417 0.15 0.85 0.50
i 9 46.6 11  528 0.75 0.20 0.60
i 9 75.4 6.8 396 0.40 0.60 0.40

//   Distant Drifting Fibonacci Pad Matrix Block
i 10 0       75.4     1         2   3      3
i 10 0       75.4     2         3   5      2
i 10 0       75.4     3         5   8      2
</CsScore>
</CsoundSynthesizer>
