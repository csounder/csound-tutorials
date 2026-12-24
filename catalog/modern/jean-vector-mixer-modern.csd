<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-vector-mixer-modern.csd: Vector Mixer
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode m_vecmix_k, k[], kkiopp // iMode=0: kmix 0-n, iMode!=0: kmix 0-1
  kIn:k, Mix:k, Outs:i, iMode:i, iWrap:i, Blend:i xin

  // Set up internal controls
  kOut:k[] init Outs
  RealMix:k init 0      // internal mix control
  Index:k init 0        // lower vector index
  LastIndex:k init 0    // previous lower vector index
  Vol:k init 1          // volume/balance of higher output
  HiMix:i = (Outs - 1)  // maximum value for internal mix balance

  // Check the indexing/mix mode and set the internal rescale factor
  if (iMode == 0) then  // between 0 and n-1
  Factor:i = 1
  else
  Factor = (Outs - 1)
  endif

  // Process the mix value according mode and wrap state
  if (iWrap == 0) then
  RealMix = limit((Mix * Factor), 0, HiMix)
  else
  RealMix = wrap((Mix * Factor), 0, (HiMix + 0.999))
  endif

  // Set up the index and balance
  Index = int(RealMix)
  if (Index < HiMix) then
  Vol = frac(RealMix)
  else                  // above maximum output
  if (iWrap == 0) then  // if wrap is off stop at last output on max
  Vol = 0
  else
  Vol = frac(RealMix)
  endif
  endif

  if (Index != LastIndex) then // set old output elements to 0
  kOut[LastIndex] = 0
  if (LastIndex < HiMix) then
  kOut[LastIndex + 1] = 0
  else
  if (iWrap == 1) then
  kOut[0] = 0
  endif
  endif
  endif

  // Set the output values
  if (Blend == 0) then
  kOut[Index] = kIn
  else
  kOut[Index] = kIn * (1 - Vol)
  if (Index < HiMix) then
  kOut[Index + 1] = kIn * Vol
  else
  if (iWrap == 1) then
  kOut[0] = kIn * Vol
  endif
  endif
  endif

  // Update the last index
  LastIndex = Index

  // Control output
  xout kOut
endop

opcode m_vecmix_a, a[], akiopp // iMode=0: kmix 0-n, iMode!=0: kmix 0-1
  aIn:a, Mix:k, Outs:i, iMode:i, iWrap:i, Blend:i xin

  // Set up internal controls
  aOut:a[] init Outs
  RealMix:k init 0      // internal mix control
  Index:k init 0        // lower vector index
  LastIndex:k init 0    // previous lower vector index
  Vol:k init 1          // volume/balance of higher output
  HiMix:i = (Outs - 1)  // maximum value for internal mix balance

  // Check the indexing/mix mode and set the internal rescale factor
  if (iMode == 0) then  // between 0 and n-1
  Factor:i = 1
  else
  Factor = (Outs - 1)
  endif

  // Process the mix value according mode and wrap state
  if (iWrap == 0) then
  RealMix = limit((Mix * Factor), 0, HiMix)
  else
  RealMix = wrap((Mix * Factor), 0, (HiMix + 0.999))
  endif

  // Set up the index and balance
  Index = int(RealMix)
  if (Index < HiMix) then
  Vol = frac(RealMix)
  else                  // above maximum output
  if (iWrap == 0) then  // if wrap is off stop at last output on max
  Vol = 0
  else
  Vol = frac(RealMix)
  endif
  endif

  if (Index != LastIndex) then // set old output elements to 0
  aOut[LastIndex] = 0
  if (LastIndex < HiMix) then
  aOut[LastIndex + 1] = 0
  else
  if (iWrap == 1) then
  aOut[0] = 0
  endif
  endif
  endif

  // Set the output values
  if (Blend == 0) then
  aOut[Index] = aIn
  else
  aOut[Index] = aIn * (1 - Vol)
  if (Index < HiMix) then
  aOut[Index + 1] = aIn * Vol
  else
  if (iWrap == 1) then
  aOut[0] = aIn * Vol
  endif
  endif
  endif

  // Update the last index
  LastIndex = Index

  // Audio output
  xout aOut
endop

// p4 = iMode, p5 = iWrap, p6 = iBlend
instr Control
  iMode:i = p4          // indexing mode
  iWrap:i = p5          // Wrap around mode
  Blend:i = p6          // Blend mode
  // Create a sine LFO
  Square:i = ftgenonce(0, 0, 4096, 7, 1, 2048, 1, 0, 0, 2048, 0)
  kLFO:k = oscil(10, 3, Square)

  // Set up a mix control
  kMix:k = line(0, p3, 3)

  // Engage the vector mixer
  NumOutputs:i = 3      // three array elements/channels
  kOuts[] = m_vecmix_k(kLFO, kMix, NumOutputs, iMode, iWrap, Blend)

  // Create three oscillators, whose frequency is influenced by one vector
  // mixer output each
  Osc1:a = vco2(0.2, (110 + kOuts[0]), 0)
  Osc2:a = vco2(0.2, (220 + kOuts[1]), 0)
  Osc3:a = vco2(0.2, (330 + kOuts[2]), 0)

  // Mix the audio and output
  aMix:a = Osc1 + Osc2 + Osc3
  outs aMix * 0.83, aMix * 0.83
endin

// Audio vector mixer
// p4 = iMode, p5 = iWrap, p6 = iBlend
instr Audio
  // Get the inputs
  iMode:i = p4          // Indexiing mode
  iWrap:i = p5          // wrap around mode
  Blend:i = p6          // blending mode

  // Create a sawtooth oscillator
  Osc:a = vco2(0.5, 110, 0)

  // Set up a mix control
  kMix:k = line(0, p3, 3)
  NumOutputs:i = 3      // number of outputs
  aOuts[] = m_vecmix_a(Osc, kMix, NumOutputs, iMode, iWrap, Blend)

  // Pass each output to a different filter
  aLp:a = butterlp(aOuts[0], 400)
  aHp:a = butterhp(aOuts[1], 300)
  aBp:a = butterbp(aOuts[2], 800, 50)

  // Sum the audio and output
  aMix:a = aLp + aHp + aBp
  outs aMix * 0.83, aMix * 0.83
endin
</CsInstruments>
<CsScore>
// Test the control signal vector mixer
// p4 = iMode, p5 = iWrap, p6 = iBlend
//real      index, no wrap, discrete switching
i "Control" 0      6  0     0        0
//  Real index, no wrap, blending
i . +    .      0  0     1
// Normalised index (will go round three times), wrapping, discrete switch
i . . . 1 1 0
//  Normalised index, wrap and blend
i . .          .      1    1   1

// Test the audio vector mixer
//Real    index, no wrap, discrete switching
i "Audio" 24     6  0     0        0
//  Real index, no wrap, blending
i . +    .      0  0     1
//  Normalised index, wrap around, switching
i . .          .      1    1       0
//  Normalise index, wrap around, blend
i . .         .      1    1       1
e
</CsScore>
</CsoundSynthesizer>
