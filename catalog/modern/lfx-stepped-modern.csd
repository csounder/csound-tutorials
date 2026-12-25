<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-stepped-modern.csd: LiveFX 9: Stepped Filter
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gRezzyL@global:a init 0
gRezzyR@global:a init 0

instr Input
  InputGain:k init 1      // Input gain, 0 to 1
  RezzyLvl:k init 0.96    // Rezzy VCF, 0 to 1
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gRezzyL, aL * RezzyLvl
  vincr gRezzyR, aR * RezzyLvl

endin

instr Rezzy
  DryWet:k init 0.95      // Dry/wet, 0 to 1
  RezzyCutL:k init 300    // Rezzy cutoff left, 250 to 1200
  RezzyRezL:k init 18     // Rezzy resonance left, 1 to 21
  RezzyCutR:k init 400    // Rezzy cutoff right, 250 to 1200
  RezzyRezR:k init 18     // Rezzy resonance right, 1 to 21
  RandRateL:k init 10     // Random rate left, 0.5 to 50
  RandDepthL:k init 0.75  // Random depth left, 0 to 0.99
  RandRateR:k init 19     // Random rate right, 0.5 to 50
  RandDepthR:k init 0.75  // Random depth right, 0 to 0.99
  denorm gRezzyL, gRezzyR

  k1:k = randh:k(RezzyCutL * RandDepthL, RandRateL)
  k2:k = randh:k(RezzyCutR * RandDepthR, RandRateR)

  aL:a = rezzy(gRezzyL, RezzyCutL + k1, RezzyRezL)
  aR:a = rezzy(gRezzyR, RezzyCutR + k2, RezzyRezR)

  mixL:a = ntrpol:a(gRezzyL * 0.56, aL * 0.56, DryWet)
  mixR:a = ntrpol:a(gRezzyR * 0.56, aR * 0.56, DryWet)

  outs mixL * 2.6, mixR * 2.6

  clear gRezzyL, gRezzyR

endin
</CsInstruments>
<CsScore>
i "Input" 0 24
i "Rezzy" 0 24
e
</CsScore>
</CsoundSynthesizer>
