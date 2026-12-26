<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-eq-parametric-modern.csd: LiveFX 36: Parametric Equalizer
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gParEqL@global:a init 0
gParEqR@global:a init 0

// gaMixInput init 0

instr Input
  InputLvl:k init 1        // Input level, 0 to 1
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // in place of the live input
  aR:a = aL
  vincr gParEqL, aL * InputLvl
  vincr gParEqR, aR * InputLvl
endin

instr EQpar3
  DryWetMixKnob:k init 0.99 // Dry/wet, 0 to 1
  LowCutKnob:k init 80     // Low cutoff, 20 to 300
  MidCutKnob:k init 400    // Mid: Cutoff, 300 to 1250
  HiCutKnob:k init 2000    // Hi cutoff, 1000 to 15000
  SweepCutKnob:k init 900  // Sweep: Cutoff, 40 to 12000
  MidQKnob:k init 0        // Mid: Q, -0.6 to 40
  HiQKnob:k init 0         // High Q, -0.6 to 2
  SweepQKnob:k init 0      // Sweep: Q, -0.6 to 40
  LowGainKnob:k init -3    // Low gain, -32 to 12
  MidGainKnob:k init -3    // Mid: Gain, -32 to 18
  HiGainKnob:k init -3     // Hi gain, -32 to 12
  SweepGainKnob:k init -3  // Sweep: Gain, -32 to 18
  denorm gParEqL, gParEqR
  gMixIn@global:a = (gParEqL + gParEqR) * 0.5

  LowCut:k = LowCutKnob
  MidCut:k = MidCutKnob
  SweepCut:k = SweepCutKnob
  HiCut:k = HiCutKnob
  LowGain:k = ampdbfs(LowGainKnob)
  MidGain:k = ampdbfs(MidGainKnob)
  SweepGain:k = ampdbfs(SweepGainKnob)
  HiGain:k = ampdbfs(HiGainKnob)
  LowQ:k = chnget:k("lowQ")
  MidQ:k = MidQKnob
  SweepQ:k = SweepQKnob
  HiQ:k = HiQKnob

  // Mode 0=Peaking EQ, 1=Low Shelf, 2=High Shelf
  Low:a = pareq(gMixIn, LowCut, LowGain, 0.707 + LowQ, 1)
  Mid:a = pareq(gMixIn, MidCut, MidGain, 0.707 + MidQ, 0)
  Sweep:a = pareq(gMixIn, SweepCut, SweepGain, 0.707 + SweepQ, 0)
  aHi:a = pareq(gMixIn, HiCut, HiGain, 0.707 + HiQ, 2)

  EqMix:a = Low + Mid + aHi + Sweep

  DryWetMix:k = DryWetMixKnob

  MixL:a = ntrpol:a(gParEqL, EqMix, DryWetMix)
  MixR:a = ntrpol:a(gParEqR, EqMix, DryWetMix)

  outs MixL * 0.27, MixR * 0.27

  clear gParEqL, gParEqR
endin
</CsInstruments>
<CsScore>
i "Input"  0 24
i "EQpar3" 0 24
e
</CsScore>
</CsoundSynthesizer>
