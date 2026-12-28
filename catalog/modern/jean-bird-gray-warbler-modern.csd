<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bird-gray-warbler-modern.csd: Black-throated Gray Warbler
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Black-throated gray warbler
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

// ck-throated gray warbler (Setophaga nigrescens)
// https://en.wikipedia.org/wiki/Black-throated_gray_warbler
// Habitat: various forests with underbrush and scrub lands
// iAge - simple age/size parameter between 0 and 1, where 0 is young/small
// (default: 1)
// kTrig - Optional trigger for the bird call, if omitted the call will be
// triggered once
opcode m_aves_gray_warbler, a, pJ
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
  GrayWarbler1:i = ftgenonce(0, 0, -1000, 7, 0.5, 20, 0.6, 20, 0.45, 20, 0.62, 20, 0.4, 20, 0.65, 20, 0.35, 20, 0.7, 40, 0.3, 20, 0.7, 20, 0.3, 20, 0.7, 10, 0.2, 50, 0.8, 50, 0.1, 50, 0.9, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 1, 50, 0, 50, 0.5)
  GrayWarbler2:i = ftgenonce(0, 0, -1000, 7, 0, 10, 0.4, 10, 0, 10, 0.4, 10, 0, 10, 0.4, 10, 0, 10, 0.4, 10, 0, 10, 0.4, 10, 0, 150, 0.8, 150, 0.3, 150, 1, 150, 0, 150, 0.8, 150, 0.4)
  GrayWarbler3:i = ftgenonce(0, 0, -1000, 7, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.6, 10, 1, 10, 0.55, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 10, 0.5, 10, 1, 400, 0)

  // Create the channel name for this bird
  UniqueID:i = rnd31(32768, 0) + 32768
  SchannelName:S = strcat("m_aves_gray_warbler-", sprintf("%f", UniqueID))
  chn_a(SchannelName, 3)

  // Schedule the audio generating instruments
  if (kPlay == 1) then
  schedulek("_Aves_osc", 0, (0.12 * DurRand), SchannelName, (3700 * FreqScale), (600 * FreqScale), 0.05, GrayWarbler1, gAvesMainAmp)
  schedulek("_Aves_osc", (0.18 * DurRand), (0.08 * DurRand), SchannelName, (3000 * FreqScale), (800 * FreqScale), 0.07, GrayWarbler2, gAvesMainAmp)
  schedulek("_Aves_osc", (0.28 * DurRand), (0.12 * DurRand), SchannelName, (3700 * FreqScale), (600 * FreqScale), 0.12, GrayWarbler1, gAvesMainAmp)
  schedulek("_Aves_osc", (0.44 * DurRand), (0.08 * DurRand), SchannelName, (3000 * FreqScale), (800 * FreqScale), 0.15, GrayWarbler2, gAvesMainAmp)
  schedulek("_Aves_osc", (0.54 * DurRand), (0.12 * DurRand), SchannelName, (3700 * FreqScale), (600 * FreqScale), 0.2, GrayWarbler1, gAvesMainAmp)
  schedulek("_Aves_osc", (0.72 * DurRand), (0.08 * DurRand), SchannelName, (3000 * FreqScale), (800 * FreqScale), 0.25, GrayWarbler2, gAvesMainAmp)
  schedulek("_Aves_osc", (0.82 * DurRand), (0.12 * DurRand), SchannelName, (3700 * FreqScale), (600 * FreqScale), 0.25, GrayWarbler1, gAvesMainAmp)
  schedulek("_Aves_osc", (0.96 * DurRand), (0.2 * DurRand), SchannelName, (3000 * FreqScale), (2000 * FreqScale), 0.2, GrayWarbler3, gAvesMainAmp)
  schedulek("_Aves_osc", (1.2 * DurRand), (0.02 * DurRand), SchannelName, (4500 * FreqScale), (500 * FreqScale), 0.05, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_osc", (1.25 * DurRand), (0.02 * DurRand), SchannelName, (4200 * FreqScale), (800 * FreqScale), 0.05, gAvesRampUp, gAvesMainAmp)
  schedulek("_Aves_osc", (1.3 * DurRand), (0.02 * DurRand), SchannelName, (4000 * FreqScale), (900 * FreqScale), 0.05, gAvesRampUp, gAvesMainAmp)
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
  Bird:a = m_aves_gray_warbler(Age)
  aL:a, aR:a pan2 Bird * amp, 0.3 + rnd31(0.2, 0) + 0.2
  outs aL * 3.9, aR * 3.9
endin
</CsInstruments>
<CsScore>
i 1 0    1.47 440 1
i 1 2.07 1.47 440 1
i 1 4.14 1.47 587 .7  // a young one answers
e
</CsScore>
</CsoundSynthesizer>
