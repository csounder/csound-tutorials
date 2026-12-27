<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-chopped-square-modern.csd: Chopped by Two Squares
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gInputGain@global:k init 1     // Input gain, 0 to 1
gGrainLvl@global:k init 0.95   // Grain: Grain, 0 to 1
gGrainRateL@global:k init 6    // Grain: Rate L, 2 to 86
gFilterCutL@global:k init 110  // Filter: Cut L, 100 to 200
gGrainRateR@global:k init 6    // Grain: Rate R, 2 to 86
gFilterCutR@global:k init 110  // Filter: Cut R, 100 to 200
gDryWet@global:k init 0.99     // Dry/wet, 0 to 1
gVerbLvl@global:k init 0.9     // Reverb: Reverb, 0 to 1
gVerbSize@global:k init 0.9    // Reverb: Size, 0.2 to 1
gVerbDamp@global:k init 8000   // Reverb: Damp, 20 to 12000
gGrainL@global:a init 0
gGrainR@global:a init 0
gVerbL@global:a init 0
gVerbR@global:a init 0

instr Input

  // audio input
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  aR:a = aL

  aL = aL * gInputGain
  aR = aR * gInputGain

  vincr gGrainL, aL * gGrainLvl
  vincr gGrainR, aR * gGrainLvl

endin

instr Grain
  denorm gGrainL, gGrainR

  ModL:a = lfo:a(1, gGrainRateL, 3)
  ModL = butlp(ModL, gFilterCutL)
  ModLL:a = lfo:a(1, (gGrainRateL) * rnd(1), 3)
  ModLL = butlp(ModLL, (gFilterCutL) * rnd(10))

  ModR:a = lfo:a(1, gGrainRateR, 3)
  ModR = butlp(ModR, gFilterCutR)
  ModRR:a = lfo:a(1, (gGrainRateR) * rnd(2), 3)
  ModRR = butlp(ModRR, (gFilterCutR) * rnd(10))

  aL:a = gGrainL * (ModL + ModLL)
  aR:a = gGrainR * (ModR + ModRR)

  aL = clip(aL, 1, 0.99)
  aR = clip(aR, 1, 0.99)

  mixL:a = ntrpol:a(gGrainL, aL, gDryWet)
  mixR:a = ntrpol:a(gGrainR, aR, gDryWet)

  vincr gVerbL, mixL * gVerbLvl
  vincr gVerbR, mixR * gVerbLvl

  outs mixL * 0.6, mixR * 0.6

  clear gGrainL, gGrainR
endin

instr Reverb
  denorm gVerbL, gVerbR
  aL:a, aR:a reverbsc gVerbL, gVerbR, gVerbSize, gVerbDamp
  mixL:a = ntrpol:a(gVerbL, aL, gDryWet)
  mixR:a = ntrpol:a(gVerbR, aR, gDryWet)
  outs mixL * 0.6, mixR * 0.6
  clear gVerbL, gVerbR
endin
</CsInstruments>
<CsScore>
i "Input"  0 14
i "Grain"  0 14
i "Reverb" 0 14
e
</CsScore>
</CsoundSynthesizer>
