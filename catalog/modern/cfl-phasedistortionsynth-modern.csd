<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-phasedistortionsynth-modern.csd: Phase Distortion Synth
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gsine@global:i = ftgen(1, 0, 4096, 10, 1)

gactive@global:k init 0

instr 1
  // voice stealing
  polyphony:k init 8  // Polyphony, 1 to 18

  if active:i(1) > 8 then
  turnoff
  endif

  tabsize:k init 4096 // Table size, 8 to 4096
  pdtype:i = 0        // PD type, 0 to 1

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

  pdamt_:k init -0.5  // Phase distortion, -1 to 1
  pdamt:k = pdamt_
  pdamt = port(pdamt, 0.01)
  LFOamt:k init 0.3   // LFO: Amount, -2 to 2
  LFOfrq:k init 0.4   // LFO: Frequency, 0.01 to 20000
  LFOshp:i = 0        // LFO: Shape, 0 to 5
  klfo:k = lfo:k(LFOamt, LFOfrq, LFOshp)
  pdamt = pdamt + klfo

  voices:i = 3        // Voices, 1 to 4
  detune_:k init 0.1  // Detune, 0 to 1
  detune:k = detune_
  detune = detune * 0.03
  spread_:k init 1    // Spread, 0 to 1
  spread:k = spread_
  spread = spread * 0.5

  if voices == 1 then
  phase:a = phasor:a(kfrq)
  phase = phase * tabsize
  if pdtype == 1 then
  apd:a = pdhalf(phase, pdamt)
  else
  apd = pdhalfy(phase, pdamt)
  endif
  sig:a = tablekt:a(apd, 1)
  sigL:a = sig * amp
  sigR:a = sig * amp

  elseif voices == 2 then
  frq1:k = kfrq * (1 + detune)
  frq2:k = kfrq * (1 - detune)
  phase1:a = phasor:a(frq1)
  phase2:a = phasor:a(frq2)
  phase1 = phase1 * tabsize
  phase2 = phase2 * tabsize
  if pdtype == 1 then
  pd1:a = pdhalf(phase1, pdamt)
  pd2:a = pdhalf(phase2, pdamt)
  else
  pd1 = pdhalfy(phase1, pdamt)
  pd2 = pdhalfy(phase2, pdamt)
  endif
  sig1:a = tablekt:a(pd1, 1)
  sig2:a = tablekt:a(pd2, 1)
  sig1 = sig1 * amp
  sig2 = sig2 * amp
  sig1L:a = sig1 * (0.5 + spread)
  sig1R:a = sig1 * (0.5 - spread)
  sig2L:a = sig2 * (0.5 - spread)
  sig2R:a = sig2 * (0.5 + spread)
  sigL = sig1L + sig2L
  sigR = sig1R + sig2R

  elseif voices == 3 then
  frq1 = kfrq * (1 + detune)
  frq2 = kfrq * (1 - detune)
  phase0:a = phasor:a(kfrq)
  phase1 = phasor:a(frq1)
  phase2 = phasor:a(frq2)
  phase0 = phase0 * tabsize
  phase1 = phase1 * tabsize
  phase2 = phase2 * tabsize
  if pdtype == 1 then
  pd0:a = pdhalf(phase0, pdamt)
  pd1 = pdhalf(phase1, pdamt)
  pd2 = pdhalf(phase2, pdamt)
  else
  pd0 = pdhalfy(phase0, pdamt)
  pd1 = pdhalfy(phase1, pdamt)
  pd2 = pdhalfy(phase2, pdamt)
  endif
  sig0:a = tablekt:a(pd0, 1)
  sig1 = tablekt:a(pd1, 1)
  sig2 = tablekt:a(pd2, 1)
  sig0 = sig0 * amp * 0.5
  sig1 = sig1 * amp
  sig2 = sig2 * amp
  sig1L = sig1 * (0.5 + spread)
  sig1R = sig1 * (0.5 - spread)
  sig2L = sig2 * (0.5 - spread)
  sig2R = sig2 * (0.5 + spread)
  sigL = sig0 + sig1L + sig2L
  sigR = sig0 + sig1R + sig2R

  elseif voices == 4 then
  frq1 = kfrq * (1 + detune / 2)
  frq2 = kfrq * (1 - detune / 2)
  frq3:k = kfrq * (1 + detune)
  frq4:k = kfrq * (1 - detune)
  phase1 = phasor:a(frq1)
  phase2 = phasor:a(frq2)
  phase3:a = phasor:a(frq3)
  phase4:a = phasor:a(frq4)
  phase1 = phase1 * tabsize
  phase2 = phase2 * tabsize
  phase3 = phase3 * tabsize
  phase4 = phase4 * tabsize
  if pdtype == 1 then
  pd1 = pdhalf(phase1, pdamt)
  pd2 = pdhalf(phase2, pdamt)
  pd3:a = pdhalf(phase3, pdamt)
  pd4:a = pdhalf(phase4, pdamt)
  else
  pd1 = pdhalfy(phase1, pdamt)
  pd2 = pdhalfy(phase2, pdamt)
  pd3 = pdhalfy(phase3, pdamt)
  pd4 = pdhalfy(phase4, pdamt)
  endif
  sig1 = tablekt:a(pd1, 1)
  sig2 = tablekt:a(pd2, 1)
  sig3:a = tablekt:a(pd3, 1)
  sig4:a = tablekt:a(pd4, 1)
  sig1 = sig1 * amp
  sig2 = sig2 * amp
  sig3 = sig3 * amp
  sig4 = sig4 * amp
  sig1L = sig1 * (0.5 + spread / 2)
  sig1R = sig1 * (0.5 - spread / 2)
  sig2L = sig2 * (0.5 - spread / 2)
  sig2R = sig2 * (0.5 + spread / 2)
  sig3L:a = sig3 * (0.5 + spread)
  sig3R:a = sig3 * (0.5 - spread)
  sig4L:a = sig4 * (0.5 - spread)
  sig4R:a = sig4 * (0.5 + spread)
  sigL = sig1L + sig2L + sig3L + sig4L
  sigR = sig1R + sig2R + sig3R + sig4R
  endif

  LPFfrq_:k init 22000 // Lowpass frequency, 200 to 22000
  LPFfrq:k = LPFfrq_
  LPFfrq = portk(LPFfrq, 0.01, -1)
  sigL = butlp(sigL, LPFfrq)
  sigR = butlp(sigR, LPFfrq)

  DCswitch:i = 0      // D cremoval, 0 to 1
  if DCswitch == 1 then
  sigL = dcblock(sigL)
  sigR = dcblock(sigR)
  endif

  sigL = clip(sigL, 1, 0.95)
  sigR = clip(sigR, 1, 0.95)
  outs sigL, sigR

endin
</CsInstruments>
<CsScore>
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
