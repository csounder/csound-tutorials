<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-vcf-modern.csd: LiveFX 25: Moog Filter and Reverb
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

  // audio input
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gMoogL, aL * MoogLvl
  vincr gMoogR, aR * MoogLvl

endin

instr MoogVCF
  DryWet:k init 0.9     // Dry/wet, 0 to 1
  MoogCutL:k init 200   // Moog cutoff left, 40 to 4000
  MoogRezL:k init 0.7   // Moog resonance left, 0 to 1
  MoogCutR:k init 300   // Moog cutoff right, 40 to 4000
  MoogRezR:k init 0.8   // Moog resonance right, 0 to 1
  VerbLvl:k init 0.8    // Reverb, 0 to 1
  denorm gMoogL, gMoogR

  aL:a = moogvcf2(gMoogL, MoogCutL, MoogRezL)
  aR:a = moogvcf2(gMoogR, MoogCutR, MoogRezR)

  aL = clip(aL, 1, 0.99)
  aR = clip(aR, 1, 0.99)

  mixL:a = ntrpol:a(gMoogL, aL, DryWet)
  mixR:a = ntrpol:a(gMoogR, aR, DryWet)

  vincr gVerbL, mixL * VerbLvl
  vincr gVerbR, mixR * VerbLvl

  outs mixL, mixR

  clear gMoogL, gMoogR
endin

instr Reverb
  DryWet:k init 0.9     // Dry/wet, 0 to 1
  VerbSize:k init 0.8   // Reverb size, 0.2 to 1
  VerbDamp:k init 8000  // Reverb damp, 20 to 12000
  denorm gVerbL, gVerbR
  aL:a, aR:a reverbsc gVerbL, gVerbR, VerbSize, VerbDamp
  mixL:a = ntrpol:a(gVerbL, aL, DryWet)
  mixR:a = ntrpol:a(gVerbR, aR, DryWet)
  outs mixL, mixR
  clear gVerbL, gVerbR
endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "MoogVCF" 0 24
i "Reverb"  0 24
e
</CsScore>
</CsoundSynthesizer>
