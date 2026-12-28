<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bird-rufous-towhee-modern.csd: Rufous Towhee
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// https://en.wikipedia.org/wiki/Eastern_towhee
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

// (eastern?) Rufous-sided towhee (Pipilo erythrophthalmus)
// https://en.wikipedia.org/wiki/Eastern_towhee
// Habitat: brushy areas
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_rufous_towhee, a, pJ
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
  Towhee1:i = ftgenonce(0, 0, -1000, 7, 0.1, 20, 0.05, 20, 0.15, 20, 0.05, 20, 0.2, 20, 0.04, 20, 0.25, 20, 0.03, 20, 0.3, 20, 0.02, 20, 0.35, 20, 0.01, 20, 0.4, 20, 0, 20, 0.45, 20, 0, 20, 0.5, 20, 0, 20, 0.5, 440, 1, 200, 0)
  Towhee2:i = gAvesRampUp
  Towhee3:i = gAvesRampDown
  TowheeVol:i = ftgenonce(0, 0, -10, -2, 0.1, 0.09, 0.1, 0.09, 0.08, 0.08, 0.07, 0.06, 0.05, 0.03)

  // Create partial harmonic amp ftables
  TowheeHarm:i = ftgenonce(0, 0, -3, 2, 0.03, 1, 0.03)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_rufous_towhee-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_oscbank", 0, (0.13 * DurRand), SchannelName, (1400 * FreqScale), (1100 * FreqScale), 0.2, Towhee1, gAvesMainAmp, TowheeHarm)
  schedulek("_Aves_oscbank", (0.2 * DurRand), (0.13 * DurRand), SchannelName, (1400 * FreqScale), (1100 * FreqScale), 0.2, Towhee1, gAvesMainAmp, TowheeHarm)
  schedulek("_Aves_oscbank", (0.35 * DurRand), (0.13 * DurRand), SchannelName, (1400 * FreqScale), (1100 * FreqScale), 0.2, Towhee1, gAvesMainAmp, TowheeHarm)
  schedulek("_Aves_oscbank", (0.5 * DurRand), (0.1 * DurRand), SchannelName, (1400 * FreqScale), (1100 * FreqScale), 0.2, Towhee1, gAvesMainAmp, TowheeHarm)

  Index:k = 0
  while (Index < 10) do
  schedulek("_Aves_osc", ((0.63 + 0.065 * Index) * DurRand), (0.01 * DurRand), SchannelName, (5100 * FreqScale), (2000 * FreqScale), table:k(Index, TowheeVol), Towhee2, gAvesMainAmp)
  schedulek("_Aves_osc", ((0.645 + 0.065 * Index) * DurRand), (0.01 * DurRand), SchannelName, (5100 * FreqScale), (1600 * FreqScale), table:k(Index, TowheeVol), Towhee2, gAvesMainAmp)
  schedulek("_Aves_osc", ((0.66 + 0.065 * Index) * DurRand), (0.01 * DurRand), SchannelName, (5100 * FreqScale), (1000 * FreqScale), table:k(Index, TowheeVol), Towhee2, gAvesMainAmp)
  schedulek("_Aves_osc", ((0.68 + 0.065 * Index) * DurRand), (0.01 * DurRand), SchannelName, (3000 * FreqScale), (1200 * FreqScale), table:k(Index, TowheeVol), Towhee3, gAvesMainAmp)
  Index += 1
  od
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
  Bird:a = m_aves_rufous_towhee(Age)
  aL:a, aR:a pan2 Bird * amp, 0.3 + rnd31(0.2, 0) + 0.2
  outs aL * 4.6, aR * 4.6
endin
</CsInstruments>
<CsScore>
i 1 0    1.43 440 1
i 1 2.03 1.43 440 1
i 1 4.06 1.43 587 .7  // a young one answers
e
</CsScore>
</CsoundSynthesizer>
