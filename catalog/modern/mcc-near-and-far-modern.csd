<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-near-and-far-modern.csd: Near and Far
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  PortTime:k = linseg:k(0, 0.001, 0.2)
  Amp1:k init 1       // Set 1: Amplitude, 0 to 1
  Amp2:k init 0.25    // Set 2: Amplitude, 0 to 1
  Rvb1:k init 0       // Set 1: Reverb, 0 to 1
  Rvb2:k init 1       // Set 2: Reverb, 0 to 1
  RvbSize:k init 0.8  // Size, 0 to 0.999
  RvbLPF:k init 5000  // Reverb lowpass, 20 to 20000
  LPF1:k init 0       // Set 1: Lowpass, 0 to 1
  LPF2:k init 1       // Set 2: Lowpass, 0 to 1
  LPF_CF:k init 5000  // Filter: Lowpass cutoff frequency, 20 to 20000
  HPF1:k init 0       // Set 1: Highpass, 0 to 1
  HPF2:k init 1       // Set 2: Highpass, 0 to 1
  HPF_CF:k init 150   // Filter: Highpass cutoff frequency, 20 to 20000
  Wid1:k init 1       // Set 1: Width, 0 to 1
  Wid2:k init 1       // Set 2: Width, 0 to 1
  Mor:k = 0           // Morph, 0 to 1
  Mor = portk(Mor, PortTime)

  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  // aL,aR diskin2 "ClassicalGuitar.wav",1,0,1

  Amp:k = ntrpol:k(Amp1, Amp2, Mor)
  Rvb:k = ntrpol:k(Rvb1, Rvb2, Mor)
  LPF:k = ntrpol:k(LPF1, LPF2, Mor)
  HPF:k = ntrpol:k(HPF1, HPF2, Mor)
  Wid:k = ntrpol:k(Wid1, Wid2, Mor)
  HPF = pow:k(HPF, 0.2)
  LPF = pow:k(LPF, 0.2)

  aL *= Amp^2
  aR *= Amp^2

  LPF_L:a = butlp(aL, LPF_CF)
  LPF_R:a = butlp(aR, LPF_CF)
  aL = ntrpol:a(aL, LPF_L, LPF)
  aR = ntrpol:a(aR, LPF_R, LPF)

  HPF_L:a = buthp(aL, HPF_CF)
  HPF_R:a = buthp(aR, HPF_CF)
  aL = ntrpol:a(aL, HPF_L, HPF)
  aR = ntrpol:a(aR, HPF_R, HPF)

  RvbL:a, RvbR:a reverbsc aL, aR, RvbSize, RvbLPF
  aL = ntrpol:a(aL, RvbL, Rvb)
  aR = ntrpol:a(aR, RvbR, Rvb)

  WidL:a = ntrpol:a(aL, (aL + aR) * 0.75, Wid)
  WidR:a = ntrpol:a(aR, (aL + aR) * 0.75, Wid)
  aL = WidL
  aR = WidR

  outs aL * 0.57, aR * 0.57

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
