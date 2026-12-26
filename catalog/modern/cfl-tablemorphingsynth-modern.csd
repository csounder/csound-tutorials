<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-tablemorphingsynth-modern.csd: Table Morphing Synth
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gmorf@global:i = ftgen(1, 0, 3, -2, 3, 4, 5)
gmres@global:i = ftgen(2, 0, 1024, 10, 1)
gwav1@global:i = ftgen(3, 0, 1024, 10, 1)
gwav2@global:i = ftgen(4, 0, 1024, 10, 1, 0, 0.333, 0, 0.2, 0, 0.143, 0, 0.111)
gwav3@global:i = ftgen(5, 0, 1024, 10, 1, 0.5, 0.333, 0.25, 0.2, 0.167, 0.143, 0.125, 0.111, 0.1)

// the wave of table 2 is a mixture of tables 3, 4 and 5
instr 1999            // the end
  event_i "e", 0, 8
endin

instr 10
  ftindex:k init 0    // Morph index, 0 to 1
  klf:k = lfo:k(0.5, 0.13)
  ftmorf limit((ftindex * 2) + 1 + klf * 2, 0, 1.999), 1, 2
endin

turnon 10

instr 1

  kswitch:k init 0    // Switch

  gain_:k init -12    // Amplitude: Gain, -96 to 0
  kgain:k = gain_
  kgain = ampdbfs(kgain)
  ampvel:i = 1 * p5 / 127
  atk:i = 0.002       // Amplitude: Attack, 0.002 to 8
  dcy:i = 0.002       // Amplitude: Decay, 0.002 to 8
  sus:i = 1           // Amplitude: Sustain, 0 to 1
  rel:i = 0.008       // Amplitude: Release, 0.008 to 8
  ampenv:a = madsr:a(atk, dcy, sus, rel)
  amp:a = kgain * ampenv * ampvel

  ifrq:i = cpsmidinn(p4)
  pchbnd:k init 0

  pbrng:i = 2         // Pitchbend range, 0 to 12
  kfrq:k = ifrq * powoftwo(pchbnd * pbrng / 12)

  voices:i = 3        // Voice: Layer, 1 to 4
  detune_:k init 0.1  // Voice: Detune, 0 to 1
  detune:k = detune_
  detune = detune * 0.03
  spread_:k init 1    // Voice: Spread, 0 to 1
  spread:k = spread_
  spread = spread * 0.5

  if voices == 1 then
  sig:a = oscil:a(amp, kfrq, 2)
  sigL:a = sig * 0.75
  sigR:a = sig * 0.75

  elseif voices == 2 then
  frq1:k = kfrq * (1 + detune)
  sig1:a = oscil:a(amp, frq1, 2)
  sig1L:a = sig1 * (0.5 + spread)
  sig1R:a = sig1 * (0.5 - spread)

  frq2:k = kfrq * (1 - detune)
  sig2:a = oscil:a(amp, frq2, 2)
  sig2L:a = sig2 * (0.5 - spread)
  sig2R:a = sig2 * (0.5 + spread)

  sigL = sig1L + sig2L
  sigR = sig1R + sig2R

  elseif voices == 3 then
  sig0:a = oscil:a(amp, kfrq, 2)
  sig0 = sig0 * 0.5

  frq1 = kfrq * (1 + detune)
  sig1 = oscil:a(amp, frq1, 2)
  sig1L = sig1 * (0.5 + spread)
  sig1R = sig1 * (0.5 - spread)

  frq2 = kfrq * (1 - detune)
  sig2 = oscil:a(amp, frq2, 2)
  sig2L = sig2 * (0.5 - spread)
  sig2R = sig2 * (0.5 + spread)

  sigL = sig0 + sig1L + sig2L
  sigR = sig0 + sig1R + sig2R

  elseif voices == 4 then
  frq1 = kfrq * (1 + detune / 2)
  sig1 = oscil:a(amp, frq1, 2)
  sig1L = sig1 * (0.5 + spread / 2)
  sig1R = sig1 * (0.5 - spread / 2)

  frq2 = kfrq * (1 - detune / 2)
  sig2 = oscil:a(amp, frq2, 2)
  sig2L = sig2 * (0.5 - spread / 2)
  sig2R = sig2 * (0.5 + spread / 2)

  frq3:k = kfrq * (1 + detune)
  sig3:a = oscil:a(amp, frq3, 2)
  sig3L:a = sig3 * (0.5 + spread)
  sig3R:a = sig3 * (0.5 - spread)

  frq4:k = kfrq * (1 - detune)
  sig4:a = oscil:a(amp, frq4, 2)
  sig4L:a = sig4 * (0.5 - spread)
  sig4R:a = sig4 * (0.5 + spread)

  sigL = sig1L + sig2L + sig3L + sig4L
  sigR = sig1R + sig2R + sig3R + sig4R
  endif

  LPFfrq_:k init 22000 // Lowpass frequency, 200 to 22000
  LPFfrq:k = LPFfrq_
  LPFfrq = port(LPFfrq, 0.01, -1)
  sigL = butlp(sigL, LPFfrq)
  sigR = butlp(sigR, LPFfrq)

  sigL = clip(sigL, 1, 0.95)
  sigR = clip(sigR, 1, 0.95)
  outs sigL, sigR

endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds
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
