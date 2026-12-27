<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-noise-tone-modern.csd: Trapped, Now with Knobs: Noise and Tone
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 1              // Length of the gesture in seconds, 0.5 to 4
gMasterLvl@global:k init 0.7      // Level, 0 to 1
gSynthNoiseMix@global:k init 0.8  // Synth to noise, 0 to 1
gAmp@global:k init 0.5            // Synth level, 0 to 1
gRvbLvl@global:k init 0.5         // Reverb level, 0 to 1
gRvbSend@global:k init 0.15       // Reverb: Send, 0 to 1
gRvbPanRate@global:k init 0.9     // Reverb: Speed of the panning, 0.001 to 9
gRvbRndRate@global:k init 1       // Reverb: Random speed, 1 to 3
gCarFrq@global:k init 1100        // Carrier: Frequency in Hz, 20 to 3000
gCarRndFrq@global:k init 1        // Carrier: Random factor, 1 to 4
gModFrq@global:k init 13          // Modulation: Frequency in Hz, 1 to 3000
gModRndFrq@global:k init 1        // Modulation: Random factor, 1 to 4
gModAmp@global:k init 0.6         // Modulation: Depth, 0.2 to 500
gFltSweepStart@global:k init 3000 // Filter: Start in Hz, 40 to 7000
gFltRndStart@global:k init 1      // Filter: Random start, 1 to 2
gFltSweepEnd@global:k init 1000   // Filter: End in Hz, 40 to 7000
gFltRndEnd@global:k init 1        // Filter: Random end, 1 to 2
gFltBW@global:k init 35           // Filter: Bandwidth, 20 to 40

gRvb@global:a init 0

gFn01@global:i = ftgen(1, 0, 8192, 10, 1)
gFn15@global:i = ftgen(15, 0, 8192, 9, 1, 1, 90)

instr 1                           // p4 = MIDI key, p5 = velocity

  Dur:i = i(gDur)
  Amp:i = i(gAmp) * p5 / 100
  CarFrq:k = gCarFrq * semitone(p4 - 60) * rnd(i(gCarRndFrq))
  ModFrq:k = gModFrq * rnd(i(gModRndFrq))
  ModAmp:k = gModAmp * rnd(10)

  FltSwpStrt:i = i(gFltSweepStart) * rnd(i(gFltRndStart))
  FltSwpEnd:i = i(gFltSweepEnd) * rnd(i(gFltRndEnd))
  FltBW:k = gFltBW

  Sweep:k = expon:k(FltSwpStrt, Dur, FltSwpEnd)
  aNoise:a = rand:a(0.4)
  FltNoise:a = reson(aNoise, Sweep, Sweep / FltBW, 1)

  Mod:a = oscil:a(ModAmp, ModFrq, 1, 0.1)
  Env:k = expon:k(Amp, Dur, 0.001)
  Car:a = oscil:a(Env, CarFrq + Mod, 15)

  Mix:a = ntrpol:a(Car, FltNoise, gSynthNoiseMix) // synth-noise mix

  outs (Mix * gMasterLvl) * 8.8, (Mix * gMasterLvl) * 8.8

  gRvb = gRvb + (Mix * gRvbSend)

endin

instr 90
  denorm gRvb
  k1:k = oscil:k(0.5, gRvbPanRate * rnd(gRvbRndRate), 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  Sig:a = reverb(gRvb, 2.5)
  outs ((Sig * k2) * gRvbLvl * gMasterLvl) * 8.8, (((Sig * k3) * (-1)) * gRvbLvl * gMasterLvl) * 8.8
  gRvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    1.2 60 100
i 1  0.84 1.2 64 100
i 1  1.68 1.2 55 100
i 1  2.52 1.2 67 100
i 1  3.36 1.2 72 100
i 1  4.2  1.2 48 100
i 90 0    9.4
e
</CsScore>
</CsoundSynthesizer>
