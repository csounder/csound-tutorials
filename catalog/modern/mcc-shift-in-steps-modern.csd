<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-shift-in-steps-modern.csd: Pitch Shift, Again and Again
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gHanning@global:i = ftgen(0, 0, 4097, 20, 2)
gTriangle@global:i = ftgen(0, 0, 4097, 20, 3)
gHalfSine@global:i = ftgen(0, 0, 4097, 9, 0.5, 1, 0)
gSquare@global:i = ftgen(0, 0, 4097, 7, 0, 64, 1, 4096 - 128, 1, 64, 0)
gPulse@global:i = ftgen(0, 0, 4097, 20, 6, 1, 0.5)
gPerc@global:i = ftgen(0, 0, 4097, 16, 0, 64, -2, 1, 4096 - 64, -2, 0)
gRevPerc@global:i = ftgen(0, 0, 4097, 16, 0, 4096 - 64, -2, 1, 64, -2, 0)

opcode pitchshifter(inL:a, inR:a, ratio:k, feedback:k, DelIn:k, Smooth:k, maxdelay:i, wfn:i):(a, a) // individual buffer feedback
  setksmps 1

  PortTime:k = linseg:k(0, 0.001, 1)
  // if kSmooth>0 then     ; portamento smoothing
  ratio = portk(ratio, PortTime * Smooth)
  kDelay:k = portk(DelIn, PortTime * Smooth)
  // endif

  aDelay:a = interp(kDelay)

  rate:a = (ratio - 1) / kDelay         // subtract 1/1 speed

  phase1:a = phasor:a(-rate)            // moving phase 1-0
  phase2:a = phasor:a(-rate, 0.5)       // moving phase 1-0 - phase offset by 180 degrees (.5 radians)

  gate1:a = tablei:a(phase1, wfn, 1, 0, 1)
  gate2:a = tablei:a(phase2, wfn, 1, 0, 1)

  buf1:a delayr maxdelay                // declare delay buffer
  delsig1:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig1:a = delsig1 * gate1
  delayw inL + (GatedSig1 * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf2:a delayr maxdelay                // declare delay buffer
  delsig2:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig2:a = delsig2 * gate2
  delayw inL + (GatedSig2 * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf3:a delayr maxdelay                // declare delay buffer
  delsig3:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig3:a = delsig3 * gate1
  delayw inR + (GatedSig3 * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf4:a delayr maxdelay                // declare delay buffer
  delsig4:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig4:a = delsig4 * gate2
  delayw inR + (GatedSig4 * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  GatedMixL:a = (GatedSig1 + GatedSig2) * 0.5
  GatedMixR:a = (GatedSig3 + GatedSig4) * 0.5
  xout GatedMixL, GatedMixR
endop

opcode pitchshifter2(inL:a, inR:a, ratio:k, feedback:k, DelIn:k, Smooth:k, maxdelay:i, wfn:i):(a, a) // global feedback signal
  setksmps 1

  PortTime:k = linseg:k(0, 0.001, 1)
  // if kSmooth>0 then     ; portamento smoothing
  ratio = portk(ratio, PortTime * Smooth)
  kDelay:k = portk(DelIn, PortTime * Smooth)
  // endif

  aDelay:a = interp(kDelay)

  rate:a = (ratio - 1) / kDelay         // subtract 1/1 speed
  phase1:a = phasor:a(-rate)            // moving phase 1-0
  phase2:a = phasor:a(-rate, 0.5)       // moving phase 1-0 - phase offset by 180 degrees (.5 radians)

  gate1:a = tablei:a(phase1, wfn, 1, 0, 1)
  gate2:a = tablei:a(phase2, wfn, 1, 0, 1)

  GatedMixL:a, GatedMixR:a init 0

  buf1:a delayr maxdelay                // declare delay buffer
  delsig1:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig1:a = delsig1 * gate1
  delayw inL + (GatedMixL * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf2:a delayr maxdelay                // declare delay buffer
  delsig2:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig2:a = delsig2 * gate2
  delayw inL + (GatedMixL * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf3:a delayr maxdelay                // declare delay buffer
  delsig3:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig3:a = delsig3 * gate1
  delayw inR + (GatedMixR * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf4:a delayr maxdelay                // declare delay buffer
  delsig4:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig4:a = delsig4 * gate2
  delayw inR + (GatedMixR * feedback)   // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  GatedMixL = (GatedSig1 + GatedSig2) * 0.5
  GatedMixR = (GatedSig3 + GatedSig4) * 0.5

  xout GatedMixL, GatedMixR
endop

// iterative pitchshifter
opcode pitchshifter3, aa, aakikkiip     // global feedback signal
  inL:a, inR:a, ratio:k, NIter:i, DelIn:k, Smooth:k, maxdelay:i, wfn:i, iCount:i xin
  setksmps 1

  PortTime:k = linseg:k(0, 0.001, 1)
  // if kSmooth>0 then     ; portamento smoothing
  ratioL:k = portk(ratio^iCount, PortTime * Smooth)
  kDelay:k = portk(DelIn, PortTime * Smooth)
  // endif

  aDelay:a = interp(kDelay)

  rate:a = (ratioL - 1) / kDelay        // subtract 1/1 speed
  phase1:a = phasor:a(-rate)            // moving phase 1-0
  phase2:a = phasor:a(-rate, 0.5)       // moving phase 1-0 - phase offset by 180 degrees (.5 radians)

  gate1:a = tablei:a(phase1, wfn, 1, 0, 1)
  gate2:a = tablei:a(phase2, wfn, 1, 0, 1)

  GatedMixL:a, GatedMixR:a init 0

  buf1:a delayr maxdelay                // declare delay buffer
  delsig1:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig1:a = delsig1 * gate1
  delayw inL                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf2:a delayr maxdelay                // declare delay buffer
  delsig2:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig2:a = delsig2 * gate2
  delayw inL                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf3:a delayr maxdelay                // declare delay buffer
  delsig3:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig3:a = delsig3 * gate1
  delayw inR                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf4:a delayr maxdelay                // declare delay buffer
  delsig4:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig4:a = delsig4 * gate2
  delayw inR                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  GatedMixL = (GatedSig1 + GatedSig2) * 0.5
  GatedMixR = (GatedSig3 + GatedSig4) * 0.5

  MixL:a, MixR:a init 0
  if iCount < NIter then
  MixL, MixR pitchshifter3 inL, inR, ratio, NIter, kDelay, Smooth, maxdelay, wfn, iCount + 1
  endif

  xout GatedMixL + MixL, GatedMixR + MixR
endop

// harmonic iterative
opcode pitchshifter4, aa, aakikkiip     // global feedback signal
  inL:a, inR:a, ratIn:k, NIter:i, DelIn:k, Smooth:k, maxdelay:i, wfn:i, iCount:i xin
  setksmps 1

  kratio:k = ratIn * (iCount + 1) / iCount
  iratio:i = i(kratio) * (iCount + 1) / iCount

  PortTime:k = linseg:k(0, 0.001, 1)
  if Smooth > 0 then                    // portamento smoothing
  kratio = portk(kratio, PortTime * Smooth)
  kDelay:k = portk(DelIn, PortTime * Smooth)
  endif

  aDelay:a = interp(kDelay)
  // koctfract = kSemitones/12   ;TRANSPOSITION AS FRACTION OF AN OCTAVE
  // kratio  = cpsoct(8+koctfract)/cpsoct(8) ;RATIO OF NEW FREQ TO A DECLARED BASE FREQUENCY (MIDDLE C)

  rate:a = (kratio - 1) / kDelay        // subtract 1/1 speed
  phase1:a = phasor:a(-rate)            // moving phase 1-0
  phase2:a = phasor:a(-rate, 0.5)       // moving phase 1-0 - phase offset by 180 degrees (.5 radians)

  gate1:a = tablei:a(phase1, wfn, 1, 0, 1)
  gate2:a = tablei:a(phase2, wfn, 1, 0, 1)

  GatedMixL:a, GatedMixR:a init 0

  buf1:a delayr maxdelay                // declare delay buffer
  delsig1:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig1:a = delsig1 * gate1
  delayw inL                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf2:a delayr maxdelay                // declare delay buffer
  delsig2:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig2:a = delsig2 * gate2
  delayw inL                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf3:a delayr maxdelay                // declare delay buffer
  delsig3:a = deltap3(phase1 * aDelay)  // variable tap
  GatedSig3:a = delsig3 * gate1
  delayw inR                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  buf4:a delayr maxdelay                // declare delay buffer
  delsig4:a = deltap3(phase2 * aDelay)  // variable tap
  GatedSig4:a = delsig4 * gate2
  delayw inR                            // WRITE AUDIO TO THE BEGINNING OF THE DELAY BUFFER, MIX IN FEEDBACK SIGNAL - PROPORTION DEFINED BY gkFB

  GatedMixL = (GatedSig1 + GatedSig2) * 0.5
  GatedMixR = (GatedSig3 + GatedSig4) * 0.5

  MixL:a, MixR:a init 0
  if iCount < NIter then
  MixL, MixR pitchshifter4 inL, inR, kratio, NIter, kDelay, Smooth, maxdelay, wfn, iCount + 1
  endif

  xout GatedMixL + MixL, GatedMixR + MixR
endop

instr 1
  InL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  InR:a = InL
  // aInL  vco2 0.2,100,4,0.5
  // aInR  = aInL

  Feedback:k init 0.9                   // Feedback, 0 to 1
  NIter:k init 1                        // Iterations, 1 to 10

  kDelay:k = 0.1                        // Delay, 0.01 to 4
  Smooth:k init 0                       // Smooth, 0 to 99
  kMode:k init 1                        // Mode, 1 to 3: Feedback | Iteration | Harmonic
  IntervalMode:k init 1                 // Interval, 1 to 2: Semitone | Ratio

  if changed(IntervalMode) == 1 then    // semitones mode
  if IntervalMode == 1 then
  chnset "visible(0)", "RatioPlant_ident"
  chnset "visible(1)", "SemitonesPlant_ident"
  else                                  // ratio mode
  chnset "visible(1)", "RatioPlant_ident"
  chnset "visible(0)", "SemitonesPlant_ident"
  endif
  endif

  if IntervalMode == 1 then
  Semitones:k = 7                       // Semitones: Semitones, -48 to 48
  Snap:k init 1                         // Semitones: Snap
  if Snap == 1 then
  if frac(Semitones) != 0 then
  Semitones = round(Semitones)
  chnset Semitones, "Semitones"
  endif
  endif
  Ratio:k = semitone(Semitones)
  else
  Numerator:k init 3                    // Ratio: Numerator, 1 to 99
  Denominator:k init 2                  // Ratio: Denominator, 1 to 99
  Ratio = Numerator / Denominator
  Semitones = log2(Ratio) * 12
  endif

  if changed(kMode) == 1 then
  if kMode == 1 then
  chnset "visible(1)", "Feedback_ident"
  chnset "visible(1)", "FBLabel_ident"
  chnset "visible(1)", "FBMethod_ident"
  chnset "visible(0)", "NIter_ident"
  elseif kMode == 2 then
  chnset "visible(0)", "Feedback_ident"
  chnset "visible(0)", "FBLabel_ident"
  chnset "visible(0)", "FBMethod_ident"
  chnset "visible(1)", "NIter_ident"
  else
  chnset "visible(1)", "Feedback_ident"
  chnset "visible(0)", "FBLabel_ident"
  chnset "visible(0)", "FBMethod_ident"
  chnset "visible(1)", "NIter_ident"
  endif
  endif

  MaxDelay:i = 4
  kWindow:k init 1                      // Window, 1 to 7: Hanning | Triangle | Half Sine | Square | Pulse | Perc. | Rev.Perc.

  if changed(kWindow) == 1 then
  reinit UPDATE
  endif
UPDATE:
  Wfn:i = gHanning + i(kWindow) - 1

  if kMode == 1 then
  FBMethod:k init 1                     // Feedback method, 1 to 2: Indiv. | Global

  if FBMethod == 1 then
  PS_L:a, PS_R:a pitchshifter InL, InR, Ratio, Feedback, kDelay, Smooth, MaxDelay, Wfn
  elseif FBMethod == 2 then
  PS_L, PS_R pitchshifter2 InL, InR, Ratio, Feedback, kDelay, Smooth, MaxDelay, Wfn
  endif
  elseif kMode == 2 then
  if changed(NIter) == 1 then
  reinit UPDATE3
  endif
UPDATE3:
  PS_L, PS_R pitchshifter3 InL, InR, Ratio, i(NIter), kDelay, Smooth, MaxDelay, Wfn
  elseif kMode == 3 then                // harmonic iterative
  if changed(NIter) == 1 then
  reinit UPDATE4
  endif
  FBL:a, FBR:a init 0
UPDATE4:
  PS_L, PS_R pitchshifter4 InL + FBL, InR + FBL, semitone(Semitones - 12), i(NIter), kDelay, Smooth, MaxDelay, Wfn
  FBL = PS_L * Feedback
  FBR = PS_R * Feedback
  endif

  rireturn
  Mix:k init 0.5                        // Mix, 0 to 1
  MixL:a = ntrpol:a(InL, PS_L, Mix)
  MixR:a = ntrpol:a(InR, PS_R, Mix)
  Level:k init 1                        // Level, 0 to 1
  outs MixL * Level, MixR * Level
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
