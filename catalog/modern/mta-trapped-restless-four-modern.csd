<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-restless-four-modern.csd: Trapped, Now with Knobs: Four Restless Oscillators
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 5          // Length of the gesture in seconds, 3 to 8
gRndNote@global:k init 3      // Random step in semitones, 0 to 8
gAmp@global:k init 0.6        // Synth level, 0 to 1
gMstrRate@global:k init 185   // Random: Rate, 10 to 4000
gMstrDpth@global:k init 3     // Random: Depth, 0 to 40
gDelaySend@global:k init 0.76 // Delay: Send, 0 to 1
gLoopTime@global:k init 0.78  // Delay: Time in seconds, 0.0005 to 3.65
gFeedback@global:k init 3     // Delay: Ring time in seconds, 0.5 to 5.65
gRvbSend@global:k init 0.35   // Reverb: Send, 0 to 1
gRvbPan@global:k init 0.2     // Reverb: Speed of the panning, 0 to 11
gMasterLvl@global:k init 0.7  // Level, 0 to 1

grvb@global:a init 0
gdel@global:a init 0

gFn01@global:i = ftgen(1, 0, 8192, 10, 1)
gFn14@global:i = ftgen(14, 0, 512, 9, 1, 3, 0, 3, 1, 0, 9, 0.333, 180)

instr 1                       // p4 = MIDI key, p5 = velocity

  ip3:i = i(gDur)
  ip6:i = i(gAmp) * p5 / 100 * 0.2

  Note:k = p4 + rnd(i(gRndNote))
  Frq:k = cpsmidinn(Note)

  Depth:k = gMstrDpth
  Rate:k = gMstrRate

  k1:k = expseg:k(1, ip3 * 0.5, 40, ip3 * 0.5, 2)
  k2:k = expseg:k(10, ip3 * 0.72, 35, ip3 * 0.28, 6)
  k3:k = linen:k(ip6, ip3 * 0.333, ip3, ip3 * 0.333)
  k4:k = randh:k(k1 * Depth, (k2 * Rate) + rnd(12), 0.5)
  a4:a = oscil:a(k3, Frq + (Frq * 0.05) + k4, 1, 0.1)

  k5:k = linseg:k(0.4, ip3 * 0.9, 26, ip3 * 0.1, 0)
  k6:k = linseg:k(8, ip3 * 0.24, 20, ip3 * 0.76, 2)
  k7:k = linen:k(ip6, ip3 * 0.5, ip3, ip3 * 0.46)
  k8:k = randh:k(k5 * Depth, (k6 * Rate) + rnd(10), 0.4)
  a3:a = oscil:a(k7, Frq + (Frq * 0.03) + k8, 14, 0.3)

  k9:k = expseg:k(1, ip3 * 0.7, 50, ip3 * 0.3, 2)
  k10:k = expseg:k(10, ip3 * 0.3, 45, ip3 * 0.7, 6)
  k11:k = linen:k(ip6, ip3 * 0.25, ip3, ip3 * 0.25)
  k12:k = randh:k(k9 * Depth, (k10 * Rate) + rnd(3), 0.5)
  a2:a = oscil:a(k11, Frq + (Frq * 0.02) + k12, 1, 0.1)

  k13:k = linseg:k(0.4, ip3 * 0.6, 46, ip3 * 0.4, 0)
  k14:k = linseg:k(18, ip3 * 0.1, 50, ip3 * 0.9, 2)
  k15:k = linen:k(ip6, ip3 * 0.2, ip3, ip3 * 0.3)
  k16:k = randh:k(k13 * Depth, (k14 * Rate) + rnd(4), 0.8)
  a1:a = oscil:a(k15, Frq + (Frq * 0.01) + k16, 14, 0.3)

  gate:k = transeg:k(1, ip3, 0, 0)
  mix:a = (a1 + a2 + a3 + a4) * gate
  aL:a = a1 + a3
  aR:a = a2 + a4

  outs aL * gMasterLvl, aR * gMasterLvl

  grvb = grvb + (mix * gRvbSend)
  gdel = gdel + (mix * gDelaySend)

endin

instr 80
  denorm gdel
  Feedback:k = gFeedback
  Rt1:i = random:i(0.5, 1)
  Rt2:i = random:i(0.5, 1)
  LoopTime:i = i(gLoopTime)
  aL:a = comb(gdel, Feedback * rnd(1), LoopTime + rnd(0.8))
  aR:a = comb(gdel, Feedback * rnd(1), LoopTime + rnd(0.5))
  outs aL * gMasterLvl, aR * gMasterLvl
  gdel = 0
endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 3.1)
  outs (sig * k2) * gMasterLvl, ((sig * k3) * (-1)) * gMasterLvl
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   5  60 100
i 1  3.5 5  67 100
i 1  7   5  55 100
i 80 0   16
i 90 0   16
e
</CsScore>
</CsoundSynthesizer>
