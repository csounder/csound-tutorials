<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-string-harmonics-modern.csd: Harmonics on a Piano String
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gImp@global:i = ftgen(0, 0, 4097, 9, 0.5, 1, 0)  // shape for the hammer inpulse
gdetuning@global:i = ftgen(0, 0, 128, 21, 1, 1)  // random array used for fixing unique detune values for each note
gDryMap@global:i = ftgen(0, 0, 4096, 7, 1, 2048, 1, 2048, 0) // dry mixer control mapping
gWetMap@global:i = ftgen(0, 0, 4096, 7, 0, 2048, 1, 2048, 1) // wet mixer control mapping
gSendM@global:a, gSendL@global:a, gSendR@global:a init 0 // initialise variable used for sending audio between instruments

opcode Oscil1a(amp:i, frq:i, ifn:i):a            // an oscillator that plays a single cycle of an audio waveform at a-rate
  ptr:a = line:a(0, 1 / frq, 1)
  sig:a = tablei:a(ptr, ifn, 1)
  env:a = linseg:a(1, 1 / frq, 1, 0.001, 0)
  xout sig * amp * env
endop

instr 1                                          // read in widgets
  gdetune@global:k init 1.5                      // Strings: Detune, 0 to 50
  grelease@global:k init 0.15                    // Strings: Release, 0.01 to 12
  gHarmRange@global:k init 0.645                 // Harmonic: Velocity, 0 to 2
  gHarmOffset@global:k init 0                    // Harmonic: Offset, -1 to 1
  gHarmKybd@global:k init 0                      // Harmonic: Keyboard track, 0 to 1
  gNumRange@global:k init 15                     // Fundamental: Range, 0 to 127
  gNumOffset@global:k init 30                    // Fundamental: Offset, 0 to 127
  gHammFrq@global:k init 100                     // Attack hammer: Offset, 1 to 4000
  gHammTrk@global:k init 0.33                    // Attack hammer: Keyboard track, 0 to 1
  gRelHammAmp@global:k init 0.3                  // Release hammer: Amplitude, 0 to 1
  gRelHammFrq@global:k init 100                  // Release hammer: Offset, 1 to 4000
  gRelHammTrk@global:k init 0.4                  // Release hammer: Keyboard track, 0 to 1
  gAmpVel@global:k init 0.5                      // Amplitude: Velocity, 0 to 1
  gAmp@global:k init 0.3                         // Amplitude: Amplitude, 0 to 1
  gToneVel@global:k init 0.75                    // Attack hammer: Velocity, 0 to 1
  gDryWet@global:k init 0.3                      // Reverb: Dry/wet, 0 to 1
  gDry@global:k = table:k(gDryWet, gDryMap, 1)   // map dry/wet control
  gWet@global:k = table:k(gDryWet, gWetMap, 1)
  gRvbSize@global:k init 0.55                    // Reverb: Size, 0.4 to 0.999
  gRvbLPF@global:k init 3000                     // Reverb: Damping, 50 to 20000
  gStWidth@global:k init 0.01                    // Stereo: Width, 0.0001 to 0.1

  gStMix@global:k init 0.5                       // Stereo: Dry/wet, 0 to 1
  gfeedback@global:k init 1                      // Strings: Sustain, 0 to 1
  gcutoff@global:k init 1                        // Strings: Damping, 0.001 to 1
  gDoubleStrength@global:k init 0                // Harmonic: Double strength
endin

instr 2                                          // hammered string instrument
  // Fundemental
  num:i = p4
  NumOffset:i = i(gNumOffset)
  NumRange:i = i(gNumRange)
  icps:i = cpsmidinn(((num / 127) * NumRange) + NumOffset) // derive fundemental frequency
  acps:a = interp(icps)

  // Impulse
  // ;(click impulse)
  // aImpls mpulse 1,0

  // ;(noise impulse)
  // aNoise pinkish 1
  // iatt = 0.001
  // isus = 0.05
  // idec = 0.01
  // isuslev veloc 0.5,1
  // aEnv linseg 0,iatt,isuslev,isus,isuslev,idec,0
  // aImpls = aNoise * aEnv
  // aImpls butlp aImpls,1000

  // (hammer impulse)
  krel:k = release()
  krel init 0
  krms:k init 0
  trig:k = trigger(krel, 0.5, 0)
  if trig == 1 then
  reinit RELEASE_HAMMER
  endif

RELEASE_HAMMER:
  if i(krel) == 1 then                           // Insert release hammer values
  AmpVel:i = i(gRelHammAmp) * ((i(krms) * 3) + 0.03)
  frq:i = i(gRelHammFrq) * semitone(i(gRelHammTrk) * num)
  else
  frq = i(gHammFrq) * semitone(i(gHammTrk) * num)
  AmpVel = 1 - i(gAmpVel) + p5 * (1 - (1 - i(gAmpVel))) / 127
  endif

  Impls:a = Oscil1a(AmpVel, frq, gImp)

  rireturn
  icf:i = 12 - (8 * i(gToneVel)) + p5 * (12 - (12 - (8 * i(gToneVel)))) / 127
  Impls = butlp(Impls, cpsoct(icf))

  // Harmonic
  HarmVel:i = i(gHarmRange) + p5 * (0 - (i(gHarmRange))) / 127
  HarmKybd:i = (i(gHarmKybd) * (128 - num)) / 128
  HarmRatio:i = 1 + i(gHarmOffset) + HarmVel + HarmKybd

  // Detuning
  detune:i = table:i(num, gdetuning)             // = i(gkdetune)
  detune = detune * i(gdetune)

  // Double Waveguide Filter
  cutoff:k = (sr / 2) * gcutoff
  feedback:k = 0.249999999 * gfeedback
  Wg2:a = wguide2(Impls, acps * cent(detune), acps * HarmRatio * cent(detune), cutoff, cutoff, feedback, feedback)
  Wg2_2:a = wguide2(Impls, acps * cent(-detune), acps * HarmRatio * cent(-detune), cutoff, cutoff, feedback, feedback)
  if gDoubleStrength == 1 then
  Wg2 = wguide2(Wg2 * 0.13, acps * cent(detune), acps * HarmRatio * cent(detune), cutoff, cutoff, feedback, feedback)
  Wg2_2 = wguide2(Wg2_2 * 0.13, acps * cent(-detune), acps * HarmRatio * cent(-detune), cutoff, cutoff, feedback, feedback)
  endif
  Wg2 = dcblock2(Wg2 + Wg2_2)

  krms = rms(Wg2)

  // Release
  irel:i = i(grelease)
  kCF:k = expsegr:k(sr / 3, irel, 20)
  Env:a = expsegr:a(1, irel, 0.001)
  Wg2 = tone(Wg2, kCF)
  Wg2 = Wg2 * Env

  gSendM = gSendM + Wg2
endin

instr 98                                         // spatialising short delays
  trig:k = changed(gStWidth)
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:
  DelTimL:i = random:i(0.00001, i(gStWidth))
  DelSigL:a = delay(gSendM, DelTimL)
  DelTimR:i = random:i(0.00001, i(gStWidth))
  DelSigR:a = delay(gSendM, DelTimR)
  rireturn
  Dry:k = table:k(gStMix, gDryMap, 1)
  Wet:k = table:k(gStMix, gWetMap, 1)
  aL:a = ((gSendM * Dry) + (DelSigL * Wet)) * gDry
  aR:a = ((gSendM * Dry) + (DelSigR * Wet)) * gDry
  gSendL = gSendL + gSendM + DelSigL
  gSendR = gSendR + gSendM + DelSigR
  outs aL * gAmp, aR * gAmp
  clear gSendM
endin

instr 99
  aL:a, aR:a reverbsc gSendL, gSendR, gRvbSize, gRvbLPF
  outs aL * gWet * gAmp, aR * gWet * gAmp
  clear gSendL, gSendR
endin
</CsInstruments>
<CsScore>
i 1  0 40
i 98 0 40
i 99 0 40

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
