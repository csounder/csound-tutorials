<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-grainer-modern.csd: LiveFX 11: Grainer
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gGrainL@global:a init 0
gGrainR@global:a init 0
gVerbL@global:a init 0
gVerbR@global:a init 0

instr Input
  InputGain:k init 1     // Input gain, 0 to 1
  GrainLvl:k init 0.95   // Grain, 0 to 1
  aL:a = diskin2:a("celloop1.wav", 1, 0, 1) // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gGrainL, aL * GrainLvl
  vincr gGrainR, aR * GrainLvl

endin

instr Grain
  DryWet:k init 0.99     // Dry/wet, 0 to 1
  GrainRateL:k init 6    // Grain rate left, 2 to 86
  GrainRateR:k init 6    // Grain rate right, 2 to 86
  FilterCutL:k init 110  // Filter cutoff left, 100 to 200
  FilterCutR:k init 110  // Filter cutoff right, 100 to 200
  denorm gGrainL, gGrainR

  ModL:a = lfo:a(1, GrainRateL, 3)
  ModL = butlp(ModL, FilterCutL)
  ModLL:a = lfo:a(1, (GrainRateL) * rnd(1), 3)
  ModLL = butlp(ModLL, (FilterCutL) * rnd(10))

  ModR:a = lfo:a(1, GrainRateR, 3)
  ModR = butlp(ModR, FilterCutR)
  ModRR:a = lfo:a(1, (GrainRateR) * rnd(2), 3)
  ModRR = butlp(ModRR, (FilterCutR) * rnd(10))

  aL:a = gGrainL * (ModL + ModLL)
  aR:a = gGrainR * (ModR + ModRR)

  mixL:a = ntrpol:a(gGrainL, aL, DryWet)
  mixR:a = ntrpol:a(gGrainR, aR, DryWet)

  outs mixL * 0.44, mixR * 0.44

  clear gGrainL, gGrainR
endin
</CsInstruments>
<CsScore>
i "Input" 0 24
i "Grain" 0 24
e
</CsScore>
</CsoundSynthesizer>
