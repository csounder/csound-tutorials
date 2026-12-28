<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bird-nashville-warbler-modern.csd: Nashville Warbler
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Nashville warbler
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

// Nashville warbler (Leiothlypis ruficapilla)
// https://en.wikipedia.org/wiki/Nashville_warbler
// Habitat: open mixed woods, bog habitats
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_nashville_warbler, a, pJ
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
  NashvilleBlip:i = ftgenonce(0, 0, -1000, 7, 0.6, 350, 1, 650, 0)
  NashvilleDown:i = ftgenonce(0, 0, -1000, 7, 0.9, 50, 1, 50, 0.9, 550, 0.5, 350, 0)
  NashvilleUp:i = ftgenonce(0, 0, -1000, 7, 0, 150, 0.2, 100, 0.05, 650, 0.95, 50, 1)
  NashvilleAmp:i = ftgenonce(0, 0, -1000, 7, 0, 800, 1, 200, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_nashville_warbler-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.025 * DurRand), SchannelName, (3900 * FreqScale), (300 * FreqScale), 0.3, NashvilleBlip, gAvesMainAmp)
  schedulek("_Aves_osc", (0.09 * DurRand), (0.16 * DurRand), SchannelName, (4200 * FreqScale), (3800 * FreqScale), 0.15, NashvilleDown, NashvilleAmp)
  schedulek("_Aves_osc", (0.27 * DurRand), (0.025 * DurRand), SchannelName, (3900 * FreqScale), (300 * FreqScale), 0.3, NashvilleBlip, gAvesMainAmp)
  schedulek("_Aves_osc", (0.4 * DurRand), (0.14 * DurRand), SchannelName, (4300 * FreqScale), (3700 * FreqScale), 0.15, NashvilleDown, NashvilleAmp)
  schedulek("_Aves_osc", (0.6 * DurRand), (0.03 * DurRand), SchannelName, (3950 * FreqScale), (350 * FreqScale), 0.3, NashvilleBlip, gAvesMainAmp)
  schedulek("_Aves_osc", (0.66 * DurRand), (0.17 * DurRand), SchannelName, (4200 * FreqScale), (3900 * FreqScale), 0.175, NashvilleDown, gAvesMainAmp)
  schedulek("_Aves_osc", (0.85 * DurRand), (0.02 * DurRand), SchannelName, (3800 * FreqScale), (400 * FreqScale), 0.25, NashvilleBlip, gAvesMainAmp)
  schedulek("_Aves_osc", (0.96 * DurRand), (0.14 * DurRand), SchannelName, (4200 * FreqScale), (3800 * FreqScale), 0.165, NashvilleDown, NashvilleAmp)
  schedulek("_Aves_osc", (1.15 * DurRand), (0.03 * DurRand), SchannelName, (3750 * FreqScale), (300 * FreqScale), 0.2, NashvilleBlip, gAvesMainAmp)
  schedulek("_Aves_osc", (1.25 * DurRand), (0.11 * DurRand), SchannelName, (4200 * FreqScale), (3700 * FreqScale), 0.1, NashvilleDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.42 * DurRand), (0.1 * DurRand), SchannelName, (3800 * FreqScale), (2200 * FreqScale), 0.1, NashvilleUp, gAvesMainAmp)
  schedulek("_Aves_osc", (1.55 * DurRand), (0.1 * DurRand), SchannelName, (3800 * FreqScale), (2150 * FreqScale), 0.125, NashvilleUp, gAvesMainAmp)
  schedulek("_Aves_osc", (1.7 * DurRand), (0.075 * DurRand), SchannelName, (3900 * FreqScale), (1800 * FreqScale), 0.1, NashvilleUp, NashvilleAmp)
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
  Bird:a = m_aves_nashville_warbler(Age)
  aL:a, aR:a pan2 Bird * amp, 0.3 + rnd31(0.2, 0) + 0.2
  outs aL * 3.2, aR * 3.2
endin
</CsInstruments>
<CsScore>
i 1 0    1.92 440 1
i 1 2.52 1.92 440 1
i 1 5.04 1.92 587 .7  // a young one answers
e
</CsScore>
</CsoundSynthesizer>
