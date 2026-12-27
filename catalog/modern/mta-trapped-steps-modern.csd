<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-steps-modern.csd: Trapped, Now with Knobs: Accelerating Steps
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 1         // Length of the gesture in seconds, 0.005 to 2
gMasterLvl@global:k init 0.7 // Level, 0 to 1
gSynthLvl@global:k init 0.7  // Synth level, 0 to 1
gNoiseLvl@global:k init 0.2  // Noise level, 0 to 1
gVerbLvl@global:k init 0.5   // Reverb level, 0 to 1
gFrq@global:k init 1300      // Frequency in Hz, 100 to 4000
gRndFrq@global:k init 2      // Random frequency, 1 to 4
gFltStrt@global:k init 100   // Filter: Start in Hz, 50 to 2000
gFltPeak@global:k init 500   // Filter: Peak in Hz, 50 to 2000
gFltBW@global:k init 0.07    // Filter: Bandwidth, 0.01 to 0.5
gRvbSend@global:k init 0.15  // Reverb: Send, 0 to 1
gRvbPan@global:k init 6      // Reverb: Speed of the panning, 0.001 to 6

grvb@global:a init 0

gFun01@global:i = ftgen(01, 0, 8192, 10, 1)
gFun22@global:i = ftgen(22, 0, 8, -2, 0.001, 0.004, 0.007, 0.003, 0.002, 0.005, 0.009, 0.006)

instr 1                      // p4 = MIDI key, p5 = velocity

  ip3:i = i(gDur)
  ip5:i = i(gSynthLvl) * p5 / 100
  ip4:i = i(gFrq) * semitone(p4 - 60) * rnd(i(gRndFrq))

  FltStrt:i = i(gFltStrt) + rnd(30)
  FltPeak:i = i(gFltPeak) + rnd(100)
  FltBW:i = i(gFltBW) + rnd(0.1)

  funcl:i = 8

  k1:k = linseg:k(0, ip3 * 0.8, 8, ip3 * 0.2, 0)
  k2:k = phasor:k(k1)
  k3:k = table:k(k2 * funcl, 22)

  Gate:k = transeg:k(1, ip3, 0, 0)
  Cut:k = transeg:k(FltStrt, ip3 * 0.7, 1, FltPeak, ip3 * 0.3, FltStrt * 0.9, 6)

  anoise:a = rand:a(10)
  Flt:a = butterbp(anoise * gNoiseLvl * 0.6, 20 + (Cut + ip4), 20 + (Cut * FltBW), 1)
  Sig:a = oscil:a(Gate * ip5, ip4 + k3, 1)
  Mix:a = Gate * (Sig + Flt) * 0.5
  outs (Mix * gMasterLvl) * 2.5, (Mix * gMasterLvl) * 2.5
  grvb = grvb + (Mix * gRvbSend)
endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  Sig:a = reverb(grvb, 3.1)
  outs ((Sig * k2) * gVerbLvl * gMasterLvl) * 2.5, (((Sig * k3) * (-1)) * gVerbLvl * gMasterLvl) * 2.5
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 1  60 100
i 1  1 1  62 100
i 1  2 1  67 100
i 1  3 1  55 100
i 1  4 1  72 100
i 1  5 1  48 100
i 90 0 10
e
</CsScore>
</CsoundSynthesizer>
