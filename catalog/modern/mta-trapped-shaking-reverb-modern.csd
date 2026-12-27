<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-shaking-reverb-modern.csd: Trapped, Now with Knobs: Four Rates, Four Depths
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 4         // Length of the gesture in seconds, 1 to 10
gMasterLvl@global:k init 0.5 // Level, 0 to 1
gVerbLvl@global:k init 0.6   // Reverb level, 0 to 1
gAmp@global:k init 0.5       // Synth level, 0 to 1
gFrq@global:k init 396       // Frequency in Hz, 20 to 1000
gRndFrq@global:k init 130    // Random frequency, 0 to 400
gMasterRate@global:k init 1  // Random: All rates, 0.5 to 2
gRndRate1@global:k init 200  // Random: Rate 1, 0 to 200
gRndRate2@global:k init 180  // Random: Rate 2, 0 to 200
gRndRate3@global:k init 120  // Random: Rate 3, 0 to 200
gRndRate4@global:k init 160  // Random: Rate 4, 0 to 200
gMasterDepth@global:k init 1 // Random: All depths, 0.5 to 2
gRndDepth1@global:k init 50  // Random: Depth 1, 0 to 100
gRndDepth2@global:k init 45  // Random: Depth 2, 0 to 100
gRndDepth3@global:k init 40  // Random: Depth 3, 0 to 100
gRndDepth4@global:k init 60  // Random: Depth 4, 0 to 100
gRvbSend@global:k init 0.45  // Reverb: Send, 0 to 1
gRvbPan@global:k init 0.5    // Reverb: Speed of the panning, 0.001 to 3

grvb@global:a init 0

gFun1@global:i = ftgen(1, 0, 8192, 10, 1)
gFun2@global:i = ftgen(2, 0, 8192, 10, 1, 0.8, 0, 0.6, 0, 0.4, 0, 0.01)
gFun3@global:i = ftgen(3, 0, 8192, 10, 1, 0, 0.5, 0.2, 0, 0.4, 0.3, 0, 0.01)
gFun4@global:i = ftgen(4, 0, 8192, 10, 1, 0, 0.9, 0, 0, 0.8, 0, 0.7, 0, 0.4, 0, 0.2, 0, 0.01)

instr 1                      // p4 = MIDI key, p5 = velocity

  Dur:i = i(gDur)
  Amp:i = i(gAmp) * p5 / 100
  Frq:i = i(gFrq) * semitone(p4 - 60) + rnd(i(gRndFrq))

  MstrRate:k = gMasterRate
  RndRate1:k = gRndRate1
  RndRate2:k = gRndRate2
  RndRate3:k = gRndRate3
  RndRate4:k = gRndRate4

  MstrDpth:k = gMasterDepth
  RndDpth1:k = gRndDepth1
  RndDpth2:k = gRndDepth2
  RndDpth3:k = gRndDepth3
  RndDpth4:k = gRndDepth4

  Rnd1:k = randh:k(MstrDpth * RndDpth1, MstrRate * RndRate1, 0.1)
  Rnd2:k = randh:k(MstrDpth * RndDpth2, MstrRate * RndRate2, 0.2)
  Rnd3:k = randh:k(MstrDpth * RndDpth3, MstrRate * RndRate3, 0.3)
  Rnd4:k = randh:k(MstrDpth * RndDpth4, MstrRate * RndRate4, 0.4)

  Env:k = linen:k(Amp, Dur * 0.1, Dur, Dur * 0.8)

  a1:a = oscil:a(Env, Frq + Rnd1, 1, 0.2)
  a2:a = oscil:a(Env * 0.91, (Frq + 0.04) + Rnd2, 2, 0.3)
  a3:a = oscil:a(Env * 0.85, (Frq + 0.06) + Rnd3, 3, 0.5)
  a4:a = oscil:a(Env * 0.95, (Frq + 0.09) + Rnd4, 4, 0.8)

  aL:a = a1 + a3
  aR:a = a2 + a4
  mix:a = aL + aR

  outs (aL * gMasterLvl) * 0.68, (aR * gMasterLvl) * 0.68
  grvb = grvb + (mix * gRvbSend)
endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb2(grvb, 4.1, 0.7)
  outs ((sig * k2) * gVerbLvl * gMasterLvl) * 0.68, (((sig * k3) * (-1)) * gVerbLvl * gMasterLvl) * 0.68
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   4    60 100
i 1  2.8 4    55 100
i 1  5.6 4    64 100
i 90 0   13.6
e
</CsScore>
</CsoundSynthesizer>
