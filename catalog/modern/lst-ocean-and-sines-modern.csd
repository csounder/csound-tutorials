<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-ocean-and-sines-modern.csd: Ocean and Three Sines
// Richard Boulanger. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // ; OCEAN WAVE GENERATOR (Pink-filtered White Noise)
  // Ultra-slow LFO to mimic natural breath / ocean wave cycles (~12 seconds)
  WaveLFO:k = oscil:k(0.5, 0.08)
  WaveAmp:k = 0.05 + (WaveLFO * 0.04)  // Gentle volume swelling

  // Generate raw white noise for the water texture
  aNoise:a = noise(WaveAmp, 0)

  // Dynamic low-pass filter: waves "open up" as they rush in, and muffle as they recede
  Cutoff:k = 300 + (WaveLFO * 400)
  Ocean:a = butterlp(aNoise, Cutoff)

  // ; a drone of three sines
  // We weave an incredibly slow, gentle breathing envelope for the pads
  PadEnv:k = oscil:k(0.04, 0.04)
  PadAmp:k = 0.04 + PadEnv

  // Voice 1: 396 Hz
  Sine1:a = poscil:a(PadAmp, 396)

  // Voice 2: 528 Hz
  Sine2:a = poscil:a(PadAmp * 0.8, 528)

  // Voice 3: 639 Hz
  Sine3:a = poscil:a(PadAmp * 0.7, 639)

  // Mix the tones together safely
  PadMix:a = Sine1 + Sine2 + Sine3

  // ; stereo chorus & deep reverb space
  // Immersive stereo widening using micro-delays
  ModL:a = oscil:a(0.002, 0.2)
  DelL:a delayr 0.1
  ChoL:a = deltapi(0.03 + ModL)
  delayw PadMix

  ModR:a = oscil:a(0.002, 0.15)
  DelR:a delayr 0.1
  ChoR:a = deltapi(0.03 + ModR)
  delayw PadMix

  // Pass everything into a massive, cavernous space (reverbsc)
  // Long decay time (0.92) to let the frequencies wash into one another smoothly
  RevL:a, RevR:a reverbsc ChoL, ChoR, 0.92, 8000

  // ; final mix out
  // Combine the ocean waves with the spatialized frequencies
  Left:a = (Ocean * 0.7) + (RevL * 0.6)
  Right:a = (Ocean * 0.7) + (RevR * 0.6)

  outs Left, Right
endin
</CsInstruments>
<CsScore>
i 1 0 40  // as long as you like
e
</CsScore>
</CsoundSynthesizer>
