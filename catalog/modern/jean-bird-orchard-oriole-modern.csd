<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bird-orchard-oriole-modern.csd: Orchard Oriole
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Orchard oriole
// one of the forty bird calls in the Aves collection, version 1.0, by Jeanette C.
// after bird.clm and bird.scm by Bill Schottstaedt (CCRMA, Stanford)

seed 0

// Global ftables used throughout the m_aves library
// Sine wave
gSine@global:i = ftgen(0, 0, 32768, 10, 1)
// Table for harmonic number for additive synthesis, integers from 1
gHarmonics@global:i = ftgen(0, 0, 128, -7, 1, 128, 129)

// Generic envelope shapes
gAvesRampUp@global:i = ftgen(0, 0, 4096, 7, 0, 4096, 1)
gAvesRampDown@global:i = ftgen(0, 0, 4096, 7, 1, 4096, 0)
gAvesMainAmp@global:i = ftgen(0, 0, 4096, 7, 0, 1024, 1, 1434, 0.75, 614, 1.0, 1024, 0)
gAvesTap@global:i = ftgen(0, 0, 4096, 7, 0, 41, 1, 4014, 1, 41, 0)
gAvesAmp@global:i = ftgen(0, 0, 4096, 7, 0, 1024, 1, 2048, 1, 1024, 0)

instr +_Aves_oscbank
  // Initialise internal variables from parameters
  SchannelName:S = strget(p4)
  Freq:i = p5 * (1 - rnd31(0.01, 0))
  FMScale:i = p6 * (1 - rnd31(0.04, 0))
  AmpScale:i = p7 * (1 - rnd31(0.03, 0))
  FreqEnvFt:i = p8
  AmpEnvFt:i = p9
  PartialsFt:i = p10
  PartialCount:i = tableng(PartialsFt)
  Duration:i = p3
  RandomRead:i = (1 - linrand(0.02))

  // Create a reading pointer into the envelope ftables
  Reader:k = line(0, (Duration * RandomRead), 1)

  // Create the frequency and amplitude envelope
  FreqEnv:k = table(Reader, FreqEnvFt, 1, 0, 0)
  FreqEnv *= FMScale
  AmpEnv:k = table(Reader, AmpEnvFt, 1, 0, 0)
  AmpEnv *= AmpScale

  // Create the audio output from the additive oscillator bank
  Osc:a = adsynt(AmpEnv, (Freq + FreqEnv), gSine, gHarmonics, PartialsFt, PartialCount)

  // Output the audio
  chnmix(Osc, SchannelName)
endin

instr +_Aves_osc
  // Initialise internal variables from parameters
  SchannelName:S = strget(p4)
  Freq:i = p5 * (1 - rnd31(0.01, 0))
  FMScale:i = p6 * (1 - rnd31(0.04, 0))
  AmpScale:i = p7 * (1 - rnd31(0.02, 0))
  FreqEnvFt:i = p8
  AmpEnvFt:i = p9
  Duration:i = p3
  RandRead:i = (1 - linrand(0.01))

  // Create a reading pointer into the envelope ftables
  Reader:k = line(0, (Duration * RandRead), 1)

  // Create and scale the frequency and amplitude envelopes
  FreqEnv:k = table(Reader, FreqEnvFt, 1, 0, 0)
  FreqEnv *= FMScale
  AmpEnv:k = table(Reader, AmpEnvFt, 1, 0, 0)
  AmpEnv *= AmpScale

  // Create the audio with a simple sine oscillator
  Osc:a = oscil(AmpEnv, (Freq + FreqEnv), gSine)

  // Output the audio
  chnmix(Osc, SchannelName)
endin

// Orchard oriole (Icterus spurius)
// https://en.wikipedia.org/wiki/Orchard_oriole
// Habitat: semi-open land with deciduous trees
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_orchard_oriole, a, pJ
  Age:i, Trig:k xin

  // Create an internal trigger
  if (Trig == -1) then
  kPlay:k init 1
  else
  kPlay = Trig
  endif

  // Translate age to a frequency factor
  FreqScale:i = linlin:i(Age, 1.5, 1)

  // duration randomness
  DurRand:i = (1 - rnd31(0.01, 0))

  // specific envelopes
  OrioleUpDownA:i = ftgenonce(0, 0, -1000, 7, 0, 600, 1, 400, 0.6)
  OrioleUpDownB:i = ftgenonce(0, 0, -1000, 7, 0.5, 300, 1, 700, 0)
  OrioleEnv1:i = ftgenonce(0, 0, -1000, 7, 0.9, 150, 1, 250, 0.3, 200, 0.6, 250, 0, 150, 0)
  OrioleEnv2:i = ftgenonce(0, 0, -1000, 7, 0.3, 250, 0, 750, 1)
  OrioleMid:i = ftgenonce(0, 0, -1000, 7, 1, 50, 0.5, 50, 1, 150, 0, 600, 0.5, 150, 0)
  OrioleAmp:i = ftgenonce(0, 0, -1000, 7, 0, 100, 1, 900, 0)

  // Create harmonic spectra
  OrioleHarm1:i = ftgenonce(0, 0, 4, 2, 1, 0.02, 0.05, 0)
  OrioleHarm2:i = ftgenonce(0, 0, 2, 2, 1, 0.05)
  OrioleHarm3:i = ftgenonce(0, 0, 2, 2, 1, 0.04)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_orchard_oriole-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.03 * DurRand), SchannelName, (3700 * FreqScale), (100 * FreqScale), 0.05, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (0.03 * DurRand), (0.05 * DurRand), SchannelName, (2500 * FreqScale), (1000 * FreqScale), 0.1, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_oscbank", (0.12 * DurRand), (0.1 * DurRand), SchannelName, (2000 * FreqScale), (800 * FreqScale), 0.2, OrioleUpDownA, gAvesMainAmp, OrioleHarm1)
  schedulek("_Aves_osc", (0.27 * DurRand), (0.03 * DurRand), SchannelName, (3900 * FreqScale), (1200 * FreqScale), 0.1, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_oscbank", (0.32 * DurRand), (0.21 * DurRand), SchannelName, (2000 * FreqScale), (1200 * FreqScale), 0.15, OrioleEnv1, gAvesMainAmp, OrioleHarm2)
  schedulek("_Aves_osc", (0.62 * DurRand), (0.05 * DurRand), SchannelName, (4200 * FreqScale), (1000 * FreqScale), 0.1, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_oscbank", (0.72 * DurRand), (0.1 * DurRand), SchannelName, (2000 * FreqScale), (1000 * FreqScale), 0.25, OrioleMid, gAvesMainAmp, OrioleHarm2)
  schedulek("_Aves_oscbank", (0.92 * DurRand), (0.1 * DurRand), SchannelName, (2000 * FreqScale), (1000 * FreqScale), 0.25, OrioleMid, gAvesMainAmp, OrioleHarm2)
  schedulek("_Aves_osc", (1.1 * DurRand), (0.1 * DurRand), SchannelName, (2300 * FreqScale), (3200 * FreqScale), 0.1, OrioleUpDownB, OrioleAmp)
  schedulek("_Aves_osc", (1.27 * DurRand), (0.03 * DurRand), SchannelName, (1800 * FreqScale), (300 * FreqScale), 0.05, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_osc", (1.32 * DurRand), (0.03 * DurRand), SchannelName, (2200 * FreqScale), (100 * FreqScale), 0.04, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.42 * DurRand), (0.07 * DurRand), SchannelName, (2500 * FreqScale), (2200 * FreqScale), 0.15, OrioleUpDownB, OrioleAmp)
  schedulek("_Aves_oscbank", (1.54 * DurRand), (0.2 * DurRand), SchannelName, (2400 * FreqScale), (1200 * FreqScale), 0.25, OrioleEnv2, gAvesMainAmp, OrioleHarm2)
  schedulek("_Aves_osc", (1.82 * DurRand), (0.02 * DurRand), SchannelName, (2200 * FreqScale), (3000 * FreqScale), 0.04, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_osc", (1.9 * DurRand), (0.02 * DurRand), SchannelName, (2200 * FreqScale), (3000 * FreqScale), 0.04, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_oscbank", (2.02 * DurRand), (0.17 * DurRand), SchannelName, (2000 * FreqScale), (1000 * FreqScale), 0.2, OrioleUpDownA, OrioleAmp, OrioleHarm3)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

instr 1
  cps:i = p4             // Pitch: at 440 the bird sings where the real one does
  amp:i = p5             // Loudness
  Age:i = 3 - cps / 220  // 1 is grown up, 0 is young and a fifth higher
  Bird:a = m_aves_orchard_oriole(Age)
  aL:a, aR:a pan2 Bird * amp, 0.3 + rnd31(0.2, 0) + 0.2
  outs aL * 3.9, aR * 3.9
endin
</CsInstruments>
<CsScore>
i 1 0    2.32 440 1
i 1 2.92 2.32 440 1
i 1 5.84 2.32 587 .7  // a young one answers
e
</CsScore>
</CsoundSynthesizer>
