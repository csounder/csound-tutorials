<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-wah-modern.csd: LiveFX 8: Wah-Wah
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gMoogL@global:a init 0
gMoogR@global:a init 0
gVerbL@global:a init 0
gVerbR@global:a init 0

instr Input
  InputGain:k init 1    // Input gain, 0 to 1
  MoogLvl:k init 0.99   // Moog VCF, 0 to 1
  aL:a = diskin2:a("celloop1.wav", 1, 0, 1) // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gMoogL, aL * MoogLvl
  vincr gMoogR, aR * MoogLvl

endin

instr MoogVCF
  DryWet:k init 0.9     // Dry/wet, 0 to 1
  MoogCutL:k init 600   // Moog cutoff left, 200 to 1500
  MoogRezL:k init 0.8   // Moog resonance left, 0 to 0.86
  MoogCutR:k init 500   // Moog cutoff right, 20 to 1500
  MoogRezR:k init 0.86  // Moog resonance right, 0 to 0.86
  LfoDepthL:k init 0.3  // LFO depth left, 0 to 0.9
  LfoRateL:k init 1     // LFO rate left, 0.1 to 8
  LfoDepthR:k init 0.3  // LFO depth right, 0.2 to 0.9
  LfoRateR:k init 1     // LFO rate right, 0 to 8
  denorm gMoogL, gMoogR
  LfoL:k = lfo:k((MoogCutL) * (LfoDepthL), LfoRateL)
  LfoR:k = lfo:k((MoogCutR) * (LfoDepthR), LfoRateR)
  aL:a = moogvcf2(gMoogL, MoogCutL + LfoL, MoogRezL)
  aR:a = moogvcf2(gMoogR, MoogCutR + LfoR, MoogRezR)

  mixL:a = ntrpol:a(gMoogL, aL, DryWet)
  mixR:a = ntrpol:a(gMoogR, aR, DryWet)

  outs mixL, mixR

  clear gMoogL, gMoogR
endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "MoogVCF" 0 24
e
</CsScore>
</CsoundSynthesizer>
