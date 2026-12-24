<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-ursa-major-modern.csd: Multitap Space Station
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0                                                    // this line ensures that certain random number generators will be seeded from the system clock each time Csound is run, ensuring that the results will be different each time.

opcode ListenerTaps, a, kkiip                             // define the form of the user defined opcode
  Size:k, Decay:k, MaxDelay:i, NLisTaps:i, iCount:i xin   // read the input variables
  Time:i = (iCount / NLisTaps) * MaxDelay                 // spread the taps evenly across the delay range
  Time += random:i(-MaxDelay / NLisTaps, MaxDelay / NLisTaps) * 0.5 // add some randomness to the delay time of each tap
  Time = limit:i(Time, 1 / kr, MaxDelay)                  // limit the delay times in case the randomness caused any to exceed the buffer.
  Tap:a = deltapi(Time * Size)                            // tap the delay buffer, scale according to the 'Size' control.
  Tap *= ampdbfs((iCount / NLisTaps) * Decay)             // scale the amplitude of each tap. Later taps will be quieter.
  if (iCount < NLisTaps) then                             // conditionally call the UDO again
  Mix:a = ListenerTaps(Size, Decay, MaxDelay, NLisTaps, iCount + 1) // call the UDO again and increment the counter (iCount)
  endif
  xout Tap + Mix                                          // send audio back to caller instrument , both the audio from the first layer mixed with all subsequent layers
endop

opcode FeedbackTaps, a, kkiip                             // define the form of the user defined opcode
  Size:k, Modulation:k, MaxDelay:i, NFBTaps:i, iCount:i xin // read the input variables

  // aTime rspline     0.08, iMaxDelay-0.08, 0.4, 0.8
  // aTime limit      aTime, 1/kr, iMaxDelay
  Rate:k = rspline:k(Modulation, Modulation * 2, 0.2, 0.5) // rate of change of the random fucntion in the next line
  Time:a = randomi:a(0, MaxDelay, Rate, 1)                // a random function (linear segments) defines the delay tap position (time)
  Tap:a = deltapi(Time * Size)                            // tap the delay buffer, scale according to the 'Size' control.
  if (iCount < NFBTaps) then                              // conditionally call the UDO again
  Mix:a = FeedbackTaps(Size, Modulation, MaxDelay, NFBTaps, iCount + 1) // call the UDO again and increment the counter (iCount)
  endif
  xout Tap + Mix                                          // send audio back to caller instrument
endop

instr 1

  // retrigger a sample periodically

  InL:a = diskin2:a("fox.wav", 1, 0, 1)                   // the live input
  InR:a = InL

  NLisTaps:i = 8                                          // number of listener taps (stationary)
  NFBTaps:i = 15                                          // number of feedback taps (modulated)

  MaxDelay:i = 0.255
  kCF:k init 10000                                        // Damping, 500 to 15000
  FBRatio:k = 0.85                                        // FBRatio, 0 to 1
  FBRatio *= 0.4
  PortTime:k = linseg:k(0, 0.01, 0.05)
  Size:k = 0.5                                            // Size, 0.1 to 1
  Size = portk(Size, PortTime)
  Decay:k init 24                                         // Decay, 0 to 24
  Modulation:k init 1                                     // Modulation, 0.1 to 10

  InLFilt:a = buthp(InL, 200)
  InLFilt = butlp(InLFilt, 8000)

  InRFilt:a = buthp(InR, 200)
  InRFilt = butlp(InRFilt, 8000)

  Buf:a delayr MaxDelay
  LisL:a = ListenerTaps(Size, -Decay, MaxDelay, NLisTaps)
  FBL:a = FeedbackTaps(Size, Modulation, MaxDelay, NLisTaps)
  FBL = dcblock2(FBL)
  FBL = clip(FBL, 0, 0.9)
  FBL = tone(FBL, kCF)
  delayw InLFilt + ((FBL / (NFBTaps^0.02)) * FBRatio)

  Buf delayr MaxDelay
  LisR:a = ListenerTaps(Size, -Decay, MaxDelay, NLisTaps)
  FBR:a = FeedbackTaps(Size, Modulation, MaxDelay, NLisTaps)
  FBR = dcblock2(FBR)
  FBR = clip(FBR, 0, 0.9)
  FBR = tone(FBR, kCF)
  delayw InRFilt + ((FBR / (NFBTaps^0.02)) * FBRatio)

  DryWet:k init 0.7                                       // DryWet, 0 to 1
  MixL:a = ntrpol:a(InL, (LisL * 0.3), DryWet)
  MixR:a = ntrpol:a(InR, (LisR * 0.3), DryWet)

  outs MixL * 2.1, MixR * 2.1

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
