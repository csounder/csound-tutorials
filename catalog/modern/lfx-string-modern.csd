<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-string-modern.csd: LiveFX 16: String Resonators
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gStresL@global:a init 0
gStresR@global:a init 0

instr LiveFX1
  StresLvl:k init 0.99    // String resonator, 0 to 1
  InputGain:k init 1      // Input gain, 0 to 1
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gStresL, aL * StresLvl
  vincr gStresR, aR * StresLvl
endin

instr Streson             // 'Streson' resonator bank after Steven Cook
  Feedback:k init 0.95    // Feedback, 0.8 to 0.97
  Pitch1LKnob:k init 2    // Pitch 1 left, 0.25 to 4
  Pitch2LKnob:k init 3    // Pitch 2 left, 0.25 to 5
  Pitch3LKnob:k init 5    // Pitch 3 left, 0.25 to 6
  Pitch1RKnob:k init 0.5  // Pitch 1 right, 0.25 to 2
  Pitch2RKnob:k init 1.1  // Pitch 2 right, 0.25 to 4
  Pitch3RKnob:k init 4.6  // Pitch 3 right, 0.25 to 8
  RandRateL:k init 0.2    // Random rate left, 0.1 to 1
  RandRateR:k init 0.3    // Random rate right, 0.1 to 1
  RandDepthL:k init 0.01  // Random depth left, 0 to 1
  RandDepthR:k init 0.01  // Random depth right, 0 to 1
  DryWetKnob:k init 0.6   // Dry/wet, 0 to 1
  denorm gStresL, gStresR

  Fbk:k = Feedback

  Pitch1L:k = Pitch1LKnob
  Pitch2L:k = Pitch2LKnob
  Pitch3L:k = Pitch3LKnob

  RndL1:k = jitter(RandDepthL, RandRateL, RandRateR)
  RndL2:k = jitter(RandDepthL, RandRateL, RandRateR)
  RndL3:k = jitter(RandDepthL, RandRateL, RandRateR)

  res1L:a = streson(gStresL, 155 * Pitch1L * RndL1, Fbk)
  res2L:a = streson(gStresL, 164 * Pitch2L * RndL2, Fbk)
  res3L:a = streson(gStresL, 175 * Pitch3L * RndL3, Fbk)

  aL:a = (res1L + res2L + res3L) * 0.3

  Pitch1R:k = Pitch1RKnob
  Pitch2R:k = Pitch2RKnob
  Pitch3R:k = Pitch3RKnob

  RndR1:k = jitter(RandDepthR, RandRateR, RandRateL)
  RndR2:k = jitter(RandDepthR, RandRateR, RandRateL)
  RndR3:k = jitter(RandDepthR, RandRateR, RandRateL)

  res1R:a = streson(gStresR, 105 * Pitch1R * RndR1, Fbk)
  res2R:a = streson(gStresR, 167 * Pitch2R * RndR2, Fbk)
  res3R:a = streson(gStresR, 206 * Pitch3R * RndR3, Fbk)

  aR:a = (res1R + res2R + res3R) * 0.3

  DryWet:k = DryWetKnob

  mixL:a = ntrpol:a(gStresL, aL, DryWet)
  mixR:a = ntrpol:a(gStresR, aR, DryWet)

  outs mixL, mixR

  clear gStresL, gStresR
endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Streson" 0 24
e
</CsScore>
</CsoundSynthesizer>
