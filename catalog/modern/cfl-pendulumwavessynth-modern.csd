<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-pendulumwavessynth-modern.csd: Pendulum Waves Synth
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

turnon 2

gsine@global:i = ftgen(1, 0, 4096, 10, 1)
gsaw@global:i = ftgen(2, 0, 32, 10, 1)
instr 1999             // the end
  event_i "e", 0, 7
endin

instr 1

  gain_:k init -18     // Amplitude: Gain, -96 to 0
  kgain:k = gain_
  kgain = ampdbfs(kgain)

  ampvel:i = 1 * p5 / 127

  atk:i = 3            // Amplitude: Attack, 0.002 to 8
  dcy:i = 0.002        // Amplitude: Decay, 0.002 to 8
  sus:i = 1            // Amplitude: Sustain, 0 to 1
  rel:i = 2            // Amplitude: Release, 0.008 to 8
  ampenv:k = madsr:k(atk, dcy, sus, rel)

  amp:k = kgain * ampvel * ampenv

  ifrq:i = cpsmidinn(p4)

  kpb:k init 0

  pbrng:i = 2          // Pitchbend range, 0 to 12
  kpb = powoftwo(kpb * pbrng / 12)

  kfrq:k = ifrq * kpb

  voices:i = 2         // Voice: Layer, 1 to 4
  detune_:k init 0.047245 // Voice: Detune, 0 to 1
  detune:k = detune_
  detune = detune * 0.05
  spread_:k init 1     // Voice: Spread, 0 to 1
  spread:k = spread_
  spread = spread * 0.5

  if voices == 1 then
  sig:a = oscilikt:a(amp, kfrq, 2)
  sigL:a = sig * 0.75
  sigR:a = sig * 0.75

  elseif voices == 2 then
  frq1:k = kfrq * (1 + detune)
  sig1:a = oscilikt:a(amp, frq1, 2)
  sig1L:a = sig1 * (0.5 + spread)
  sig1R:a = sig1 * (0.5 - spread)

  frq2:k = kfrq * (1 - detune)
  sig2:a = oscilikt:a(amp, frq2, 2)
  sig2L:a = sig2 * (0.5 - spread)
  sig2R:a = sig2 * (0.5 + spread)

  sigL = sig1L + sig2L
  sigR = sig1R + sig2R

  elseif voices == 3 then
  sig0:a = oscilikt:a(amp, kfrq, 2)
  sig0 = sig0 * 0.5

  frq1 = kfrq * (1 + detune)
  sig1 = oscilikt:a(amp, frq1, 2)
  sig1L = sig1 * (0.5 + spread)
  sig1R = sig1 * (0.5 - spread)

  frq2 = kfrq * (1 - detune)
  sig2 = oscilikt:a(amp, frq2, 2)
  sig2L = sig2 * (0.5 - spread)
  sig2R = sig2 * (0.5 + spread)

  sigL = sig0 + sig1L + sig2L
  sigR = sig0 + sig1R + sig2R

  elseif voices == 4 then
  frq1 = kfrq * (1 + detune / 2)
  sig1 = oscilikt:a(amp, frq1, 2)
  sig1L = sig1 * (0.5 + spread / 2)
  sig1R = sig1 * (0.5 - spread / 2)

  frq2 = kfrq * (1 - detune / 2)
  sig2 = oscilikt:a(amp, frq2, 2)
  sig2L = sig2 * (0.5 - spread / 2)
  sig2R = sig2 * (0.5 + spread / 2)

  frq3:k = kfrq * (1 + detune)
  sig3:a = oscilikt:a(amp, frq3, 2)
  sig3L:a = sig3 * (0.5 + spread)
  sig3R:a = sig3 * (0.5 - spread)

  frq4:k = kfrq * (1 - detune)
  sig4:a = oscilikt:a(amp, frq4, 2)
  sig4L:a = sig4 * (0.5 - spread)
  sig4R:a = sig4 * (0.5 + spread)

  sigL = sig1L + sig2L + sig3L + sig4L
  sigR = sig1R + sig2R + sig3R + sig4R
  endif

  LPFfrq_:k init 2200  // Lowpass frequency, 200 to 22000
  LPFfrq:k = LPFfrq_
  LPFfrq = port(LPFfrq, 0.01, -1)
  sigL = butlp(sigL, LPFfrq)
  sigR = butlp(sigR, LPFfrq)

  sigL = clip(sigL, 1, 0.95)
  sigR = clip(sigR, 1, 0.95)
  outs sigL * 16, sigR * 16

endin

instr 2

  rate:k init 0.5      // Speed, 0.1 to 20

  // write sine values at continuously changing freq into f-table 2

  k0:k = oscil:k(1, rate * 0 / 64 + 0.01, 1)
  tablew k0, 0, 2
  k1:k = oscil:k(1, rate * 1 / 64 + 0.01, 1)
  tablew k1, 1, 2
  k2:k = oscil:k(1, rate * 2 / 64 + 0.01, 1)
  tablew k2, 2, 2
  k3:k = oscil:k(1, rate * 3 / 64 + 0.01, 1)
  tablew k3, 3, 2
  k4:k = oscil:k(1, rate * 4 / 64 + 0.01, 1)
  tablew k4, 4, 2
  k5:k = oscil:k(1, rate * 5 / 64 + 0.01, 1)
  tablew k5, 5, 2
  k6:k = oscil:k(1, rate * 6 / 64 + 0.01, 1)
  tablew k6, 6, 2
  k7:k = oscil:k(1, rate * 7 / 64 + 0.01, 1)
  tablew k7, 7, 2
  k8:k = oscil:k(1, rate * 8 / 64 + 0.01, 1)
  tablew k8, 8, 2
  k9:k = oscil:k(1, rate * 9 / 64 + 0.01, 1)
  tablew k9, 9, 2
  k10:k = oscil:k(1, rate * 10 / 64 + 0.01, 1)
  tablew k10, 10, 2
  k11:k = oscil:k(1, rate * 11 / 64 + 0.01, 1)
  tablew k11, 11, 2
  k12:k = oscil:k(1, rate * 12 / 64 + 0.01, 1)
  tablew k12, 12, 2
  k13:k = oscil:k(1, rate * 13 / 64 + 0.01, 1)
  tablew k13, 13, 2
  k14:k = oscil:k(1, rate * 14 / 64 + 0.01, 1)
  tablew k14, 14, 2
  k15:k = oscil:k(1, rate * 15 / 64 + 0.01, 1)
  tablew k15, 15, 2

  // fold back

  k16:k = oscil:k(1, rate * (32 - 16) / 64 + 0.01, 1)
  tablew k16, 16, 2
  k17:k = oscil:k(1, rate * (32 - 17) / 64 + 0.01, 1)
  tablew k17, 17, 2
  k18:k = oscil:k(1, rate * (32 - 18) / 64 + 0.01, 1)
  tablew k18, 18, 2
  k19:k = oscil:k(1, rate * (32 - 19) / 64 + 0.01, 1)
  tablew k19, 19, 2
  k20:k = oscil:k(1, rate * (32 - 20) / 64 + 0.01, 1)
  tablew k20, 20, 2
  k21:k = oscil:k(1, rate * (32 - 21) / 64 + 0.01, 1)
  tablew k21, 21, 2
  k22:k = oscil:k(1, rate * (32 - 22) / 64 + 0.01, 1)
  tablew k22, 22, 2
  k23:k = oscil:k(1, rate * (32 - 23) / 64 + 0.01, 1)
  tablew k23, 23, 2
  k24:k = oscil:k(1, rate * (32 - 24) / 64 + 0.01, 1)
  tablew k24, 24, 2
  k25:k = oscil:k(1, rate * (32 - 25) / 64 + 0.01, 1)
  tablew k25, 25, 2
  k26:k = oscil:k(1, rate * (32 - 26) / 64 + 0.01, 1)
  tablew k26, 26, 2
  k27:k = oscil:k(1, rate * (32 - 27) / 64 + 0.01, 1)
  tablew k27, 27, 2
  k28:k = oscil:k(1, rate * (32 - 28) / 64 + 0.01, 1)
  tablew k28, 28, 2
  k29:k = oscil:k(1, rate * (32 - 29) / 64 + 0.01, 1)
  tablew k29, 29, 2
  k30:k = oscil:k(1, rate * (32 - 30) / 64 + 0.01, 1)
  tablew k30, 30, 2
  k31:k = oscil:k(1, rate * (32 - 31) / 64 + 0.01, 1)
  tablew k31, 31, 2

endin
</CsInstruments>
<CsScore>
i 1999 0 7  // stops after 7 seconds
t 0 120  // BPM

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
