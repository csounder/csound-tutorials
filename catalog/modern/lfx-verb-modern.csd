<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-verb-modern.csd: LiveFX 6: Reverb
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gVerbL@global:a init 0
gVerbR@global:a init 0

instr Input
  InputGain:k init 1                         // Input gain, 0 to 1
  VerbLvl:k init 0.9                         // Reverb, 0 to 1

  // audio input
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1)  // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gVerbL, aL * VerbLvl
  vincr gVerbR, aR * VerbLvl
endin

instr Reverb
  DryWet:k init 0.95                         // Dry/wet, 0 to 1
  VerbSize:k init 0.9                        // Reverb size, 0.1 to 0.98
  VerbDamp:k init 10000                      // Reverb damp, 20 to 20000
  denorm gVerbL, gVerbR
  aL:a, aR:a reverbsc gVerbL, gVerbR, VerbSize, VerbDamp
  mixL:a = ntrpol:a(gVerbL, aL, DryWet)
  mixR:a = ntrpol:a(gVerbR, aR, DryWet)
  outs mixL, mixR
  clear gVerbL, gVerbR
endin
</CsInstruments>
<CsScore>
i "Input"  0 24
i "Reverb" 0 24
e
</CsScore>
</CsoundSynthesizer>
