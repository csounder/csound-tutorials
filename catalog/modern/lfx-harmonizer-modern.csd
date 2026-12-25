<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-harmonizer-modern.csd: LiveFX 15: Spectral Harmonizer
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gPVSharmonL@global:a init 0
gPVSharmonR@global:a init 0

instr LiveFX1
  InputGainKnob:k init 1               // Input gain, 0 to 1
  HarmonLvl:k init 0.99                // Harmonizer, 0 to 1
  aL:a = diskin2:a("sing.wav", 1, 0, 1) // in place of the live input
  aR:a = aL

  InputGain:k = InputGainKnob

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gPVSharmonL, aL * HarmonLvl
  vincr gPVSharmonR, aR * HarmonLvl
endin

instr PVSharmon                        // from Heintz
  DryWetKnob:k init 0.76               // Dry/wet, 0 to 1
  Note1:k init 1.1                     // Note 1, 0.5 to 2
  Note2:k init 0.9                     // Note 2, 0.5 to 2
  denorm gPVSharmonL, gPVSharmonR

  aIn:a = (gPVSharmonL + gPVSharmonR) * 0.5

  FFTsize:i = 256
  Overlap:i = FFTsize / 4
  WinSize:i = FFTsize
  WinType:i = 1                        // von-Hann window

  fInput:f = pvsanal(aIn, FFTsize, Overlap, WinSize, WinType)

  fTransp1:f = pvscale(fInput, Note1)  // cent(-300)
  fTransp2:f = pvscale(fInput, Note2)  // cent(300)

  Out1:a = pvsynth(fTransp1)
  Out2:a = pvsynth(fTransp2)

  aL:a = Out1
  aR:a = Out2

  DryWet:k = DryWetKnob

  mixL:a = ntrpol:a(aIn, aL, DryWet)
  mixR:a = ntrpol:a(aIn, aR, DryWet)

  outs mixL, mixR

  clear gPVSharmonL, gPVSharmonR

endin
</CsInstruments>
<CsScore>
i "LiveFX1"   0 24
i "PVSharmon" 0 24
e
</CsScore>
</CsoundSynthesizer>
