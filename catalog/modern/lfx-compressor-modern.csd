<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-compressor-modern.csd: LiveFX 33: Compressor
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gCompressorL@global:a init 0
gCompressorR@global:a init 0

instr Input
  InGainKnob:k init 0         // In gain, -36 to 36
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // in place of the live input
  aR:a = aL
  InGain:k = InGainKnob
  aL *= ampdbfs(InGain)
  aR *= ampdbfs(InGain)
  vincr gCompressorL, aL
  vincr gCompressorR, aR
endin

instr Compressor              // after Iain McCurdy from Cabbage
  ThreshKnob:k init -90       // Threshold, -90 to 0
  AttKnob:k init 0.01         // Attack, 0 to 1
  RelKnob:k init 0.05         // Release, 0 to 1
  RatioKnob:k init 5          // Ratio, 1 to 300
  LookKnob:k init 0.01        // Lookahead, 0 to 1
  GainKnob:k init 0           // Out gain, -36 to 36
  LowKneeKnob:k init -36      // Low knee, -90 to 0
  HighKneeKnob:k init -36     // High knee, -90 to 0
  AutogainKnob:k init 0       // Auto gain, 0 to 1
  thresh:k = ThreshKnob
  LowKnee:k = LowKneeKnob
  HighKnee:k = HighKneeKnob
  att:k = AttKnob
  rel:k = RelKnob
  ratio:k = RatioKnob
  kgain:k = GainKnob
  look:k = LookKnob           // look-ahead time (this will have to be cast as an i-time variable)
  look init 0.01

  if changed(look) == 1 then  // if slider is moved...
  reinit REINIT               // ... reinit
  endif
REINIT:
  C_L:a = compress2(gCompressorL, gCompressorL, thresh, LowKnee, HighKnee, ratio, att, rel, i(look)) // compress both channels
  C_R:a = compress2(gCompressorR, gCompressorR, thresh, LowKnee, HighKnee, ratio, att, rel, i(look))
  C_L *= ampdb(kgain)         // apply make up gain
  C_R *= ampdb(kgain)
  rireturn

  Autogain:k = AutogainKnob
  kBP:k = HighKnee - ((HighKnee - LowKnee) * 0.5)
  Final:k = kBP + abs(kBP) / ratio
  MakeUpGain:k = ampdbfs(-Final)
  if Autogain == 1 then
  else
  MakeUpGain = 1
  endif
  C_L *= MakeUpGain
  C_R *= MakeUpGain
  outs C_L, C_R
  clear gCompressorL, gCompressorR
endin
</CsInstruments>
<CsScore>
i "Input"      0 24
i "Compressor" 0 24
e
</CsScore>
</CsoundSynthesizer>
