<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-phasorsyncsynth-modern.csd: Phasor Sync Synth
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(1, 0, 4096, 10, 1)

gactive@global:k init 0

instr 1
  // voice stealing
  polyphony:k init 8  // Polyphony, 1 to 18

  if active:i(1) > 8 then
  turnoff
  endif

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

  syncrate_:k init 2.5 // Sync: Rate, 1 to 64
  syncrate:k = syncrate_
  portenv:k = madsr:k(0.01, 0, 1, 0.002)
  syncrate = portk(syncrate, 0.08 * portenv, 1)

  satk:i = 0.002      // Sync: Attack, 0.002 to 8
  sdcy:i = 0.002      // Sync: Decay, 0.002 to 8
  ssus:i = 1          // Sync: Sustain, 0 to 1
  srel:i = 0.008      // Sync: Release, 0 to 8
  sEnvModeSel:i = 0   // Sync: Envelope, 0 to 1

  if sEnvModeSel == 1 then
  syncenv:k = adsr:k(satk, sdcy, ssus, srel)
  elseif sEnvModeSel == 0 then
  syncenv = madsr:k(satk, sdcy, ssus, srel)
  endif

  lfoamp:k init 0.6   // LFO: Amplitude, -63 to 63
  lfofrq:k init 0.4   // LFO: Frequency, 0.01 to 20000
  lfoshp:i = 0        // LFO: Shape, 0 to 5
  alfo:a = lfo:a(lfoamp, lfofrq, lfoshp)

  sync:a = (syncrate - 1) * syncenv + 1 + alfo

  voices:i = 3        // Unison: Voices, 1 to 4
  detune_:k init 0.1  // Unison: Detune, 0 to 1
  detune:k = detune_
  detune = detune * 0.03
  spread_:k init 1    // Unison: Spread, 0 to 1
  spread:k = spread_
  spread = spread * 0.5
  tabsize:i = 2048    // Table size, 8 to 4096

  if voices == 1 then
  phase:a = phasor:a(kfrq)
  phase = phase * tabsize * sync
  atable:a = table:a(phase, 1, 0, 0, 1)
  sig:a = atable * amp
  sigL:a = sig
  sigR:a = sig

  elseif voices == 2 then
  frq1:k = kfrq * (1 + detune)
  frq2:k = kfrq * (1 - detune)
  phase1:a = phasor:a(frq1)
  phase2:a = phasor:a(frq2)
  phase1 = phase1 * tabsize * sync
  phase2 = phase2 * tabsize * sync
  table1:a = table:a(phase1, 1, 0, 0, 1)
  table2:a = table:a(phase2, 1, 0, 0, 1)
  sig1:a = table1 * amp
  sig2:a = table2 * amp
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
  phase0 = phase0 * tabsize * sync
  phase1 = phase1 * tabsize * sync
  phase2 = phase2 * tabsize * sync
  table0:a = table:a(phase0, 1, 0, 0, 1)
  table1 = table:a(phase1, 1, 0, 0, 1)
  table2 = table:a(phase2, 1, 0, 0, 1)
  sig0:a = table0 * amp
  sig1 = table1 * amp
  sig2 = table2 * amp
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
  phase1 = phase1 * tabsize * sync
  phase2 = phase2 * tabsize * sync
  phase3 = phase3 * tabsize * sync
  phase4 = phase4 * tabsize * sync
  table1 = table:a(phase1, 1, 0, 0, 1)
  table2 = table:a(phase2, 1, 0, 0, 1)
  atable3:a = table:a(phase3, 1, 0, 0, 1)
  table4:a = table:a(phase4, 1, 0, 0, 1)
  sig1 = table1 * amp
  sig2 = table2 * amp
  sig3:a = atable3 * amp
  sig4:a = table4 * amp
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
  LPFfrq = tonek(LPFfrq, 20)
  sigL = butlp(sigL, LPFfrq)
  sigR = butlp(sigR, LPFfrq)

  DCswitch:i = 0      // DC offset removal, 0 to 1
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
