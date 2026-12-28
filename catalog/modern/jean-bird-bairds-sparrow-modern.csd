<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bird-bairds-sparrow-modern.csd: Baird's Sparrow
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Baird's sparrow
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

// Baird's sparrow (Centronyx bairdii)
// https://en.m.wikipedia.org/wiki/Baird%27s_sparrow
// Habitat: grassland, prairie
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_bairds_sparrow, a, pJ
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
  SparrowEnd:i = ftgenonce(0, 0, -1000, 7, 0, 250, 1, 250, 0, 250, 1, 250, 0)
  SparrowStart:i = ftgenonce(0, 0, -1000, 7, 0.5, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_bairds_sparrow-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.09 * DurRand), SchannelName, (6500 * FreqScale), (1500 * FreqScale), 0.2, SparrowStart, gAvesMainAmp)
  schedulek("_Aves_osc", (0.22 * DurRand), (0.01 * DurRand), SchannelName, (5900 * FreqScale), (100 * FreqScale), 0.2, SparrowEnd, gAvesMainAmp)
  schedulek("_Aves_osc", (0.25 * DurRand), (0.09 * DurRand), SchannelName, (6000 * FreqScale), (1000 * FreqScale), 0.2, SparrowStart, gAvesMainAmp)
  schedulek("_Aves_osc", (0.45 * DurRand), (0.01 * DurRand), SchannelName, (4200 * FreqScale), (100 * FreqScale), 0.2, SparrowEnd, gAvesMainAmp)
  schedulek("_Aves_osc", (0.5 * DurRand), (0.08 * DurRand), SchannelName, (4200 * FreqScale), (600 * FreqScale), 0.2, SparrowStart, gAvesMainAmp)
  schedulek("_Aves_osc", (0.59 * DurRand), (0.01 * DurRand), SchannelName, (4400 * FreqScale), (100 * FreqScale), 0.2, SparrowEnd, gAvesMainAmp)
  schedulek("_Aves_osc", (0.6 * DurRand), (0.01 * DurRand), SchannelName, (4400 * FreqScale), (100 * FreqScale), 0.2, SparrowEnd, gAvesMainAmp)
  schedulek("_Aves_osc", (0.68 * DurRand), (0.07 * DurRand), SchannelName, (5400 * FreqScale), (700 * FreqScale), 0.2, SparrowStart, gAvesMainAmp)

  Index:k = 0
  while (Index < 15) do
  schedulek("_Aves_osc", ((0.75 + 0.08 * Index) * DurRand), (0.01 * DurRand), SchannelName, (4200 * FreqScale), (100 * FreqScale), (0.2 - 0.01 * Index), SparrowEnd, gAvesMainAmp)
  schedulek("_Aves_osc", ((0.79 + 0.08 * Index) * DurRand), (0.01 * DurRand), SchannelName, (4400 * FreqScale), (100 * FreqScale), (0.2 - 0.01 * Index), SparrowEnd, gAvesMainAmp)
  Index += 1
  od

  schedulek("_Aves_osc", (1.97 * DurRand), (0.01 * DurRand), SchannelName, (4200 * FreqScale), (100 * FreqScale), 0.05, SparrowEnd, gAvesMainAmp)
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
  Bird:a = m_aves_bairds_sparrow(Age)
  aL:a, aR:a pan2 Bird * amp, 0.3 + rnd31(0.2, 0) + 0.2
  outs aL * 4.9, aR * 4.9
endin
</CsInstruments>
<CsScore>
i 1 0    2.13 440 1
i 1 2.73 2.13 440 1
i 1 5.46 2.13 587 .7  // a young one answers
e
</CsScore>
</CsoundSynthesizer>
