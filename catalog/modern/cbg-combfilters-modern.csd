<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-combfilters-modern.csd: Five Tuned Comb Filters
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

instr 1
  FREQ:k = 1        // Frequency, 0.2 to 2
  Freq1:k = 300     // Set 1: Frequency, 50 to 4000
  Freq2:k = 410     // Set 2: Frequency, 50 to 4000
  Freq3:k = 133     // Set 3: Frequency, 50 to 4000
  Freq4:k = 101     // Set 4: Frequency, 50 to 4000
  Freq5:k = 237     // Set 5: Frequency, 50 to 4000

  RES:k init 1      // Filter: Resonance, 0 to 1
  Res1:k init 0.98  // Set 1: Resonance, 0 to 1
  Res2:k init 0.98  // Set 2: Resonance, 0 to 1
  Res3:k init 0.98  // Set 3: Resonance, 0 to 1
  Res4:k init 0.98  // Set 4: Resonance, 0 to 1
  Res5:k init 0.98  // Set 5: Resonance, 0 to 1

  kLP:k = 1         // Filter: Lowpass, 0 to 1
  LP1:k = 12000     // Set 1: Lowpass, 0 to 18000
  LP2:k = 12000     // Set 2: Lowpass, 0 to 18000
  LP3:k = 12000     // Set 3: Lowpass, 0 to 18000
  LP4:k = 12000     // Set 4: Lowpass, 0 to 18000
  LP5:k = 12000     // Set 5: Lowpass, 0 to 18000

  kGAIN:k = 0.5     // Gain, 0 to 1
  Gain1:k = 1       // Set 1: Gain, 0 to 1
  Gain2:k = 1       // Set 2: Gain, 0 to 1
  Gain3:k = 1       // Set 3: Gain, 0 to 1
  Gain4:k = 1       // Set 4: Gain, 0 to 1
  Gain5:k = 1       // Set 5: Gain, 0 to 1

  MIX:k = 1         // Mix, 0 to 1

  InGain:k = 0.5    // In gain, 0 to 1
  InLPOn:k init 0   // Filter: Lowpass on
  InLP:k = 20000    // In lowpass, 20 to 20000
  InHPOn:k init 0   // Filter: Highpass on
  InHP:k = 20       // In highpass, 20 to 20000

  Quantise:k init 0 // Quantize
  if Quantise == 1 then
  Freq1 = cpsmidinn(round(ftom(Freq1)))
  Freq2 = cpsmidinn(round(ftom(Freq2)))
  Freq3 = cpsmidinn(round(ftom(Freq3)))
  Freq4 = cpsmidinn(round(ftom(Freq4)))
  Freq5 = cpsmidinn(round(ftom(Freq5)))
  endif

  PortTime:k = linseg:k(0, 0.01, 0.05)

  FREQ = portk(FREQ, PortTime)
  Freq1 = portk(Freq1, PortTime)
  Freq2 = portk(Freq2, PortTime)
  Freq3 = portk(Freq3, PortTime)
  Freq4 = portk(Freq4, PortTime)
  Freq5 = portk(Freq5, PortTime)

  kLP = portk(kLP, PortTime)
  LP1 = portk(LP1, PortTime)
  LP2 = portk(LP2, PortTime)
  LP3 = portk(LP3, PortTime)
  LP4 = portk(LP4, PortTime)
  LP5 = portk(LP5, PortTime)

  kGAIN = portk(kGAIN, PortTime)
  Gain1 = portk(Gain1, PortTime)
  Gain2 = portk(Gain2, PortTime)
  Gain3 = portk(Gain3, PortTime)
  Gain4 = portk(Gain4, PortTime)
  Gain5 = portk(Gain5, PortTime)

  MIX = portk(MIX, PortTime)

  InGain = portk(InGain, PortTime)
  InLP = portk(InLP, PortTime)
  InHP = portk(InHP, PortTime)

  LiveInput:k init 1 // Live
  TestInput:k init 0 // Test
  if LiveInput == 1 then
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  else
  aL = noise(0.1, 0)
  aR = noise(0.1, 0)
  endif

  aL *= InGain
  aR *= InGain

  if InLPOn == 1 then
  aL = butlp(aL, InLP)
  aR = butlp(aR, InLP)
  endif

  if InHPOn == 1 then
  aL = buthp(aL, InHP)
  aR = buthp(aR, InHP)
  endif

  a1L:a = wguide1(aL, a(Freq1 * FREQ), LP1 * kLP, Res1 * RES)
  a2L:a = wguide1(aL, a(Freq2 * FREQ), LP2 * kLP, Res2 * RES)
  a3L:a = wguide1(aL, a(Freq3 * FREQ), LP3 * kLP, Res3 * RES)
  a4L:a = wguide1(aL, a(Freq4 * FREQ), LP4 * kLP, Res4 * RES)
  a5L:a = wguide1(aL, a(Freq5 * FREQ), LP5 * kLP, Res5 * RES)

  a1R:a = wguide1(aR, a(Freq1 * FREQ), LP1 * kLP, Res1 * RES)
  a2R:a = wguide1(aR, a(Freq2 * FREQ), LP2 * kLP, Res2 * RES)
  a3R:a = wguide1(aR, a(Freq3 * FREQ), LP3 * kLP, Res3 * RES)
  a4R:a = wguide1(aR, a(Freq4 * FREQ), LP4 * kLP, Res4 * RES)
  a5R:a = wguide1(aR, a(Freq5 * FREQ), LP5 * kLP, Res5 * RES)

  MixL:a = sum:a(a1L * a(Gain1), a2L * a(Gain2), a3L * a(Gain3), a4L * a(Gain4), a5L * a(Gain5))
  MixR:a = sum:a(a1R * a(Gain1), a2R * a(Gain2), a3R * a(Gain3), a4R * a(Gain4), a5R * a(Gain5))

  MixL = ntrpol:a(aL, MixL, MIX)
  MixR = ntrpol:a(aR, MixR, MIX)

  outs (MixL * a(kGAIN)) * 0.7, (MixR * a(kGAIN)) * 0.7
endin
</CsInstruments>
<CsScore>
i 1 0 24
e 25
</CsScore>
</CsoundSynthesizer>
