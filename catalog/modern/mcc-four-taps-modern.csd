<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-four-taps-modern.csd: Four Taps, Three Kinds of Feedback
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2015)

instr 1
  kDelTim1:k init 12.5  // Set 1: Time, 0 to 100
  aDelTim1:a = interp(kDelTim1 * 0.01)
  Tone1:k init 12000    // Set 1: Tone, 0 to 20000
  Pan1:k init 0.2       // Set 1: Pan, 0 to 1
  Level1:k init 0.8     // Set 1: Level, 0 to 1

  kDelTim2:k init 50    // Set 2: Time, 0 to 100
  aDelTim2:a = interp(kDelTim2 * 0.01)
  Tone2:k init 5000     // Set 2: Tone, 0 to 20000
  kPan2:k init 0.4      // Set 2: Pan, 0 to 1
  Level2:k init 0.25    // Set 2: Level, 0 to 1

  kDelTim3:k init 87.5  // Set 3: Time, 0 to 100
  aDelTim3:a = interp(kDelTim3 * 0.01)
  Tone3:k init 16000    // Set 3: Tone, 0 to 20000
  Pan3:k init 0.8       // Set 3: Pan, 0 to 1
  Level3:k init 0.5     // Set 3: Level, 0 to 1

  kDelTim4:k init 1.5   // Set 4: Time, 0.001 to 30
  aDelTim4:a = interp(kDelTim4)
  Tone4:k init 8000     // Set 4: Tone, 0 to 20000
  Pan4:k init 0.6       // Set 4: Pan, 0 to 1
  Level4:k init 0.7     // Set 4: Level, 0 to 1

  Feedback:k init 0.75  // Feedback, 0 to 1
  Level:k init 1        // Level, 0 to 1
  Mix:k init 0.5        // Mix, 0 to 1
  kMode:k init 1        // Type, 1 to 3: Mode 1 | Mode 2 | Mode 3

  InL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  InR:a = InL

  if kMode == 1 then

  // left channel
  bufL:a delayr 30
  TapL1:a = deltapi(aDelTim1 * aDelTim4)
  TapL1 = tone(TapL1, Tone1)
  TapL2:a = deltapi(aDelTim2 * aDelTim4)
  TapL2 = tone(TapL2, Tone2)
  TapL3:a = deltapi(aDelTim3 * aDelTim4)
  TapL3 = tone(TapL3, Tone3)
  TapL4:a = deltapi(aDelTim4)
  TapL4 = tone(TapL4, Tone4)
  delayw InL + (TapL4 * Feedback)

  // right channel
  bufR:a delayr 30
  TapR1:a = deltapi(aDelTim1 * aDelTim4)
  TapR1 = tone(TapR1, Tone1)
  TapR2:a = deltapi(aDelTim2 * aDelTim4)
  TapR2 = tone(TapR2, Tone2)
  TapR3:a = deltapi(aDelTim3 * aDelTim4)
  TapR3 = tone(TapR3, Tone3)
  TapR4:a = deltapi(aDelTim4)
  TapR4 = tone(TapR4, Tone4)
  delayw InR + (TapR4 * Feedback)

  elseif kMode == 2 then

  // left channel
  buf:a delayr 30
  TapL1 = deltapi(aDelTim1 * aDelTim4)
  TapL1 = tone(TapL1, Tone1)
  delayw InL + (TapL1 * Feedback)
  buf delayr 30
  TapL2 = deltapi(aDelTim2 * aDelTim4)
  TapL2 = tone(TapL2, Tone2)
  delayw InL + (TapL2 * Feedback)
  buf delayr 30
  TapL3 = deltapi(aDelTim3 * aDelTim4)
  TapL3 = tone(TapL3, Tone3)
  delayw InL + (TapL3 * Feedback)
  buf delayr 30
  TapL4 = deltapi(aDelTim4)
  TapL4 = tone(TapL4, Tone4)
  delayw InL + (TapL4 * Feedback)

  // right channel
  buf delayr 30
  TapR1 = deltapi(aDelTim1 * aDelTim4)
  TapR1 = tone(TapR1, Tone1)
  delayw InR + (TapR1 * Feedback)
  buf delayr 30
  TapR2 = deltapi(aDelTim2 * aDelTim4)
  TapR2 = tone(TapR2, Tone2)
  delayw InR + (TapR2 * Feedback)
  buf delayr 30
  TapR3 = deltapi(aDelTim3 * aDelTim4)
  TapR3 = tone(TapR3, Tone3)
  delayw InR + (TapR3 * Feedback)
  buf delayr 30
  TapR4 = deltapi(aDelTim4)
  TapR4 = tone(TapR4, Tone4)
  delayw InR + (TapR4 * Feedback)

  elseif kMode == 3 then

  FBmixL:a, FBmixR:a init 0
  TapL1 = vdelay(InL + FBmixL, aDelTim1 * aDelTim4 * 1000, 30000)
  TapL2 = vdelay(InL + FBmixL, aDelTim2 * aDelTim4 * 1000, 30000)
  TapL3 = vdelay(InL + FBmixL, aDelTim3 * aDelTim4 * 1000, 30000)
  TapL4 = vdelay(InL + FBmixL, aDelTim4 * 1000, 30000)
  TapR1 = vdelay(InR + FBmixR, aDelTim1 * aDelTim4 * 1000, 30000)
  TapR2 = vdelay(InR + FBmixR, aDelTim2 * aDelTim4 * 1000, 30000)
  TapR3 = vdelay(InR + FBmixR, aDelTim3 * aDelTim4 * 1000, 30000)
  TapR4 = vdelay(InR + FBmixR, aDelTim4 * 1000, 30000)

  TapL1 = tone(TapL1, Tone1)
  TapL2 = tone(TapL2, Tone2)
  TapL3 = tone(TapL3, Tone3)
  TapL4 = tone(TapL4, Tone4)
  TapR1 = tone(TapR1, Tone1)
  TapR2 = tone(TapR2, Tone2)
  TapR3 = tone(TapR3, Tone3)
  TapR4 = tone(TapR4, Tone4)

  FBmixL = (TapL1 + TapL2 + TapL3 + TapL4) * Feedback / 4
  FBmixR = (TapR1 + TapR2 + TapR3 + TapR4) * Feedback / 4

  endif

  MixL:a = sum:a(TapL1 * Level1 * Pan1, TapL2 * Level2 * kPan2, TapL3 * Level3 * Pan3, TapL4 * Level4 * Pan4)
  MixR:a = sum:a(TapR1 * Level1 * (1 - Pan1), TapR2 * Level2 * (1 - kPan2), TapR3 * Level3 * (1 - Pan3), TapR4 * Level4 * (1 - Pan4))

  outs ((MixL * Mix) + (InL * (1 - Mix))) * Level, ((MixR * Mix) + (InR * (1 - Mix))) * Level
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
