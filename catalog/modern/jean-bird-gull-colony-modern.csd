<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bird-gull-colony-modern.csd: Gull Colony
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Gull colony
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

// Gull colony
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_gull_colony, a, pJ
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
  GullStart:i = ftgenonce(0, 0, -1000, 7, 0, 100, 1, 100, 0.5, 200, 0.6, 200, 0.5, 400, 0)
  GullEnd:i = ftgenonce(0, 0, -1000, 7, 0, 50, 1, 50, 0.5, 800, 0.4, 100, 0)
  Gull1:i = ftgenonce(0, 0, -1000, 7, 0, 100, 1, 200, 0.5, 500, 0.5, 200, 0)

  // Create partial harmonic amp ftables
  GullHarm:i = ftgenonce(0, 0, -7, 2, 0.1, 1, 0.1, 0.01, 0.09, 0.01, 0.01)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_gull_colony-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_oscbank", 0, (0.8 * DurRand), SchannelName, (1180 * FreqScale), (1180 * FreqScale), 0.08, GullEnd, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (1.25 * DurRand), (0.9 * DurRand), SchannelName, (1180 * FreqScale), (1180 * FreqScale), 0.07, GullEnd, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (2.5 * DurRand), (1.0 * DurRand), SchannelName, (1050 * FreqScale), (1050 * FreqScale), 0.08, GullEnd, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (4.55 * DurRand), (0.05 * DurRand), SchannelName, (1180 * FreqScale), (1180 * FreqScale), 0.06, GullStart, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (4.7 * DurRand), (0.1 * DurRand), SchannelName, (1180 * FreqScale), (1180 * FreqScale), 0.08, GullStart, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (4.9 * DurRand), (0.1 * DurRand), SchannelName, (1180 * FreqScale), (1180 * FreqScale), 0.09, GullStart, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (5.1 * DurRand), (0.1 * DurRand), SchannelName, (1180 * FreqScale), (1180 * FreqScale), 0.1, Gull1, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (5.2 * DurRand), (0.4 * DurRand), SchannelName, (1050 * FreqScale), (1050 * FreqScale), 0.1, GullEnd, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (6.0 * DurRand), (0.8 * DurRand), SchannelName, (1050 * FreqScale), (1050 * FreqScale), 0.1, GullEnd, gAvesAmp, GullHarm)
  schedulek("_Aves_oscbank", (7.2 * DurRand), (1.8 * DurRand), SchannelName, (1050 * FreqScale), (1050 * FreqScale), 0.1, GullEnd, gAvesAmp, GullHarm)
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
  Bird:a = m_aves_gull_colony(Age)
  aL:a, aR:a pan2 Bird * amp, 0.3 + rnd31(0.2, 0) + 0.2
  outs aL * 8.7, aR * 8.7
endin
</CsInstruments>
<CsScore>
i 1 0     9.07 440 1
i 1 9.67  9.07 440 1
i 1 19.34 9.07 587 .7  // a young one answers
e
</CsScore>
</CsoundSynthesizer>
