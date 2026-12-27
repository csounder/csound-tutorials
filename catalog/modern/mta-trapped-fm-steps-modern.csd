<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-trapped-fm-steps-modern.csd: Trapped, Now with Knobs: FM in Motion
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDur@global:k init 5          // Length of the gesture in seconds, 2 to 10
gMasterLvl@global:k init 0.7  // Level, 0 to 1
gAmp@global:k init 0.7        // Synth level, 0 to 1
gFrq@global:k init 150        // Frequency in Hz, 20 to 500
gRndFrq@global:k init 2       // Random frequency, 1 to 5
gPan@global:k init 1          // Place, 0.1 to 1
gModFrq@global:k init 10      // Modulation: Frequency in Hz, 10 to 100
gModAmp@global:k init 500     // Modulation: Depth, 100 to 1000
gModNdx@global:k init 12      // Modulation: Index, 1 to 20
gMstrModRat@global:k init 12  // Modulation: Rate of the steps, 1 to 20
gMstrModDpth@global:k init 1  // Modulation: Depth of the steps, 1 to 20
gCarRat@global:k init 1       // Carrier: Ratio, 1 to 10
gModRat@global:k init 1       // Modulation: Ratio, 1 to 10
gRvbSend@global:k init 0.5    // Reverb: Send, 0 to 1
gRvbPan@global:k init 25      // Reverb: Speed of the panning, 0.01 to 34

grvb@global:a init 0

gFn1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1                       // p4 = MIDI key, p5 = velocity

  Dur:i = i(gDur)
  Amp:i = i(gAmp) * p5 / 100
  Frq:i = i(gFrq) * semitone(p4 - 60) * rnd(i(gRndFrq))
  iPan:i = i(gPan)
  iModFrq:i = i(gModFrq)
  iModAmp:i = i(gModAmp)
  iCarRat:i = i(gCarRat)
  iModRat:i = i(gModRat)
  ModNdx:k = gModNdx
  MstrRndDp:k = gMstrModDpth
  MastRndRt:k = gMstrModRat

  kCarRat:k = line:k(iCarRat, Dur, 1)
  kModRat:k = line:k(1, Dur, iModRat)
  kModAmp:k = expon:k(2, Dur, iModAmp)
  kModFrq:k = linseg:k(0, Dur * 0.8, 8, Dur * 0.2, 8)
  Indx:k = randh:k(kModAmp * MstrRndDp, kModFrq * MastRndRt)
  Mod:k = oscil:k(kModAmp, kModFrq, 1, 0.3)

  Env:k = linen:k(Amp, 0.03, Dur, 0.2)
  Sig:a = foscil(Env, Frq + Mod, kCarRat, kModRat, Indx, 1)

  kpan:k = linseg:k(int(iPan), Dur * 0.7, frac(iPan), Dur * 0.3, int(iPan))

  outs (Sig * kpan * gMasterLvl) * 0.16, (Sig * (1 - kpan) * gMasterLvl) * 0.16

  grvb = grvb + (Sig * gRvbSend)
endin

instr 90
  denorm grvb
  k1:k = oscil:k(0.5, gRvbPan, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 3.1)
  outs ((sig * k2) * gMasterLvl) * 0.16, (((sig * k3) * (-1)) * gMasterLvl) * 0.16
  grvb = 0
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   5  60 100
i 1  3.5 5  67 100
i 1  7   5  53 100
i 90 0   16
e
</CsScore>
</CsoundSynthesizer>
