<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-moog-pair-modern.csd: A Moog Filter for Each Ear
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gInputGain@global:k init 1    // Input gain, 0 to 1
gMoogLvl@global:k init 0.99   // Moog VCF, 0 to 1
gMoogCutL@global:k init 200   // Moog cut L, 40 to 4000
gMoogRezL@global:k init 0.7   // Moog resonance L, 0 to 1
gMoogCutR@global:k init 300   // Moog cut R, 40 to 4000
gMoogRezR@global:k init 0.8   // Moog resonance R, 0 to 1
gDryWet@global:k init 0.9     // Dry/wet, 0 to 1
gVerbLvl@global:k init 0.8    // Reverb, 0 to 1
gVerbSize@global:k init 0.8   // Reverb size, 0.2 to 1
gVerbDamp@global:k init 8000  // Reverb damp, 20 to 12000
gMoogL@global:a init 0
gMoogR@global:a init 0
gVerbL@global:a init 0
gVerbR@global:a init 0

instr Input

  // audio input
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  aR:a = aL

  aL = aL * gInputGain
  aR = aR * gInputGain

  vincr gMoogL, aL * gMoogLvl
  vincr gMoogR, aR * gMoogLvl

endin

instr MoogVCF
  denorm gMoogL, gMoogR

  aL:a = moogvcf2(gMoogL, gMoogCutL, gMoogRezL)
  aR:a = moogvcf2(gMoogR, gMoogCutR, gMoogRezR)

  aL = clip(aL, 1, 0.99)
  aR = clip(aR, 1, 0.99)

  mixL:a = ntrpol:a(gMoogL, aL, gDryWet)
  mixR:a = ntrpol:a(gMoogR, aR, gDryWet)

  vincr gVerbL, mixL * gVerbLvl
  vincr gVerbR, mixR * gVerbLvl

  outs (mixL * 3) * 0.74, (mixR * 3) * 0.74

  clear gMoogL, gMoogR
endin

instr Reverb
  denorm gVerbL, gVerbR
  aL:a, aR:a reverbsc gVerbL, gVerbR, gVerbSize, gVerbDamp
  mixL:a = ntrpol:a(gVerbL, aL, gDryWet)
  mixR:a = ntrpol:a(gVerbR, aR, gDryWet)
  outs mixL * 0.74, mixR * 0.74
  clear gVerbL, gVerbR
endin
</CsInstruments>
<CsScore>
i "Input"   0 14
i "MoogVCF" 0 14
i "Reverb"  0 14
e
</CsScore>
</CsoundSynthesizer>
