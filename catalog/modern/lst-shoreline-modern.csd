<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-shoreline-modern.csd: Shoreline with Changing Chords
// Richard Boulanger. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Frequencies Table
gSolfeggio@global:i = ftgen(1, 0, 8, -2, 132, 396, 417, 528, 639, 741, 852)

instr 1
  // ; advanced stereo ocean shoreline
  // Master LFO for the rolling waves (approx. 14-second cycles)
  SeaLFO:k = oscil:k(0.5, 0.07)

  // Two different noise profiles for realistic texture
  Pink:a = pinkish(0.15 * (0.5 + (SeaLFO * 0.5)))    // Deep body of the wave
  White:a = noise(0.05 * (0.3 + (SeaLFO * 0.7)), 0)  // The crashing foam

  // Dynamic filters: opening up high frequencies as waves peak
  CutLPF:k = 250 + (SeaLFO * 450)
  WaveL:a = butterlp(Pink + White, CutLPF)

  // Slightly offset the right channel filter for realistic spatial movement
  CutRPF:k = 220 + (SeaLFO * 480)
  WaveR:a = butterlp(Pink + White, CutRPF)

  // ; evolving generative harmonies & deep bass
  // We track global time to smoothly transition chords every 16 seconds
  Time:k = timeinsts()
  Phase:k = Time % 64                                // Loops a 64-second macro-composition cleanly

  // 1. Sub-Bass Anchor (132 Hz)
  BassEnv:k = oscil:k(0.05, 0.02)
  Bass:a = poscil:a(BassEnv, 132)

  // 2. Evolving Voice Chords (Smooth crossfading between intervals)
  EnvA:k = (Phase < 32 ? 1.0 - (Phase / 32.0) : 0.0)
  EnvB:k = (Phase >= 16 && Phase < 48 ? 1.0 - abs((Phase - 32) / 16.0) : 0.0)
  EnvC:k = (Phase >= 32 ? (Phase - 32.0) / 32.0 : 0.0)

  // Pad Voice A: 396 Hz & 528 Hz
  PadA1:a = poscil:a(0.03 * EnvA, 396)
  PadA2:a = poscil:a(0.02 * EnvA, 528)

  // Pad Voice B: 417 Hz & 639 Hz
  PadB1:a = poscil:a(0.03 * EnvB, 417)
  PadB2:a = poscil:a(0.02 * EnvB, 639)

  // Pad Voice C: 528 Hz & 741 Hz & 852 Hz
  PadC1:a = poscil:a(0.02 * EnvC, 528)
  PadC2:a = poscil:a(0.015 * EnvC, 741)
  PadC3:a = poscil:a(0.01 * EnvC, 852)

  PadMix:a = Bass + PadA1 + PadA2 + PadB1 + PadB2 + PadC1 + PadC2 + PadC3

  // ; spatial luxury (chorus & reverb)
  // Gentle internal chorus to smear the digital edges of the sines
  ModL:a = oscil:a(0.0015, 0.15)
  DelL:a delayr 0.1
  ChoL:a = deltapi(0.04 + ModL)
  delayw PadMix

  ModR:a = oscil:a(0.002, 0.11)
  DelR:a delayr 0.1
  ChoR:a = deltapi(0.04 + ModR)
  delayw PadMix

  // Massive, warm space (94% feedback decay, lower high-frequency cutoff)
  RevL:a, RevR:a reverbsc ChoL, ChoR, 0.94, 5000

  // ; balanced mix out
  // We balance a heavy, sea presence with the lush, ambient chords
  OutL:a = (WaveL * 0.85) + (RevL * 0.45)
  OutR:a = (WaveR * 0.85) + (RevR * 0.45)

  outs OutL * 7, OutR * 7
endin
</CsInstruments>
<CsScore>
i 1 0 40  // as long as you like
e
</CsScore>
</CsoundSynthesizer>
