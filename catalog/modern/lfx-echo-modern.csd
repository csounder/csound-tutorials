<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-echo-modern.csd: LiveFX 1: Echo, String Resonator and Reverb
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gEchoL@global:a init 0
gEchoR@global:a init 0
gStresL@global:a init 0
gStresR@global:a init 0
gRevL@global:a init 0
gRevR@global:a init 0

instr LiveFX1
  EchoLvl:k init 0.75                      // Echo, 0 to 1
  StresLvl:k init 0.75                     // String resonator, 0 to 1
  VerbLvl:k init 0.75                      // Reverb, 0 to 1
  InputGainKnob:k init 1                   // Input gain, 0 to 1

  // audio input
  aL:a = diskin2:a("fox.wav", 1, 0, 1)     // in place of the live input
  aR:a = aL

  InputGain:k = InputGainKnob

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gEchoL, aL * EchoLvl
  vincr gEchoR, aR * EchoLvl
  vincr gStresL, aL * StresLvl
  vincr gStresR, aR * StresLvl
  vincr gRevL, aL * VerbLvl
  vincr gRevR, aR * VerbLvl

endin

instr Echo                                 // MN3011 BBD Reverb from Steven Cook
  EchoModKnob:k init 1                     // Echo change, 0.01 to 2
  DryWetKnob:k init 0.9                    // Dry/wet, 0 to 1
  denorm gEchoL, gEchoR

  ifdbkL:i = 0.31
  EchoL:i = 0.34
  afdbkL:a init 0
  delayL:i = 4.35

  EchoMOD:k = EchoModKnob
  EchoMOD = portk(EchoMOD, 0.2)

  gEchoL = gEchoL + afdbkL * ifdbkL

  bufL:a delayr 2
  tap1L:a = deltapi(0.0396 * delayL * EchoMOD)
  tap2L:a = deltapi(0.0662 * delayL)
  tap3L:a = deltapi(0.1194 * delayL * EchoMOD)
  tap4L:a = deltapi(0.1726 * delayL)
  tap5L:a = deltapi(0.2790 * delayL * EchoMOD)
  tap6L:a = deltapi(0.3328 * delayL)
  delayw gEchoL

  afdbkL = butterlp(tap6L, 7000)
  bbdL:a = sum:a(tap1L, tap2L, tap3L, tap4L, tap5L, tap6L)
  bbdL = butterlp(bbdL, 7000)

  aL:a = gEchoL + (bbdL * EchoL)

  ifdbkR:i = 0.5
  EchoR:i = 0.5
  afdbkR:a init 0.4
  idelayR:i = 4.6

  gEchoR = gEchoR + afdbkR * ifdbkR

  bufR:a delayr 1
  tap1R:a = deltapi(0.0396 * idelayR)
  tap2R:a = deltapi(0.0662 * idelayR * EchoMOD)
  tap3R:a = deltapi(0.1194 * idelayR)
  tap4R:a = deltapi(0.1726 * idelayR * EchoMOD)
  tap5R:a = deltapi(0.2790 * idelayR)
  tap6R:a = deltapi(0.3328 * idelayR * EchoMOD)
  delayw gEchoL

  afdbkR = butterlp(tap6R, 7000)
  bbdR:a = sum:a(tap1R, tap2R, tap3R, tap4R, tap5R, tap6R)

  bbdR = butterlp(bbdR, 7000)

  aR:a = gEchoR + (bbdR * EchoR)

  DryWet:k = DryWetKnob
  mixL:a = ntrpol:a(gEchoL, aL, DryWet)
  mixR:a = ntrpol:a(gEchoR, aR, DryWet)
  outs mixL * 0.26, mixR * 0.26

  clear gEchoL, gEchoR
endin

instr Streson                              // 'Streson' resonator bank after Steven Cook
  StresMod:k init 0.5                      // Resonator change, 0.2 to 2
  DryWetKnob:k init 0.9                    // Dry/wet, 0 to 1
  denorm gStresL, gStresR

  Mod:k = StresMod
  Mod = portk(Mod, 0.1)

  fdbk:i = 0.989

  pitch1L:i = cpsmidinn(36) + int(rnd(6))  // Filter 1 freq
  pitch2L:i = cpsmidinn(50) + int(rnd(5))  // Filter 2 freq
  pitch3L:i = cpsmidinn(52) + int(rnd(4))  // Filter 3 freq
  pitch4L:i = cpsmidinn(53) + int(rnd(3))  // Filter 4 freq
  pitch5L:i = cpsmidinn(55) + int(rnd(5))  // Filter 5 freq
  pitch6L:i = cpsmidinn(59) + int(rnd(8))  // Filter 6 freq

  res1L:a = streson(gStresL, pitch1L * Mod, fdbk)
  res2L:a = streson(gStresL, pitch2L * Mod, fdbk)
  res3L:a = streson(gStresL, pitch3L * Mod, fdbk)
  res4L:a = streson(gStresL, pitch4L * Mod, fdbk)
  res5L:a = streson(gStresL, pitch5L * Mod, fdbk)
  res6L:a = streson(gStresL, pitch6L * Mod, fdbk)

  aL:a = (res1L + res2L + res3L + res4L + res5L + res6L) * 0.5

  pitch1R:i = cpsmidinn(25) + rnd(3)       // Filter 1 freq
  pitch2R:i = cpsmidinn(33) + rnd(3)       // Filter 2 freq
  pitch3R:i = cpsmidinn(41) + rnd(3)       // Filter 3 freq
  pitch4R:i = cpsmidinn(59) + rnd(3)       // Filter 4 freq
  pitch5R:i = cpsmidinn(64) + rnd(3)       // Filter 5 freq
  pitch6R:i = cpsmidinn(77) + rnd(3)       // Filter 6 freq

  res1R:a = streson(gStresR, pitch1R * Mod, fdbk)
  res2R:a = streson(gStresR, pitch2R * Mod, fdbk)
  res3R:a = streson(gStresR, pitch3R * Mod, fdbk)
  res4R:a = streson(gStresR, pitch4R * Mod, fdbk)
  res5R:a = streson(gStresR, pitch5R * Mod, fdbk)
  res6R:a = streson(gStresR, pitch6R * Mod, fdbk)

  aR:a = (res1R + res2R + res3R + res4R + res5R + res6R) * 0.5

  DryWet:k = DryWetKnob
  mixL:a = ntrpol:a(gStresL, aL, DryWet)
  mixR:a = ntrpol:a(gStresR, aR, DryWet)
  outs mixL * 0.26, mixR * 0.26

  clear gStresL, gStresR
endin

instr Reverb
  VerbModKnob:k init 0.8                   // Reverb change, 0.1 to 0.98
  DryWetKnob:k init 0.9                    // Dry/wet, 0 to 1
  denorm gRevL, gRevR
  verbMod:k = VerbModKnob
  verbMod = portk(verbMod, 0.2)
  aL:a, aR:a reverbsc gRevL, gRevR, verbMod, 12000, sr, 0.5, 1

  DryWet:k = DryWetKnob
  mixL:a = ntrpol:a(gRevL, aL, DryWet)
  mixR:a = ntrpol:a(gRevR, aR, DryWet)
  outs mixL * 0.26, mixR * 0.26

  clear gRevL, gRevR
endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Echo"    0 24
i "Streson" 0 24
i "Reverb"  0 24
e
</CsScore>
</CsoundSynthesizer>
