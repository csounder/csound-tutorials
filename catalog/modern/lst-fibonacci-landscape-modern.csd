<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-fibonacci-landscape-modern.csd: Landscape in Fibonacci Time
// Richard Boulanger. From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Global variables for reverb bus
gToRevL@global:a init 0
gToRevR@global:a init 0

// ; INSTRUMENT 1: THE OCEAN & BASE PADS (The Constant Matrix)
instr 1999                                       // the end
  event_i "e", 0, 94
endin

instr 1
  // Ocean Engine
  SeaLFO:k = oscil:k(0.5, 0.07)
  Pink:a = pinkish(0.15 * (0.5 + (SeaLFO * 0.5)))
  White:a = noise(0.04 * (0.3 + (SeaLFO * 0.7)), 0)

  CutLPF:k = 250 + (SeaLFO * 450)
  WaveL:a = butterlp(Pink + White, CutLPF)
  WaveR:a = butterlp(Pink + White, CutLPF + 30)  // Slight offset

  // Evolving Pads Loop
  Time:k = timeinsts()
  Phase:k = Time % 64

  Bass:a = poscil:a(0.04 * oscil(1, 0.02), 132)  // Deep Anchor

  EnvA:k = (Phase < 32 ? 1.0 - (Phase / 32.0) : 0.0)
  EnvB:k = (Phase >= 16 && Phase < 48 ? 1.0 - abs((Phase - 32) / 16.0) : 0.0)
  EnvC:k = (Phase >= 32 ? (Phase - 32.0) / 32.0 : 0.0)

  PadA:a = poscil(0.03 * EnvA, 396) + poscil(0.02 * EnvA, 528)
  PadB:a = poscil(0.03 * EnvB, 417) + poscil(0.02 * EnvB, 639)
  PadC:a = poscil(0.02 * EnvC, 741) + poscil(0.015 * EnvC, 852)

  PadMix:a = Bass + PadA + PadB + PadC

  // Fade-in and fade-out envelope for the whole instrument
  Dur:i = p3
  MasterEnv:k = linsegr:k(0, 4, 1, 6, 0)

  // Output direct clean Sea and route Pads to spatial effects
  outs (WaveL * MasterEnv) * 5.1, (WaveR * MasterEnv) * 5.1

  gToRevL = gToRevL + (PadMix * 0.4)
  gToRevR = gToRevR + (PadMix * 0.4)
endin

// ; INSTRUMENT 2: THE SACRED WIND (Resonating at 741 Hz & 417 Hz)
instr 2
  // Instrument Time Envelopes (Fades in over 8s, out over 8s)
  Env:k = linsegr:k(0, 8, 0.08, 8, 0)

  // Slow wind-gust fluctuation
  Gust:k = oscil:k(0.5, 0.05)
  CenterFreq:k = 500 + (Gust * 200)              // Drifts naturally

  aNoise:a = pinkish(Env)

  // Force the chaotic wind noise to strictly vibrate at Solfeggio tones
  Res1:a = reson(aNoise, 417, 15, 1)             // Resonates at 417 Hz
  Res2:a = reson(aNoise, 741, 10, 1)             // Resonates at 741 Hz

  WindMix:a = (Res1 * 0.5) + (Res2 * 0.5)
  WindBal:a = balance(WindMix, aNoise)           // Match original volume profile

  // Slow auto-panning across the wind landscape
  kPan:k = oscil:k(0.5, 0.03)
  aL:a = WindBal * (0.5 + kPan)
  aR:a = WindBal * (0.5 - kPan)

  outs aL * 5.1, aR * 5.1

  // Feed a piece of the wind into the master cavern
  gToRevL = gToRevL + (aL * 0.3)
  gToRevR = gToRevR + (aR * 0.3)
endin

// ; INSTRUMENT 3: THE SACRED CRICKETS (Resonating at 852 Hz & 528 Hz)
instr 3
  Env:k = linsegr:k(0, 5, 0.03, 5, 0)

  // Crickets chirp via high-frequency pulse trains
  ChirpRate:k = oscil:k(1, 4)                    // Slower rhythmic pulsation
  Pulse:a = mpulse(1, 0.04 + (ChirpRate * 0.01))

  // Filter the raw pulses to create sharp, crisp body textures
  Body:a = butterhp(Pulse, 3000)
  Crickets:a = noise(0.1 * Env, 0)
  Gated:a = Crickets * Body

  // Sharply tune the crickets to high frequencies
  Tune1:a = reson(Gated, 528 * 2, 4, 1)          // Octave harmonic of 528 Hz
  Tune2:a = reson(Gated, 852, 2, 1)              // Piercing 852 Hz

  CrickMix:a = (Tune1 * 0.6) + (Tune2 * 0.4)
  CrickBal:a = balance(CrickMix, Gated)

  // Spatial separation (Left vs Right cricket positions)
  outs (CrickBal * 0.7) * 5.1, (CrickBal * 0.3) * 5.1

  gToRevL = gToRevL + (CrickBal * 0.5)
  gToRevR = gToRevR + (CrickBal * 0.5)
endin

// ; INSTRUMENT 4: THE SACRED SACRAMENTAL FIRE (Resonating at 396 Hz)
instr 4
  Env:k = linsegr:k(0, 6, 0.07, 6, 0)

  // Crackling embers are created via fast, sparse random impulses
  Crackles:a = dust2:a(0.5, 12)                  // 12 crackles a second on average

  // The low-frequency warm "thump" of the flames
  Flames:a = pinkish(0.15)
  LowFlame:a = butterlp(Flames, 120)

  // Tune the sharp crackles to resonate purely at the Root (396 Hz)
  TunedEmbers:a = reson(Crackles, 396, 8, 1)
  EmbersBal:a = balance(TunedEmbers, Crackles)

  FireMix:a = LowFlame + (EmbersBal * 0.4)
  FireOut:a = FireMix * Env

  outs (FireOut * 0.4) * 5.1, (FireOut * 0.6) * 5.1 // Slightly offset panned right

  gToRevL = gToRevL + (FireOut * 0.2)
  gToRevR = gToRevR + (FireOut * 0.2)
endin

// ; INSTRUMENT 5: THE GLOBAL REVERB MATRIX (Always Active)
instr 5
  // Capture the inputs, apply reverb, and clean the buffer paths
  RevL:a, RevR:a reverbsc gToRevL, gToRevR, 0.94, 6000
  outs RevL * 5.1, RevR * 5.1

  // Clear global mixing buses for the next k-cycle
  gToRevL = 0
  gToRevR = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 94  // stops after 94 seconds
// The original lasts 377 seconds, a Fibonacci number. This score is one fifth of it: multiply
// the start times and the long durations by 5 to hear the whole form (0 21 34 55 89 144 233 377).
//  Opcode  Inst  StartTime   Duration
i 5 0 90  // Reverb tail running past the master stop

i 1 0    75.4  // The Ocean Base: Starts at 0, spans to full Fib number
i 2 6.8  39.8  // The Wind: Enters at 34s, plays for 199s
i 4 11   64.4  // The Fire: Enters at 55s, plays for 322s
i 3 28.8 33.2  // Crickets: Enters at 144s, plays for 166s
</CsScore>
</CsoundSynthesizer>
