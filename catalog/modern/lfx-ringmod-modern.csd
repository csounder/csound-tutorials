<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-ringmod-modern.csd: LiveFX 4: Ring Modulator
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gRingModL@global:a init 0
gRingModR@global:a init 0

instr LiveFX1
  RingModLvl:k init 0.96      // Ring change, 0 to 1
  InputGainKnob:k init 1      // Input gain, 0 to 1
  // audio input
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // in place of the live input
  aR:a = aL

  InputGain:k = InputGainKnob

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gRingModL, aL * RingModLvl
  vincr gRingModR, aR * RingModLvl
endin

instr RingMod                 // from Heintz
  RingModFrqLKnob:k init 500  // Ring change frequency left, 10 to 1800
  RingModFrqRKnob:k init 400  // Ring change frequency right, 10 to 1800
  DryWetKnob:k init 0.94      // Dry/wet, 0 to 1

  RingModFrqL:k = RingModFrqLKnob
  RingModFrqR:k = RingModFrqRKnob

  aL:a = poscil:a(gRingModL, RingModFrqL)
  aR:a = poscil:a(gRingModR, RingModFrqR)

  DryWet:k = DryWetKnob

  mixL:a = ntrpol:a(gRingModL, aL, DryWet)
  mixR:a = ntrpol:a(gRingModR, aR, DryWet)

  outs mixL * 0.89, mixR * 0.89

  clear gRingModL, gRingModR

endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "RingMod" 0 24
e
</CsScore>
</CsoundSynthesizer>
