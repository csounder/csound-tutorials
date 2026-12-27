<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-rezzy-random-modern.csd: Two Restless Resonant Filters
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gInputGain@global:k init 1     // Input gain, 0 to 1
gRezzyLvl@global:k init 0.96   // Rezzy VCF, 0 to 1
gRandDepthL@global:k init 100  // Random depth L, 0 to 2000
gRandRateL@global:k init 10    // Random rate L, 1 to 20
gRandDepthR@global:k init 100  // Random depth R, 0 to 2000
gRandRateR@global:k init 9     // Random rate R, 1 to 20
gRezzyCutL@global:k init 400   // Rezzy cut L, 20 to 1500
gRezzyRezL@global:k init 15    // Rezzy resonance L, 10 to 30
gRezzyCutR@global:k init 400   // Rezzy cut R, 20 to 1500
gRezzyRezR@global:k init 15    // Rezzy resonance R, 10 to 30
gDryWet@global:k init 0.95     // Dry/wet, 0 to 1
gVerbLvl@global:k init 0.9     // Reverb, 0 to 1
gVerbSize@global:k init 0.8    // Reverb size, 0.2 to 1
gVerbDamp@global:k init 8000   // Reverb damp, 20 to 12000
gRezzyL@global:a init 0
gRezzyR@global:a init 0
gVerbL@global:a init 0
gVerbR@global:a init 0

instr Input

  // audio input
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  aR:a = aL

  aL = aL * gInputGain
  aR = aR * gInputGain

  vincr gRezzyL, aL * gRezzyLvl
  vincr gRezzyR, aR * gRezzyLvl

endin

instr Rezzy
  denorm gRezzyL, gRezzyR

  k1:k = randh:k(gRandDepthL, gRandRateL)
  k2:k = randh:k(gRandDepthR, gRandRateR)

  aL:a = rezzy(gRezzyL, (gRezzyCutL + k1), (gRezzyCutL + k1) / (gRezzyRezL))
  aR:a = rezzy(gRezzyR, (gRezzyCutR + k2), (gRezzyCutR + k2) / (gRezzyRezR))

  aL = clip(aL, 1, 0.8)
  aR = clip(aR, 1, 0.8)

  mixL:a = ntrpol:a(gRezzyL * 0.56, aL * 0.56, gDryWet)
  mixR:a = ntrpol:a(gRezzyR * 0.56, aR * 0.56, gDryWet)

  vincr gVerbL, mixL * gVerbLvl
  vincr gVerbR, mixR * gVerbLvl

  outs mixL * 2.4, mixR * 2.4

  clear gRezzyL, gRezzyR
endin

instr Reverb
  denorm gVerbL, gVerbR
  aL:a, aR:a reverbsc gVerbL, gVerbR, gVerbSize, gVerbDamp
  mixL:a = ntrpol:a(gVerbL * 0.6, aL * 0.6, gDryWet)
  mixR:a = ntrpol:a(gVerbR * 0.6, aR * 0.6, gDryWet)
  outs mixL * 2.4, mixR * 2.4
  clear gVerbL, gVerbR
endin
</CsInstruments>
<CsScore>
i "Input"  0 14
i "Rezzy"  0 14
i "Reverb" 0 14
e
</CsScore>
</CsoundSynthesizer>
