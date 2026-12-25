<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-flanger-modern.csd: LiveFX 7: Flanger
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gFlangeL@global:a init 0
gFlangeR@global:a init 0

instr Input
  InputGain:k init 1        // Input gain, 0 to 1
  FlangeLvl:k init 0.95     // Flanger, 0 to 1
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gFlangeL, aL * FlangeLvl
  vincr gFlangeR, aR * FlangeLvl
endin

instr Flanger
  DryWet:k init 0.7         // Dry/wet, 0 to 0.9
  Feedback:k init 0.97      // Feedback, 0.1 to 0.99
  FlangeDepthL:k init 0.02  // Flange depth left, 0.01 to 0.025
  FlangeRateR:k init 0.002  // Flange rate left, 0.001 to 0.03
  FlangeDepthR:k init 0.02  // Flange depth right, 0.01 to 0.025
  FlangeRateL:k init 0.002  // Flange rate right, 0.001 to 0.03
  denorm gFlangeL, gFlangeR

  delL:a = oscil:a(FlangeDepthL, FlangeRateL)
  delR:a = oscil:a(FlangeDepthR, FlangeRateR)

  flgL:a = flanger(gFlangeL, delL, Feedback)
  flgR:a = flanger(gFlangeR, delR, Feedback)

  sigL:a = clip(flgL, 1, 1)
  sigR:a = clip(flgR, 1, 1)

  aL:a = sigL + gFlangeL
  aR:a = sigR + gFlangeR

  mixL:a = ntrpol:a(gFlangeL, aL, DryWet)
  mixR:a = ntrpol:a(gFlangeR, aR, DryWet)

  outs mixL * 0.59, mixR * 0.59

  clear gFlangeL, gFlangeR
endin
</CsInstruments>
<CsScore>
i "Input"   0 24
i "Flanger" 0 24
e
</CsScore>
</CsoundSynthesizer>
