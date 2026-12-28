<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fibonacci-grains-modern.csd: Dr.C: Grains by Fibonacci
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// Fibonacci numbers used throughout:
// 1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89
// Golden ratio Ï = 1.618

gReverbL@global:a init 0
gReverbR@global:a init 0

// Function tables
gSine@global:i = ftgen(1, 0, 8192, 10, 1)
gHann@global:i = ftgen(2, 0, 8192, 20, 2, 1)

// Main granular instrument
instr 1
  BaseFreq:i = p4
  Amp:i = p5
  iDensity:i = p6                               // grains per second (Fibonacci)
  GrainDur:i = p7                               // grain duration (Fibonacci)
  PitchRatio:i = p8                             // pitch ratio (Fibonacci)
  Section:i = p9                                // section number for parameter mapping

  // Envelope follows Fibonacci proportions
  // Attack:Sustain:Release = 3:5:8 (Fibonacci triplet)
  TotalDur:i = p3
  Attack:i = TotalDur * 0.1875                  // 3/16
  iRelease:i = TotalDur * 0.5                   // 8/16
  Sustain:i = TotalDur - Attack - iRelease

  AmpEnv:k = linseg(0, Attack, 1, Sustain, 1, iRelease, 0)

  // Frequency modulation with Fibonacci depth
  FreqMod:k = oscili(BaseFreq * 0.0618, 0.618)  // Ï-based modulation
  GrainFreq:k = BaseFreq * PitchRatio + FreqMod

  // Grain density modulation (oscillates between Fibonacci values)
  DensityMod:k = oscili(iDensity * 0.382, 0.382) // (Ï-1) based
  kDensity:k = iDensity + DensityMod

  // Pan follows golden ratio spiral
  kPan:k = oscili(0.618, 0.236)                 // Ï and Ï/3 related values

  // Granular synthesis using fof (formant wave function)
  Form:k = GrainFreq
  Fund:k = kDensity
  Oct:k = 0
  Band:k = 50
  Rise:k = GrainDur * 0.1
  Dur:k = GrainDur * 0.8
  Dec:k = GrainDur * 0.1
  Olaps:i = 55
  Grains:a = fof(AmpEnv * Amp, Fund, Form, Oct, Band, Rise, Dur, Dec, Olaps, gSine, gHann, p3)

  // Stereo placement
  aL:a = Grains * (0.5 - kPan * 0.5)
  aR:a = Grains * (0.5 + kPan * 0.5)

  // Send to reverb (Fibonacci wet ratio)
  gReverbL = gReverbL + aL * 0.382
  gReverbR = gReverbR + aR * 0.382

  outs aL, aR
endin

// Drone layer
instr 2
  Freq:i = p4
  Amp:i = p5

  AmpEnv:k = linseg(0, 1, 1, p3 - 2, 1, 1, 0)

  // Very dense grain cloud (89 grains/sec - high Fibonacci)
  Form:k = Freq
  Fund:k = 89
  Oct:k = 0
  Band:k = 30
  Rise:k = 0.005
  Dur:k = 0.045
  Dec:k = 0.005
  Olaps:i = 55
  Grains:a = fof(AmpEnv * Amp, Fund, Form, Oct, Band, Rise, Dur, Dec, Olaps, gSine, gHann, p3)

  gReverbL = gReverbL + Grains * 0.5
  gReverbR = gReverbR + Grains * 0.5

  outs Grains * 0.3, Grains * 0.3
endin

// Master reverb
instr 99
  ReverbL:a, ReverbR:a reverbsc gReverbL, gReverbR, 0.89, 8000
  outs ReverbL, ReverbR
  clear gReverbL, gReverbR
endin
</CsInstruments>
<CsScore>
// FIBONACCI STRUCTURE: 89 seconds (Fibonacci number)
// Sections: 5s, 8s, 13s, 21s, 34s, 8s (all Fibonacci, sum = 89)

// Master reverb
i 99 0 40

// Base frequency: 233.08 Hz (close to Fibonacci 233)

// SECTION 1: 0-5s (Duration=5, Fibonacci - Emergence)
// Density: 5 grains/sec, Duration: 0.013s, Pitch: 1/1
i 1 0     5 233.08    0.28 5 0.013 1 1
i 1 1     5 377.12344 0.24 5 0.013 1 1
i 1 2.618 5 466.16    0.20 5 0.013 1 1

// SECTION 2: 5-13s (Duration=8, Fibonacci - Building)
// Density: 8 grains/sec, Duration: 0.021s, Pitch: 2/3
i 1 5     8 233.08 0.32 8 0.021 0.6667 2
i 1 5.618 8 349.62 0.28 8 0.021 0.6667 2
i 1 6.5   8 466.16 0.26 8 0.021 0.6667 2
i 1 8     8 116.54 0.24 8 0.021 0.6667 2

// Drone enters
i 2 5 35 233.08 0.15

// SECTION 3: 13-26s (Duration=13, Fibonacci - Expansion)
// Density: 13 grains/sec, Duration: 0.034s, Pitch: 3/5
i 1 13     13 233.08    0.36 13 0.034 0.6 3
i 1 13.618 13 377.12344 0.32 13 0.034 0.6 3
i 1 15     13 466.16    0.30 13 0.034 0.6 3
i 1 16.618 13 144.04344 0.28 13 0.034 0.6 3
i 1 18     13 582.7     0.26 13 0.034 0.6 3
i 1 20     13 699.24    0.24 13 0.034 0.6 3

// SECTION 4: 26-47s (Duration=21, Fibonacci - First Climax)
// Density: 21 grains/sec, Duration: 0.055s, Pitch: 5/8
i 1 26     14     233.08    0.40 21 0.055 0.625 4
i 1 26.618 13.382 377.12344 0.36 21 0.055 0.625 4
i 1 28     12     466.16    0.34 21 0.055 0.625 4
i 1 29.618 10.382 116.54    0.32 21 0.055 0.625 4
i 1 31     9      582.7     0.30 21 0.055 0.625 4
i 1 33     7      349.62    0.32 21 0.055 0.625 4
i 1 34.618 5.382  699.24    0.28 21 0.055 0.625 4
i 1 37     3      174.81    0.26 21 0.055 0.625 4

// SECTION 5: 47-81s (Duration=34, Fibonacci - MAIN DEVELOPMENT)
// Density: 34 grains/sec, Duration: 0.089s, Pitch: 8/13

// Layer 2 - higher activity

// Layer 3 - peak density (Fibonacci t=55)

// Mid-section transition

// Final wave of Section 5

// SECTION 6: 81-89s (Duration=8, Fibonacci - CODA)
// Return to opening texture - Density: 5 grains/sec

// Final resonance

e
</CsScore>
</CsoundSynthesizer>
