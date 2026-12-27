<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-two-bands-modern.csd: Trapped, Now with Knobs: Two Bands of Noise
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gReTrigRate@global:k init 10  // reTrigRate, 0.2 to 20
gDur@global:k init 0.5        // Length of the gesture in seconds, 0.1 to 2
gMasterLvl@global:k init 0.7  // Level, 0 to 1
gVerbLvl@global:k init 0.5    // Reverb level, 0 to 1
gAmp@global:k init 0.7        // Synth level, 0 to 1
gFrq@global:k init 1000       // Frequency in Hz, 100 to 2000
gRndFrq@global:k init 1       // Random frequency, 0.5 to 2
gFltRange@global:k init 0.5   // Filter: Range, 0.1 to 1
gFltCF@global:k init 1000     // Filter: Center in Hz, 500 to 2000
gFltBW@global:k init 0.03     // Filter: Bandwidth, 0.01 to 0.05
gMasterRate@global:k init 1   // Random: All rates, 0.5 to 2
gRndRate1@global:k init 13    // Random: Rate 1, 0.1 to 32
gRndRate2@global:k init 10    // Random: Rate 2, 0.1 to 32
gRvbSend@global:k init 0.15   // Reverb: Send, 0 to 1
gRvbPan@global:k init 0.9     // Reverb: Speed of the panning, 0.001 to 9

maxalloc 1, 6
maxalloc "Trapped08", 6
maxalloc "Reverb", 6

grvb@global:a init 0

gSine@global:i = ftgen(1, 0, 8192, 10, 1)
gFun20@global:i = ftgen(20, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0, 0)
gFun21@global:i = ftgen(21, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0)

gRevPan@global:k init 6

instr 1                       // p4 = MIDI key, p5 = velocity

  FunLen:i = 16

  Dur:i = i(gDur)

  Amp:i = i(gAmp) * p5 / 100

  Frq:i = i(gFrq) * semitone(p4 - 60) * rnd(i(gRndFrq))

  MastrRat:k = gMasterRate
  RndRate1:i = i(gRndRate1)
  RndRate2:i = i(gRndRate2)

  FltRange:k = gFltRange
  FltCF:i = i(gFltCF)
  FltBW:k = gFltBW

  anoise:a = rand:a(0.4)

  k1:k = transeg:k(Frq, Dur, 0, FltCF)
  k2:k = transeg:k(RndRate1, Dur, 0, RndRate1 * 0.93)
  k3:k = phasor:k(k2 * MastrRat)
  k4:k = table:k(k3 * FunLen, gFun20)
  flt1:a = butterbp(anoise, k1 * FltRange, 20 + (k4 * k1 * FltBW), 1)

  k5:k = linsegr:k(FltCF * 0.9, Dur * 0.8, Frq * 1.4, Dur * 0.2, Frq * 1.4)
  k6:k = transeg:k(RndRate2 * 0.97, Dur, 0, RndRate2)
  k7:k = phasor:k(k6 * MastrRat)
  k8:k = tablei:k(k7 * FunLen, gFun21)
  flt2:a = butterbp(anoise, k5 * FltRange, 30 + (k8 * k5 * (FltBW * 0.9)), 1)

  k11:k = linenr:k(Amp, 0.015, Dur, 0.85)
  a3:a = flt1 * k11
  a5:a = flt2 * k11

  k9:k = randh:k(1, k2)
  aL:a = ((a3 * k9) * 0.7) + ((a5 * k9) * 0.3)
  k10:k = randh:k(1, k6)
  aR:a = ((a3 * k10) * 0.3) + ((a5 * k10) * 0.7)

  gate:k = transeg:k(1, Dur, 0, 0)
  mix:a = (aL + aR) * gate

  outs (aL * gMasterLvl) * 3.2, (aR * gMasterLvl) * 3.2
  grvb = grvb + (a3 * gRvbSend) // (optional)

endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 3.1)
  outs ((sig * k2) * gVerbLvl * gMasterLvl) * 3.2, (((sig * k3) * (-1)) * gVerbLvl * gMasterLvl) * 3.2
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    3.5   60 100
i 1  2.45 3.5   64 100
i 1  4.9  3.5   55 100
i 1  7.35 3.5   67 100
i 90 0    14.85
e
</CsScore>
</CsoundSynthesizer>
