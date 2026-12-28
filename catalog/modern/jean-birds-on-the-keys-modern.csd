<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-birds-on-the-keys-modern.csd: A Bird on Every Key
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The bird calls are from the Aves collection, version 1.0, by Jeanette C.,
// after bird.clm and bird.scm by Bill Schottstaedt (CCRMA, Stanford).
// The keyboard was made for this library.

seed 0

gaL@global:a init 0
gaR@global:a init 0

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

// Bobwhite (Colinus virginianus - or other subspecies)
// https://en.wikipedia.org/wiki/Colinus
// Habitat: grassland, open woodland, roadsides, wood edges
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_bobwhite, a, pJ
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
  BobwhiteUp1:i = ftgenonce(0, 0, -1000, 7, 0, 400, 1, 600, 1)
  BobwhiteUp2:i = ftgenonce(0, 0, -1000, 7, 0, 650, 0.5, 350, 1)

  // Create partial harmonic amp ftables
  BobwhiteHarm:i = ftgenonce(0, 0, 2, 2, 1, 0.02)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_bobwhite-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_oscbank", 0, (0.2 * DurRand), SchannelName, (1800 * FreqScale), (200 * FreqScale), 0.1, BobwhiteUp1, gAvesMainAmp, BobwhiteHarm)
  schedulek("_Aves_oscbank", (0.6 * DurRand), (0.2 * DurRand), SchannelName, (1800 * FreqScale), (1200 * FreqScale), 0.2, BobwhiteUp2, gAvesMainAmp, BobwhiteHarm)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// Cedar waxwing (Bombycilla cedrorum)
// https://en.wikipedia.org/wiki/Cedar_waxwing
// Habitat: edge of woods, open forest
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_cedar_waxwing, a, pJ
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
  Cedar1:i = ftgenonce(0, 0, -1000, 7, 0, 250, 0.7, 450, 1, 200, 1, 100, 0.2)
  CedarAmp:i = ftgenonce(0, 0, -1000, 7, 0, 200, 1, 200, 1, 600, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_cedar_waxwing-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.5 * DurRand), SchannelName, (6000 * FreqScale), (800 * FreqScale), 0.2, Cedar1, CedarAmp)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// Western meadowlark (Sturnella neglecta)
// https://en.wikipedia.org/wiki/Western_meadowlark
// Habitat: grasslands, prairies, pastures, abandoned fields
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_meadowlark, a, pJ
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
  MeadowlarkDown:i = ftgenonce(0, 0, -1000, 7, 1, 400, 0.4, 600, 0)
  MeadowlarkLine:i = ftgenonce(0, 0, 2, 2, 0, 0)

  // Create partial harmonic amp ftables
  MeadowlarkHarm:i = ftgenonce(0, 0, 2, 2, 1, 0.04)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_meadowlark-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_oscbank", 0, (0.1 * DurRand), SchannelName, (2010 * FreqScale), (0 * FreqScale), 0.1, MeadowlarkLine, gAvesMainAmp, MeadowlarkHarm)
  schedulek("_Aves_oscbank", (0.3 * DurRand), (0.15 * DurRand), SchannelName, (3000 * FreqScale), (100 * FreqScale), 0.11, MeadowlarkDown, gAvesMainAmp, MeadowlarkHarm)
  schedulek("_Aves_oscbank", (0.5 * DurRand), (0.25 * DurRand), SchannelName, (2000 * FreqScale), (150 * FreqScale), 0.2, MeadowlarkDown, gAvesMainAmp, MeadowlarkHarm)
  schedulek("_Aves_oscbank", (0.85 * DurRand), (0.15 * DurRand), SchannelName, (3010 * FreqScale), (250 * FreqScale), 0.11, MeadowlarkDown, gAvesMainAmp, MeadowlarkHarm)
  schedulek("_Aves_oscbank", (1.05 * DurRand), (0.1 * DurRand), SchannelName, (2200 * FreqScale), (150 * FreqScale), 0.11, MeadowlarkDown, gAvesMainAmp, MeadowlarkHarm)
  schedulek("_Aves_oscbank", (1.2 * DurRand), (0.1 * DurRand), SchannelName, (3200 * FreqScale), (1400 * FreqScale), 0.11, gAvesRampDown, gAvesMainAmp, MeadowlarkHarm)
  schedulek("_Aves_oscbank", (1.4 * DurRand), (0.05 * DurRand), SchannelName, (2000 * FreqScale), (200 * FreqScale), 0.11, gAvesRampDown, gAvesMainAmp, MeadowlarkHarm)
  schedulek("_Aves_oscbank", (1.5 * DurRand), (0.1 * DurRand), SchannelName, (1600 * FreqScale), (0 * FreqScale), 0.11, gAvesRampDown, gAvesMainAmp, MeadowlarkHarm)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// Eastern bluebird (Sialia sialis)
// https://en.wikipedia.org/wiki/Eastern_bluebird
// Habitat: open country near trees, sparse ground cover
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_eastern_bluebird, a, pJ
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
  Bluebird1:i = ftgenonce(0, 0, -1000, 7, 0.6, 100, 1, 100, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 250, 1, 250, 0)
  Bluebird2:i = ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
  Bluebird3:i = ftgenonce(0, 0, -1000, 7, 0.5, 100, 1, 100, 0, 150, 1, 150, 0, 150, 1, 150, 0, 150, 1, 50, 0.5)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_eastern_bluebird-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.02 * DurRand), SchannelName, (2000 * FreqScale), (1600 * FreqScale), 0.1, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.05 * DurRand), (0.02 * DurRand), SchannelName, (2000 * FreqScale), (1600 * FreqScale), 0.1, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.11 * DurRand), (0.02 * DurRand), SchannelName, (2000 * FreqScale), (1600 * FreqScale), 0.1, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.25 * DurRand), (0.13 * DurRand), SchannelName, (2000 * FreqScale), (1400 * FreqScale), 0.2, gAvesRampDown, gAvesAmp)
  schedulek("_Aves_osc", (0.45 * DurRand), (0.24 * DurRand), SchannelName, (2000 * FreqScale), (800 * FreqScale), 0.2, Bluebird1, gAvesAmp)
  schedulek("_Aves_osc", (0.93 * DurRand), (0.03 * DurRand), SchannelName, (2200 * FreqScale), (400 * FreqScale), 0.1, gAvesRampUp, gAvesAmp)
  schedulek("_Aves_osc", (0.97 * DurRand), (0.1 * DurRand), SchannelName, (1950 * FreqScale), (100 * FreqScale), 0.15, Bluebird2, gAvesAmp)
  schedulek("_Aves_osc", (1.21 * DurRand), (0.15 * DurRand), SchannelName, (2000 * FreqScale), (600 * FreqScale), 0.2, Bluebird3, gAvesAmp)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// (American) Robin (Turdus migratorius)
// https://en.wikipedia.org/wiki/American_robin
// Habitat: woodland, more open farmland, urban areas
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_robin, a, pJ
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
  Robin1:i = ftgenonce(0, 0, -1000, 7, 0, 120, 0.7, 180, 0, 500, 1, 200, 0.5)
  Robin2:i = ftgenonce(0, 0, -1000, 7, 0.1, 80, 0.7, 220, 0, 50, 1, 50, 0.3, 600, 0.3)
  Robin3:i = ftgenonce(0, 0, -1000, 7, 0, 100, 1, 100, 0.7, 150, 0.7, 300, 0.3, 50, 0.5, 100, 0, 100, 0.2, 100, 0)
  Robin4:i = ftgenonce(0, 0, -1000, 7, 0.2, 250, 1, 350, 0.7, 300, 0, 100, 0.1)
  Robin5:i = gAvesRampDown
  Robin6:i = ftgenonce(0, 0, -1000, 7, 0.5, 100, 0, 100, 0.1, 100, 0, 100, 1, 100, 0, 100, 1, 100, 0.5, 300, 0.2)

  // Create partial harmonic amp ftables
  RobinHarm:i = ftgenonce(0, 0, 2, 2, 1, 0.1)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_robin-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_oscbank", 0, (0.06 * DurRand), SchannelName, (2000 * FreqScale), (800 * FreqScale), 0.15, Robin1, gAvesMainAmp, RobinHarm)
  schedulek("_Aves_oscbank", (0.11 * DurRand), (0.1 * DurRand), SchannelName, (2000 * FreqScale), (900 * FreqScale), 0.15, Robin2, gAvesMainAmp, RobinHarm)
  schedulek("_Aves_oscbank", (0.59 * DurRand), (0.24 * DurRand), SchannelName, (2000 * FreqScale), (2000 * FreqScale), 0.25, Robin3, gAvesMainAmp, RobinHarm)
  schedulek("_Aves_oscbank", (1.18 * DurRand), (0.13 * DurRand), SchannelName, (1900 * FreqScale), (1600 * FreqScale), 0.2, Robin4, gAvesMainAmp, RobinHarm)
  schedulek("_Aves_oscbank", (1.35 * DurRand), (0.11 * DurRand), SchannelName, (2200 * FreqScale), (1200 * FreqScale), 0.25, Robin5, gAvesMainAmp, RobinHarm)
  schedulek("_Aves_oscbank", (1.86 * DurRand), (0.21 * DurRand), SchannelName, (1950 * FreqScale), (2000 * FreqScale), 0.15, Robin6, gAvesMainAmp, RobinHarm)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// Chuck-will's-widow (Antrostomus carolinensis)
// https://en.wikipedia.org/wiki/Chuck-will%27s-widow
// Habitat: near swamps, rocky uplands and pine woods
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_wills_widow, a, pJ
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
  Widow1:i = ftgenonce(0, 0, -1000, 7, 0, 100, 0.1, 150, 1, 250, 0.3, 300, 0.7, 200, 0)
  Widow2:i = ftgenonce(0, 0, -1000, 7, 0.2, 300, 1, 200, 0.3, 100, 0.7, 300, 0.1, 100, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_wills_widow-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.03 * DurRand), SchannelName, (1000 * FreqScale), (800 * FreqScale), 0.1, gAvesRampDown, gAvesAmp)
  schedulek("_Aves_osc", (0.27 * DurRand), (0.2 * DurRand), SchannelName, (1000 * FreqScale), (1000 * FreqScale), 0.2, Widow1, gAvesAmp)
  schedulek("_Aves_osc", (0.51 * DurRand), (0.29 * DurRand), SchannelName, (900 * FreqScale), (1100 * FreqScale), 0.2, Widow2, gAvesAmp)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// Indigo bunting (Passerina cyanea)
// https://en.wikipedia.org/wiki/Indigo_bunting
// Habitat: brushy forest edges, open deciduous woods, farmland
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_indigo_bunting, a, pJ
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
  BuntingV:i = ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
  BuntingY:i = ftgenonce(0, 0, -1000, 7, 1, 500, 0, 500, 0.9)
  BuntingN:i = ftgenonce(0, 0, -1000, 7, 0.8, 300, 1, 400, 0.2, 300, 0)
  BuntingZ:i = ftgenonce(0, 0, -1000, 7, 1, 100, 0.5, 150, 0.9, 750, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_indigo_bunting-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.08 * DurRand), SchannelName, (3000 * FreqScale), (700 * FreqScale), 0.25, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (0.12 * DurRand), (0.02 * DurRand), SchannelName, (6200 * FreqScale), (1000 * FreqScale), 0.05, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (0.15 * DurRand), (0.15 * DurRand), SchannelName, (3500 * FreqScale), (2300 * FreqScale), 0.1, BuntingV, gAvesMainAmp)
  schedulek("_Aves_osc", (0.34 * DurRand), (0.02 * DurRand), SchannelName, (6200 * FreqScale), (1800 * FreqScale), 0.05, BuntingZ, gAvesMainAmp)
  schedulek("_Aves_osc", (0.4 * DurRand), (0.15 * DurRand), SchannelName, (3400 * FreqScale), (2300 * FreqScale), 0.1, BuntingV, gAvesMainAmp)
  schedulek("_Aves_osc", (0.6 * DurRand), (0.1 * DurRand), SchannelName, (3400 * FreqScale), (800 * FreqScale), 0.2, BuntingV, gAvesMainAmp)
  schedulek("_Aves_osc", (0.73 * DurRand), (0.03 * DurRand), SchannelName, (4100 * FreqScale), (2000 * FreqScale), 0.05, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (0.85 * DurRand), (0.08 * DurRand), SchannelName, (3400 * FreqScale), (800 * FreqScale), 0.2, BuntingV, gAvesMainAmp)
  schedulek("_Aves_osc", (1 * DurRand), (0.03 * DurRand), SchannelName, (4100 * FreqScale), (2000 * FreqScale), 0.05, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.1 * DurRand), (0.08 * DurRand), SchannelName, (3700 * FreqScale), (300 * FreqScale), 0.1, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.2 * DurRand), (0.1 * DurRand), SchannelName, (4100 * FreqScale), (2200 * FreqScale), 0.15, BuntingY, gAvesMainAmp)
  schedulek("_Aves_osc", (1.32 * DurRand), (0.05 * DurRand), SchannelName, (3700 * FreqScale), (300 * FreqScale), 0.1, gAvesRampDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.41 * DurRand), (0.1 * DurRand), SchannelName, (4100 * FreqScale), (2200 * FreqScale), 0.15, BuntingY, gAvesMainAmp)
  schedulek("_Aves_osc", (1.54 * DurRand), (0.07 * DurRand), SchannelName, (5200 * FreqScale), (1800 * FreqScale), 0.2, BuntingN, gAvesMainAmp)
  schedulek("_Aves_osc", (1.65 * DurRand), (0.08 * DurRand), SchannelName, (3000 * FreqScale), (1500 * FreqScale), 0.15, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_osc", (1.8 * DurRand), (0.07 * DurRand), SchannelName, (5200 * FreqScale), (1800 * FreqScale), 0.2, BuntingN, gAvesMainAmp)
  schedulek("_Aves_osc", (1.93 * DurRand), (0.08 * DurRand), SchannelName, (3000 * FreqScale), (1500 * FreqScale), 0.15, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_osc", (2.03 * DurRand), (0.07 * DurRand), SchannelName, (5200 * FreqScale), (1800 * FreqScale), 0.1, BuntingN, gAvesMainAmp)
  schedulek("_Aves_osc", (2.11 * DurRand), (0.08 * DurRand), SchannelName, (3000 * FreqScale), (1500 * FreqScale), 0.1, gAvesRampUp, gAvesMainAmp)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// Painted bunting (Passerina ciris)
// https://en.wikipedia.org/wiki/Painted_bunting
// Habitat: woodlands edges, thickets, brush/scrubs (near rivers)
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_painted_bunting, a, pJ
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
  BuntingUp:i = gAvesRampUp
  BuntingDown:i = gAvesRampDown
  Bunting3:i = ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0)
  Bunting4:i = ftgenonce(0, 0, -1000, 7, 0.7, 150, 0, 250, 1, 400, 1, 200, 0.5)
  Bunting5:i = ftgenonce(0, 0, -1000, 7, 1, 250, 0.4, 500, 0.5, 250, 0)
  Bunting6:i = ftgenonce(0, 0, -1000, 7, 0.3, 400, 0.4, 100, 1, 100, 0.2, 400, 0)
  Bunting7:i = ftgenonce(0, 0, -1000, 7, 0.4, 250, 0, 100, 1, 150, 0, 150, 1, 100, 0, 100, 1, 150, 0)
  Bunting8:i = ftgenonce(0, 0, -1000, 7, 0, 500, 1, 500, 0.5)
  Bunting9:i = ftgenonce(0, 0, -1000, 7, 0.3, 300, 1, 300, 0.3, 400, 0)
  BuntingAmp1:i = ftgenonce(0, 0, -1000, 7, 0, 900, 1, 100, 0)
  BuntingAmp2:i = ftgenonce(0, 0, -1000, 7, 0, 100, 0.5, 50, 0, 250, 1, 500, 1, 100, 0)
  BuntingAmp3:i = ftgenonce(0, 0, -1000, 7, 0, 50, 1, 250, 1, 200, 0.3, 400, 1, 100, 0)
  BuntingAmp4:i = ftgenonce(0, 0, -1000, 7, 0, 50, 1, 250, 0.2, 300, 0.2, 300, 1, 100, 0)
  BuntingAmp5:i = ftgenonce(0, 0, -1000, 7, 0, 100, 0.5, 400, 0.5, 400, 1, 100, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_painted_bunting-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.1 * DurRand), SchannelName, (3100 * FreqScale), (900 * FreqScale), 0.05, BuntingUp, BuntingAmp1)
  schedulek("_Aves_osc", (0.16 * DurRand), (0.07 * DurRand), SchannelName, (4100 * FreqScale), (700 * FreqScale), 0.15, BuntingDown, gAvesMainAmp)
  schedulek("_Aves_osc", (0.31 * DurRand), (0.12 * DurRand), SchannelName, (3700 * FreqScale), (1000 * FreqScale), 0.2, Bunting3, gAvesMainAmp)
  schedulek("_Aves_osc", (0.47 * DurRand), (0.08 * DurRand), SchannelName, (2300 * FreqScale), (1600 * FreqScale), 0.15, Bunting4, BuntingAmp2)
  schedulek("_Aves_osc", (0.63 * DurRand), (0.1 * DurRand), SchannelName, (4000 * FreqScale), (1000 * FreqScale), 0.25, BuntingUp, gAvesTap)
  schedulek("_Aves_osc", (0.75 * DurRand), (0.12 * DurRand), SchannelName, (2300 * FreqScale), (1700 * FreqScale), 0.2, Bunting5, gAvesMainAmp)
  schedulek("_Aves_osc", (0.91 * DurRand), (0.15 * DurRand), SchannelName, (3800 * FreqScale), (2200 * FreqScale), 0.3, Bunting6, BuntingAmp3)
  schedulek("_Aves_osc", (1.13 * DurRand), (0.1 * DurRand), SchannelName, (2300 * FreqScale), (1600 * FreqScale), 0.15, Bunting7, gAvesMainAmp)
  schedulek("_Aves_osc", (1.25 * DurRand), (0.02 * DurRand), SchannelName, (3200 * FreqScale), (1000 * FreqScale), 0.1, BuntingDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.28 * DurRand), (0.02 * DurRand), SchannelName, (3200 * FreqScale), (1000 * FreqScale), 0.1, BuntingDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.31 * DurRand), (0.02 * DurRand), SchannelName, (3200 * FreqScale), (1000 * FreqScale), 0.1, BuntingDown, gAvesMainAmp)
  schedulek("_Aves_osc", (1.35 * DurRand), (0.03 * DurRand), SchannelName, (4000 * FreqScale), (2000 * FreqScale), 0.12, Bunting8, BuntingAmp4)
  schedulek("_Aves_osc", (1.42 * DurRand), (0.1 * DurRand), SchannelName, (2300 * FreqScale), (1700 * FreqScale), 0.2, Bunting9, BuntingAmp5)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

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

// Kentucky warbler (Geothlypis formosa)
// https://en.wikipedia.org/wiki/Kentucky_warbler
// Habitat: Deciduous forest
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_kentucky_warbler, a, pJ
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
  KentuckyStart:i = ftgenonce(0, 0, -1000, 7, 0.3, 500, 1, 500, 0)
  KentuckyDown:i = ftgenonce(0, 0, -1000, 7, 0.9, 100, 1, 900, 0)
  KentuckyTrill:i = ftgenonce(0, 0, -1000, 7, 1, 250, 0, 250, 0, 250, 1, 250, 0)

  // Create partial harmonic amp ftables
  KentuckyHarm0:i = ftgenonce(0, 0, 2, 2, 1, 0.03)
  KentuckyHarm1:i = ftgenonce(0, 0, 2, 2, 1, 0.01)
  KentuckyHarm2:i = ftgenonce(0, 0, 2, 2, 1, 0.1)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_kentucky_warbler-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_oscbank", 0, (0.02 * DurRand), SchannelName, (3800 * FreqScale), (200 * FreqScale), 0.05, KentuckyStart, gAvesMainAmp, KentuckyHarm0)
  schedulek("_Aves_oscbank", (0.05 * DurRand), (0.03 * DurRand), SchannelName, (4300 * FreqScale), (200 * FreqScale), 0.15, gAvesRampUp, gAvesMainAmp, KentuckyHarm2)
  schedulek("_Aves_oscbank", (0.08 * DurRand), (0.02 * DurRand), SchannelName, (3200 * FreqScale), (100 * FreqScale), 0.1, KentuckyDown, gAvesMainAmp, KentuckyHarm2)

  Index:k = 0
  while (Index < 4) do
  schedulek("_Aves_oscbank", ((0.15 + 0.35 * Index) * DurRand), (0.05 * DurRand), SchannelName, (3000 * FreqScale), (800 * FreqScale), 0.15, KentuckyStart, gAvesMainAmp, KentuckyHarm1)
  schedulek("_Aves_oscbank", ((0.22 + 0.35 * Index) * DurRand), (0.06 * DurRand), SchannelName, (3100 * FreqScale), (1200 * FreqScale), 0.1, KentuckyDown, gAvesMainAmp, KentuckyHarm1)
  schedulek("_Aves_oscbank", ((0.3 + 0.35 * Index) * DurRand), (0.06 * DurRand), SchannelName, (3200 * FreqScale), (1200 * FreqScale), 0.1, KentuckyDown, gAvesMainAmp, KentuckyHarm1)
  schedulek("_Aves_oscbank", ((0.38 + 0.35 * Index) * DurRand), (0.05 * DurRand), SchannelName, (4600 * FreqScale), (100 * FreqScale), 0.2, KentuckyTrill, gAvesMainAmp, KentuckyHarm2)
  Index += 1
  od

  Index = 0
  while (Index < 2) do
  schedulek("_Aves_oscbank", ((1.45 + 0.25 * Index) * DurRand), (0.05 * DurRand), SchannelName, (2800 * FreqScale), (800 * FreqScale), 0.15, KentuckyStart, gAvesMainAmp, KentuckyHarm1)
  schedulek("_Aves_oscbank", ((1.52 + 0.25 * Index) * DurRand), (0.06 * DurRand), SchannelName, (2700 * FreqScale), (1200 * FreqScale), 0.1, KentuckyDown, gAvesMainAmp, KentuckyHarm1)
  schedulek("_Aves_oscbank", ((1.6 + 0.25 * Index) * DurRand), (0.05 * DurRand), SchannelName, (4700 * FreqScale), (100 * FreqScale), 0.25, KentuckyTrill, gAvesMainAmp, KentuckyHarm2)
  Index += 1
  od
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// Great horned owl (Bubo virginianus)
// https://en.wikipedia.org/wiki/Great_horned_owl
// Habitat: trees bordering almost any landscape
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_great_horned_owl, a, pJ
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
  HornedOwlUp:i = ftgenonce(0, 0, -1000, 7, 0, 300, 1, 700, 1)

  // Create partial harmonic amp ftables
  HornedOwlHarm:i = ftgenonce(0, 0, 8, 2, 1, 0, 0.02, 0, 0, 0, 0.01, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_great_horned_owl-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_oscbank", 0, (0.1 * DurRand), SchannelName, (300 * FreqScale), (0 * FreqScale), 0.1, gAvesMainAmp, gAvesMainAmp, HornedOwlHarm)
  schedulek("_Aves_oscbank", (0.3 * DurRand), (0.4 * DurRand), SchannelName, (293 * FreqScale), (6 * FreqScale), 0.1, gAvesRampDown, gAvesMainAmp, HornedOwlHarm)
  schedulek("_Aves_oscbank", (1.45 * DurRand), (0.35 * DurRand), SchannelName, (293 * FreqScale), (7 * FreqScale), 0.1, HornedOwlUp, gAvesMainAmp, HornedOwlHarm)
  schedulek("_Aves_oscbank", (2.2 * DurRand), (0.2 * DurRand), SchannelName, (300 * FreqScale), (-9 * FreqScale), 0.1, HornedOwlUp, gAvesMainAmp, HornedOwlHarm)
  endif

  // Read and output the audio
  aOut:a = chnget:a(SchannelName)
  chnclear(SchannelName)
  xout (aOut)
  kPlay = 0
endop

// the twelve keys of an octave are twelve birds, from C to B:
// bobwhite, cedar waxwing, western meadowlark, eastern bluebird, american robin, chuck-will's-widow, indigo bunting, painted bunting, black-throated sparrow, orchard oriole, kentucky warbler, great horned owl
// each octave above middle C makes them younger, and each octave below older

instr 1
  cps:i = p4                     // Pitch
  amp:i = p5                     // Loudness
  room:k init 0.35               // Forest, 0 to 1
  Key:i = round(12 * logbtwo(cps / cpsmidinn(60)))
  Oct:i = floor(Key / 12)
  iBird:i = Key - Oct * 12
  Age:i = 3 - 2 * 2^(Oct * 0.4)  // 1 is grown up
  aBird:a init 0
  if iBird == 0 then
  aBird = m_aves_bobwhite(Age)
  elseif iBird == 1 then
  aBird = m_aves_cedar_waxwing(Age)
  elseif iBird == 2 then
  aBird = m_aves_meadowlark(Age)
  elseif iBird == 3 then
  aBird = m_aves_eastern_bluebird(Age)
  elseif iBird == 4 then
  aBird = m_aves_robin(Age)
  elseif iBird == 5 then
  aBird = m_aves_wills_widow(Age)
  elseif iBird == 6 then
  aBird = m_aves_indigo_bunting(Age)
  elseif iBird == 7 then
  aBird = m_aves_painted_bunting(Age)
  elseif iBird == 8 then
  aBird = m_aves_black_throated_sparrow(Age)
  elseif iBird == 9 then
  aBird = m_aves_orchard_oriole(Age)
  elseif iBird == 10 then
  aBird = m_aves_kentucky_warbler(Age)
  elseif iBird == 11 then
  aBird = m_aves_great_horned_owl(Age)
  endif
  aL:a, aR:a pan2 aBird * amp, 0.15 + 0.7 * iBird / 11
  outs aL * 3, aR * 3
  gaL = gaL + aL * room
  gaR = gaR + aR * room
endin

instr 99                         // the forest
  aL:a, aR:a reverbsc gaL, gaR, 0.82, 9000
  outs (aL * 0.5) * 3, (aR * 0.5) * 3
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i 99 0     29.1
i 1  0.00  1.00 261.626 .9  // bobwhite
i 1  1.15  0.70 277.183 .9  // cedar waxwing
i 1  2.00  1.79 293.665 .9  // western meadowlark
i 1  3.94  1.56 311.127 .9  // eastern bluebird
i 1  5.65  2.29 329.628 .9  // american robin
i 1  8.09  1.00 349.228 .9  // chuck-will's-widow
i 1  9.24  2.41 369.994 .9  // indigo bunting
i 1  11.80 1.71 391.995 .9  // painted bunting
i 1  13.66 4.73 415.305 .9  // black-throated sparrow
i 1  18.54 2.37 440.000 .9  // orchard oriole
i 1  21.06 2.11 466.164 .9  // kentucky warbler
i 1  23.32 2.60 493.883 .9  // great horned owl
e
</CsScore>
</CsoundSynthesizer>
