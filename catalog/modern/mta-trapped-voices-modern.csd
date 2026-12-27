<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-voices-modern.csd: Trapped, Now with Knobs: Nervous Voices
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 6         // Length of the gesture in seconds, 4 to 12
gMasterLvl@global:k init 0.6 // Level, 0 to 1
gAmp@global:k init 0.6       // Synth level, 0 to 1
gFrq@global:k init 800       // Frequency in Hz, 30 to 1000
gRndFrq@global:k init 100    // Random frequency, 2 to 100
gGliss@global:k init 0.9     // Glide to this ratio, 0.25 to 4
gMasterRate@global:k init 1  // Random: All rates, 0.15 to 8
gRndRate1@global:k init 20   // Random: Rate 1, 10 to 100
gRndRate2@global:k init 30   // Random: Rate 2, 10 to 100
gRndRate3@global:k init 40   // Random: Rate 3, 10 to 100
gMasterDepth@global:k init 1 // Random: All depths, 0.15 to 8
gRndDep1@global:k init 123   // Random: Depth 1, 1 to 150
gRndDep2@global:k init 234   // Random: Depth 2, 5 to 260
gRndDep3@global:k init 145   // Random: Depth 3, 6 to 390
gRvbSend@global:k init 0.24  // Reverb: Send, 0 to 0.7
gRvbPan@global:k init 10     // Reverb: Speed of the panning, 0.1 to 24

grvb@global:a init 0

gFn01@global:i = ftgen(1, 0, 8192, 10, 1)
gFn16@global:i = ftgen(16, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0)

instr 1                      // p4 = MIDI key, p5 = velocity

  Dur:i = i(gDur)
  Amp:i = i(gAmp) * p5 / 100
  Amp = Amp * 0.3
  Frq:k = gFrq * semitone(p4 - 60) + rnd(i(gRndFrq))

  MstrRate:k = gMasterRate
  RndRate1:i = i(gRndRate1)
  RndRate2:i = i(gRndRate2)
  RndRate3:i = i(gRndRate3)
  MstrDpth:k = gMasterDepth
  RndDep1:i = i(gRndDep1)
  RndDep2:i = i(gRndDep2)
  RndDep3:i = i(gRndDep3)

  iGlis:i = i(gGliss)

  RvbSnd:k = gRvbSend

  RndDp1:k = transeg:k(10, Dur, RndDep1, 1)
  Rate1:k = transeg:k(20, Dur, RndRate1, 1)

  RndDp2:k = transeg:k(20, Dur, RndDep2, 2)
  Rate2:k = transeg:k(80, Dur, RndRate2, 2)

  RndDp3:k = transeg:k(40, Dur, RndDep3, 3)
  Rate3:k = transeg:k(50, Dur, RndRate3, 3)

  kGlis:k = transeg:k(1, Dur, 0, iGlis)

  Env1:k = transeg:k(0, Dur * 0.2, 0, Amp, Dur * 0.8, 0, 0)
  RndH1:k = randh:k(RndDp1 * MstrDpth, Rate1 * MstrRate, 0.5)
  Sig1:a = buzz(Env1, (Frq + RndH1) * kGlis, RndH1, 1)

  Env2:k = transeg:k(0, Dur * 0.4, 0, Amp, Dur * 0.6, 0, 0)
  RndH2:k = randh:k(RndDp2 * MstrDpth, Rate2 * MstrRate)
  Sig2:a = buzz(Env2, ((Frq * 1.1) + RndH2) * kGlis, RndH2, 1)

  Env3:k = transeg:k(0, Dur * 0.6, 0, Amp, Dur * 0.4, 0, 0)
  RndH3:k = randh:k(RndDp3 * MstrDpth, Rate3 * MstrRate, 0.2)
  Sig3:a = buzz(Env3, ((Frq * 0.99) + RndH3) * kGlis, RndH3, 1)

  gate:k = transeg:k(1, Dur, 0, 1)

  aL:a = (Sig2 + Sig3) * gate
  aR:a = (Sig1 + Sig2) * gate

  mix:a = (aL + aR)

  outs (aL * gMasterLvl) * 3, (aR * gMasterLvl) * 3

  grvb = grvb + (mix * RvbSnd)

endin

instr 90
  denorm grvb
  RvbTime:i = 4
  Speed:k = 1
  k1:k = oscil:k(0.5, gRvbPan * Speed, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, RvbTime)
  outs (0.5 * (sig * k2) * gMasterLvl) * 3, (0.5 * ((sig * k3) * (-1)) * gMasterLvl) * 3
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   6    60 100
i 1  4.2 6    55 100
i 1  8.4 6    63 100
i 90 0   18.4
e
</CsScore>
</CsoundSynthesizer>
