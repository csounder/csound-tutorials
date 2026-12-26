<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-vendaval-wind-modern.csd: Vendaval
// Caio Jiacomini. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr Wooing
  // chnget channels
  WooingVolume:k = 1       // Wooing, 0 to 1
  CenterFrequency:k = 700  // Wooing: Frequency, 200 to 1500
  WooingRangeMultiplier:k = 1 // Wooing: Range, 1 to 5
  RateIntensity:k = 1      // Wooing: Rate, 0.5 to 3
  Bandwidth:k = 25         // Wooing: Bandwidth, 1 to 100
  Resonance:k = 0          // Wooing: Resonance, 0 to 1

  // portk
  WooingVolume = portk(WooingVolume, 0.02)
  CenterFrequency = portk(CenterFrequency, 0.02)
  Bandwidth = portk(Bandwidth, 0.02)

  // randomization
  kWooing:k = jspline:k(75 * WooingRangeMultiplier, 0.4 * RateIntensity, 1.5 * RateIntensity)
  Volume:k = (kWooing / 13)
  Volume = ampdb(Volume)
  Volume = limit:k(Volume, 1, 3)

  // body
  aNoise:a = pinker()
  NoiseBp:a = butterbp(aNoise, CenterFrequency + kWooing, Bandwidth)
  NoiseLp:a = moogladder(NoiseBp, CenterFrequency + kWooing + Bandwidth, Resonance)
  NoiseBalanced:a = balance(NoiseLp, NoiseBp)

  aWooing:a = (NoiseBalanced * Volume) * WooingVolume
  chnmix aWooing, "GlobalMix"

endin

instr Background
  // chnget channels
  BackgroundVolume:k = 1   // Background: Volume, 0 to 1
  Bandwidth:k = 100        // Background: Bandwidth, 100 to 250
  CenterFrequency:k = 400  // Background: Frequency, 250 to 800
  JitterRangeMultiplier:k = 0.05 // Background: Range, 1 to 3
  RateMultiplier:k = 1     // Background: Rate, 0.5 to 3
  Resonance:k = 0          // Background: Resonance, 0 to 1

  // portk
  BackgroundVolume = portk(BackgroundVolume, 0.02)
  Bandwidth = portk(Bandwidth, 0.02)
  CenterFrequency = portk(CenterFrequency, 0.02)
  Resonance = portk(Resonance, 0.02)

  // randomization
  kJitter:k = jspline:k(100 * JitterRangeMultiplier, 0.2 * RateMultiplier, 2 * RateMultiplier)
  Volume:k = (kJitter / 13.1)
  Volume = ampdb(Volume)
  Volume = limit:k(Volume, 0.8, 1.4)

  // body
  aNoise:a = noise(1, 0)
  NoiseBp:a = butterbp(aNoise, CenterFrequency + kJitter, Bandwidth)
  NoiseLp:a = moogladder(NoiseBp, CenterFrequency + Bandwidth + kJitter, Resonance)
  NoiseBalanced:a = balance(NoiseLp, NoiseBp)

  aBackground:a = (NoiseBalanced * Volume) * BackgroundVolume
  chnmix aBackground, "GlobalMix"
endin

instr Gusts
  // chnget channels
  GustsVolume:k = 1        // Gusts: Volume, 0 to 1
  Frequency:k = 400        // Gusts: Frequency, 300 to 700
  Range:k = 1.5            // Gusts: Range, 1 to 4
  Rate:k = 1               // Gusts: Rate, 0.5 to 3
  Bandwidth:k = 100        // Gusts: Bandwidth, 150 to 350
  Resonance:k = 0          // Gusts: Resonance, 0 to 1

  // portk smoothing
  GustsVolume = portk(GustsVolume, 0.02)
  Frequency = portk(Frequency, 0.02)
  Bandwidth = portk(Bandwidth, 0.02)

  // randomization
  Jitter1:k = jspline:k(100 * Range, 1 * Rate, 3 * Rate)
  Volume:k = (Jitter1 / 30)
  Volume = ampdb(Volume)
  Volume = limit:k(Volume, 0.8, 1.3)

  kJitter2:k = jspline:k(0.3, 0.4 * Rate, 1 * Rate)
  kLfo:k = lfo:k(0.3, kJitter2 + 0.4, 4) // kcps is a random value between .1 to .4

  // body
  aNoise:a = pinkish(1, 0, 4)
  NoiseBp:a = butterbp(aNoise, (Frequency + Jitter1) * kLfo, Bandwidth)
  NoiseLp:a = moogladder(NoiseBp, Frequency + Bandwidth + Jitter1, Resonance)
  NoiseBalance:a = balance(NoiseLp, NoiseBp)

  aGusts:a = (NoiseBalance * Volume) * GustsVolume
  chnmix aGusts, "GlobalMix"
endin

instr Rumble
  // chnget channels
  RumbleVolume:k = 0       // Rumble volume, 0 to 1
  RumbleDistortion:k = 0   // Distortion, 0 to 1
  RumbleCutoff:k = 200     // Rumble cutoff, 60 to 200

  // portk smoothing
  RumbleVolume = portk(RumbleVolume, 0.02)
  RumbleDistortion = portk(RumbleDistortion, 0.02)
  RumbleCutoff = portk(RumbleCutoff, 0.02)

  // body
  aNoise:a = pinker()
  aLp:a = lpf18(aNoise, RumbleCutoff, 0, RumbleDistortion)

  aRumble:a = aLp * RumbleVolume
  chnmix aRumble, "GlobalMix"
endin

instr Mixer
  // chnget channels
  GlobalVolume:k = 1       // Global volume, 0 to 1
  GlobalCutoff:k = 10000   // Global cutoff, 0 to 10000
  GlobalMix:a = chnget:a("GlobalMix")

  // portk smoothing
  GlobalVolume = portk(GlobalVolume, 0.02)
  GlobalCutoff = portk(GlobalCutoff, 0.1)

  // body
  GlobalLp:a = butterlp(GlobalMix, GlobalCutoff)

  MixerSum:a = GlobalLp * GlobalVolume
  MixerLimiter:a = compress(MixerSum, MixerSum, -1, 87, 87, 100, 0.01, 0.01, 0.5)
  chnmix MixerLimiter, "MixerOut"

endin

instr Reverb
  // chnget channels
  ReverbMix:k = 0.2        // Mix, 0 to 1
  ReverbSize:k = 0.7       // Size, 0 to 1
  MixerOut:a = chnget:a("MixerOut")

  // portk smoothing
  ReverbMix = portk(ReverbMix, 0.02)
  ReverbSize = portk(ReverbSize, 0.02)

  // body
  DryHp:a = butterhp(MixerOut, 150)
  VerbL:a, VerbR:a reverbsc DryHp, DryHp, ReverbSize, 4000, 44100, 5

  OutL:a = ntrpol:a(DryHp, VerbL, ReverbMix)
  OutR:a = ntrpol:a(DryHp, VerbR, ReverbMix)
  chnmix OutL, "OutL"
  chnmix OutR, "OutR"

endin

instr Master
  // chnget channels
  AttackTime:i = 2         // Envelope: Attack, 0.1 to 10
  DecayTime:i = 1          // Envelope: Decay, 0.1 to 10
  SustainLevel:i = 1       // Envelope: Sustain, 0 to 1
  ReleaseTime:i = 2        // Envelope: Release, 0.1 to 10

  OutL:a = chnget:a("OutL")
  OutR:a = chnget:a("OutR")

  // body
  Env:a = madsr:a(AttackTime, DecayTime, SustainLevel, ReleaseTime)
  outs (OutL * Env) * 4.5, (OutR * Env) * 4.5

  // channel clearing
  chnclear "GlobalMix"
  chnclear "MixerOut"
  chnclear "OutL"
  chnclear "OutR"

endin
</CsInstruments>
<CsScore>
i "Wooing"     0 40
i "Background" 0 40
i "Gusts"      0 40
i "Rumble"     0 40
i "Mixer"      0 40
i "Reverb"     0 40
i "Master"     0 40
e
</CsScore>
</CsoundSynthesizer>
