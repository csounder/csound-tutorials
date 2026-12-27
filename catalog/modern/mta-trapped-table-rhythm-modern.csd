<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-table-rhythm-modern.csd: Trapped, Now with Knobs: Rhythm from a Table
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 4        // Length of the gesture in seconds, 1 to 9
gMasterLvl@global:k init 0.8 // Level, 0 to 1
gVerbLvl@global:k init 0.4  // Reverb level, 0 to 1
gAmp@global:k init 0.7      // Synth level, 0 to 1
gStrtFrq@global:k init 400  // Filter: Start in Hz, 20 to 3000
gEndFrq@global:k init 1200  // Filter: End in Hz, 22 to 4000
gRndFrq@global:k init 300   // Random frequency, 0 to 1000
gkBw@global:k init 0.03     // Filter: Bandwidth, 0.001 to 0.1
gRate@global:k init 10      // Speed, 0.6 to 17
gRvbSend@global:k init 0.8  // Reverb: Send, 0 to 1
gRvbPan@global:k init 4     // Reverb: Speed of the panning, 0.01 to 9

gRvb@global:a init 0

gFn01@global:i = ftgen(1, 0, 8192, 10, 1)
gFn19@global:i = ftgen(19, 0, 8, 2, 1, 7, 10, 7, 6, 5, 4, 2)

instr 1                     // p4 = MIDI key, p5 = velocity

  FnLen:i = 8

  Dur:i = i(gDur)

  Amp:i = i(gAmp) * p5 / 100

  StFltFrq:i = i(gStrtFrq) * semitone(p4 - 60) + rnd(i(gRndFrq))
  EndFltFrq:i = i(gEndFrq) * semitone(p4 - 60) + rnd(i(gRndFrq))

  Rate:k = gRate

  kBW:k = gkBw

  Phase:k = phasor:k(Rate)
  k2:k = table:k(Phase * FnLen, 19)
  aNoise:a = rand:a(0.4)
  k3:k = expon:k(StFltFrq, Dur, EndFltFrq)
  Sig:a = butterbp(aNoise * Amp, k3 * k2, k3 * kBW, 1)

  outs (Sig * gMasterLvl) * 5.9, (Sig * gMasterLvl) * 5.9
  gRvb = gRvb + (Sig * gRvbSend)
endin

instr 90
  denorm gRvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  Sig:a = reverb(gRvb, 2.1)
  outs ((Sig * k2) * gVerbLvl * gMasterLvl) * 5.9, (((Sig * k3) * (-1)) * gVerbLvl * gMasterLvl) * 5.9
  gRvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   4    60 100
i 1  2.8 4    67 100
i 1  5.6 4    55 100
i 90 0   13.6
e
</CsScore>
</CsoundSynthesizer>
