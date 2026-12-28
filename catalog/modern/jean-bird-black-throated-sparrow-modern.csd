<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bird-black-throated-sparrow-modern.csd: Black-throated Sparrow
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Black-throated sparrow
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

// Black-throated sparrow (Amphispiza bilineata)
// https://en.wikipedia.org/wiki/Black-throated_sparrow
// Habitat: arid desert hillsides, scrubland
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_black_throated_sparrow, a, pJ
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
  Black1:i = ftgenonce(0, 0, -1000, 7, 0, 30, 0.7, 30, 0, 30, 0.75, 30, 0, 30, 0.8, 30, 0.05, 30, 0.85, 30, 0.1, 30, 0.9, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0.1, 30, 1, 30, 0, 30, 0.95, 30, 0, 40, 0.9)
  Black2:i = ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0.2)
  BlackAmp1:i = ftgenonce(0, 0, -1000, 7, 0, 50, 1, 950, 0)
  BlackAmp2:i = ftgenonce(0, 0, -1000, 7, 0, 750, 1, 250, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_black_throated_sparrow-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.02 * DurRand), SchannelName, (2200 * FreqScale), (1000 * FreqScale), 0.1, gAvesRampDown, gAvesAmp)
  schedulek("_Aves_osc", (0.03 * DurRand), (0.01 * DurRand), SchannelName, (3000 * FreqScale), (200 * FreqScale), 0.05, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.16 * DurRand), (0.02 * DurRand), SchannelName, (5800 * FreqScale), (500 * FreqScale), 0.05, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.2 * DurRand), (0.02 * DurRand), SchannelName, (4000 * FreqScale), (200 * FreqScale), 0.05, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.24 * DurRand), (0.1 * DurRand), SchannelName, (2100 * FreqScale), (1600 * FreqScale), 0.15, gAvesRampDown, BlackAmp2)
  schedulek("_Aves_osc", (0.35 * DurRand), (0.05 * DurRand), SchannelName, (5700 * FreqScale), (400 * FreqScale), 0.25, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.45 * DurRand), (0.25 * DurRand), SchannelName, (2000 * FreqScale), (900 * FreqScale), 0.2, Black1, gAvesAmp)
  schedulek("_Aves_osc", (0.72 * DurRand), (0.05 * DurRand), SchannelName, (5600 * FreqScale), (400 * FreqScale), 0.15, Black2, gAvesAmp)
  schedulek("_Aves_osc", (0.8 * DurRand), (0.04 * DurRand), SchannelName, (3900 * FreqScale), (1100 * FreqScale), 0.15, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.86 * DurRand), (0.01 * DurRand), SchannelName, (1900 * FreqScale), (100 * FreqScale), 0.1, gAvesRampUp, BlackAmp1)

  Index:k = 0
  while (Index < 5) do
  schedulek("_Aves_osc", ((0.89 + 0.9 * Index) * DurRand), (0.01 * DurRand), SchannelName, (3600 * FreqScale), (300 * FreqScale), 0.1, gAvesRampUp, BlackAmp1)
  schedulek("_Aves_osc", ((0.91 + 0.9 * Index) * DurRand), (0.03 * DurRand), SchannelName, (3900 * FreqScale), (1000 * FreqScale), 0.15, gAvesRampUp, BlackAmp1)
  schedulek("_Aves_osc", ((0.94 + 0.9 * Index) * DurRand), (0.02 * DurRand), SchannelName, (5000 * FreqScale), (100 * FreqScale), 0.2, gAvesRampUp, BlackAmp1)
  schedulek("_Aves_osc", ((0.96 + 0.9 * Index) * DurRand), (0.01 * DurRand), SchannelName, (1900 * FreqScale), (100 * FreqScale), 0.1, gAvesRampUp, BlackAmp1)
  Index += 1
  od

  schedulek("_Aves_osc", (1.36 * DurRand), (0.03 * DurRand), SchannelName, (3800 * FreqScale), (300 * FreqScale), 0.1, gAvesRampUp, gAvesAmp)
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
  Bird:a = m_aves_black_throated_sparrow(Age)
  aL:a, aR:a pan2 Bird * amp, 0.3 + rnd31(0.2, 0) + 0.2
  outs aL * 3.9, aR * 3.9
endin
</CsInstruments>
<CsScore>
i 1 0     4.68 440 1
i 1 5.28  4.68 440 1
i 1 10.56 4.68 587 .7  // a young one answers
e
</CsScore>
</CsoundSynthesizer>
