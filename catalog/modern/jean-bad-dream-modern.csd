<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bad-dream-modern.csd: Bad Dreams
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// Plink Mix volume
gPlinkVol@global:k init 0

instr Bass
  // Read MIDI input
  iPitch:i = cpsmidinn(p4)
  Velo:i = linlin:i(p5, 0, 1, 0, 127)

  // Set the decay factor and pitch random
  DecFac:i = linlin:i(p4, 1, 0.5, 36, 60)
  iRandom:i = random:i(0.999, 1.001)

  // Set up the oscillator
  PitchLFO:k = oscil:k(0.004, 1, -1) + 1
  iMode:i = 2                  // square
  PWM:i = random:i(0.13, 0.2)
  Osc:a = vco2(0.5, (iPitch * iRandom * PitchLFO), iMode, PWM)

  // Filter the sound
  LpfLo:i = iPitch * 2
  LpfVel:i = linlin:i(Velo, 0.3, 1)
  LpfHi:i = limit:i((iPitch * 16), 1000, (3000 * LpfVel))
  FiltDec:i = 1.2 * DecFac
  Cutoff:k = linlin:k(expcurve(madsr(0.00001, FiltDec, 0, 0.05), 8), LpfLo, LpfHi)
  Filt:a = mvclpf2(Osc, Cutoff, 0.1)

  // Apply a volume envelope
  VolVel:i = linlin:i(Velo, 0.22, 0.32)
  VolAtt:i = bpf:i(Velo, 0, 0.008, 0.3, 0.008, 0.6, 0.001, 1, 0.00001)
  VolDec:i = 4 * DecFac
  VolEnv:k = madsr(VolAtt, VolDec, 0, 0.05) * VolVel

  // Post processing
  iFold:i = 0.4 * VolVel
  aFold:a = mirror:a((Filt * VolEnv), -iFold, iFold)
  Eq1:a = rbjeq(aFold, 350, 0.2, 3, 1, 8)
  Eq2:a = rbjeq(aFold, 2500, 0.2, 2, 1, 8)
  aEq:a = rbjeq((Eq1 + Eq2), 100, 0.5, 1, 1, 10)

  // Output the audio
  aOut:a = dcblock2((aEq * 0.8))
  outs aOut * 5.1, aOut * 5.1  // play
endin

instr BassPlay
  // Set up the trigger and performance values
  Trig:k = metro(1)
  Note:k init 0
  Velo:k init 0
  kCount:k init 0

  // Trigger the notes
  if (Trig != 0) then
  if ((kCount == 0) || (kCount == 2) || (kCount == 4) || (kCount == 6) || (kCount == 7)) then
  Note = int(gauss:k(11) + 33)
  Velo = random:k(16, 127)

  // Set up duration
  if ((kCount == 6) || (kCount == 7)) then
  Dur:k = 1
  else
  Dur = 2
  endif

  // Play the note
  schedulek("bass", 0, Dur, Note, Velo)
  endif

  // Increase the note counter
  kCount = (kCount + 1) % 8
  endif
endin

instr Pad
  // Setup
  Trig:k = metro(2.7182818 / (2 * 3.1415927))
  IntIndex:k init 0
  IntDir:k init 0
  Interval:k init 0
  Note:k init 50
  kPitch:k init cpsmidinn(60)
  PitchRandom:k init gauss:i(0.01) + 1

  // Trigger change
  if (Trig != 0) then
  // Note selection by interval change
  IntIndex = int(betarand:k(4.99, 0.7, 0.7))
  Interval = bpf:k(IntIndex, 0, 2, 1, 4, 2, 6, 3, 8, 4, 10)
  if (IntDir == 0) then        // upwards
  if ((Note + Interval) > 72) then
  if ((Note - Interval) < 46) then
  IntIndex = limit:k((IntIndex - 2), 0, 5)
  Interval = bpf:k(IntIndex, 0, 2, 1, 4, 2, 6, 3, 8, 5, 10)
  Note -= Interval
  else
  Note -= Interval
  endif
  else
  Note += Interval
  IntDir = 1
  endif
  else                         // downwards
  if ((Note - Interval) < 46) then
  if ((Note + Interval) > 72) then
  IntIndex = limit:k((IntIndex - 2), 0, 5)
  Interval = bpf:k(IntIndex, 0, 2, 1, 4, 2, 6, 3, 8, 5, 10)
  Note -= Interval
  else
  Note += Interval
  endif
  else
  Note -= Interval
  IntDir = 0
  endif
  endif
  PitchRandom = gauss:k(0.1) + 1
  endif

  // Oscillator setup
  kPitch = cpsmidinn(port(Note, 0.09, 60)) * PitchRandom
  PitchDrift:k = randomh:k(0.994, 1.006, 0.5, 3)
  PitchLFO:k = oscil:k(0.009, 1.5, -1) + 1
  PWM:k = oscil:k(0.1, 4, -1) + 0.2
  Osc1:a = vco2(0.5, (kPitch * PitchLFO), 0)
  Osc2:a = vco2(0.5, (kPitch * PitchDrift * PitchLFO), 2, PWM)
  Osc3:a = oscil:a(0.05, (kPitch * PitchLFO * 2), -1)

  // Set up the filter
  Cutoff:k = kPitch * 1.7
  Filt1:a = mvchpf(mvclpf2(Osc1, Cutoff, 0.2), 100)
  Filt2:a = mvchpf(mvclpf2(Osc2, Cutoff, 0.2), 100)

  // Volume envelope
  VolEnv:k = linseg:k(0, 5, 0, 10, 1, 49, 1, 4, 0, 10, 1, 9, 1, 1, 0) * 0.14

  // Output the audio
  OutL:a = (Filt1 + Osc3) * VolEnv
  OutR:a = (Filt2 + Osc3) * VolEnv
  RevSend:i = 0.05
  chnmix((OutL * RevSend), "RevShort.L")
  chnmix((OutR * RevSend), "RevShort.R")
  outs OutL * 5.1, OutR * 5.1  // play
endin

instr Plink1
  // Read MIDI input
  iPitch:i = cpsmidinn(p4)
  Velo:i = p5 / 127

  // Envelope setup
  Att:i = linlin:i(Velo, 0.001, 0.00001)
  Dec:i = linlin:i(Velo, 0.1, 0.05)
  Len:i = 2 * (Att + Dec)
  if (p3 < Len) then
  xtratim (Len - p3)
  endif
  VolFac:i = linlin:i(Velo, 0.05, 0.1)
  Env1:k = madsr(Att, Dec, 0, Dec) * VolFac
  Env2:k = madsr(Att, Dec, 0, Dec, Dec) * VolFac

  // Oscillator setup
  PitchRand:i = linrand:i(0.05) + 0.975
  PitchUp:i = random:i(1.93, 2.27)
  Osc1:a = oscil:a(Env1, (iPitch * PitchRand), -1)
  Osc2:a = oscil:a(Env2, (iPitch * PitchRand * PitchUp), -1)

  // Output the audio
  RevSend:i = linlin:i(Velo, 0.7, 0.1) * random:i(0.6, 1)
  iPan:i = limit:i(linrand:i(1), 0.1, 0.9)
  aOut:a = (Osc1 + Osc2) * gPlinkVol
  OutL:a, OutR:a pan2 aOut, iPan
  chnmix((OutL * RevSend), "RevLong.L")
  chnmix((OutR * RevSend), "RevLong.R")
  chnmix(OutL, "Plink.L")
  chnmix(OutR, "Plink.R")
endin

instr Plink2
  // Read in MIDI
  iPitch:i = cpsmidinn(p4)
  Velo:i = p5 / 127

  // Volume envelope
  VolAtt:i = bpf:i(Velo, 0, 0.04, 0.3, 0.009, 0.6, 0.003, 1, 0.0001)
  VolDec:i = p3 - VolAtt
  VolFac:i = linlin:i(Velo, 0.35, 0.45)
  Len:i = VolAtt + VolDec
  if (p3 < Len) then
  xtratim (Len - p3)
  endif
  VolEnv:k = madsr(VolAtt, VolDec, 0, 0.05) * VolFac

  // Oscillator
  PitchRandom:i = gauss:i(0.1) + 1
  Quality:i = random:i(0.1, 0.3)
  Osc:a = vco2(0.5, (iPitch * PitchRandom), 0, 0.5, 0, Quality)

  // Filter
  LpfLoVel:i = linlin:i(Velo, 0.8, 1.2)
  LpfLo:i = random:i((iPitch * 1.5), (iPitch * 3))
  LpfHi:i = linlin:i(Velo, 1500, 5000)
  LpfAtt:i = linlin:i(Velo, 0.01, 0.001)
  LpfDec:i = linlin:i(Velo, 1, 0.6)
  Cutoff:k = linlin:k(madsr(LpfAtt, LpfDec, 0, 0.1), LpfLo, LpfHi)
  Filt:a = mvclpf2(Osc, Cutoff, 0.75)

  // Output the audio
  RevSend:i = linlin:i(Velo, 0.3, 0.05) * random:i(0.7, 1)
  iPan:i = limit:i(gauss:i(0.5) + 0.5, 0.25, 0.75)
  aOut:a = Filt * VolEnv * gPlinkVol
  OutL:a, OutR:a pan2 aOut, iPan
  chnmix((OutL * RevSend), "RevLong.L")
  chnmix((OutR * RevSend), "RevLong.R")
  chnmix(OutL, "Plink.L")
  chnmix(OutR, "Plink.R")
endin

instr Plink3
  // Read MIDI input
  iPitch:i = cpsmidinn(p4)
  Velo:i = p5 / 127

  // Volume envelope
  VolFac:i = linlin:i(Velo, 0.06, 0.13)
  VolEnv:k = madsr(0.0001, 0.9, 0, 0.0999) * VolFac

  // Oscillator setup
  PitchRandom:i = random:i(0.95, 1.05)
  PitchStart:i = random:i(1.005, 1.07)
  PitchDrift:k = port(randomh:k(0.99, 1.01, 0.417), 0.3, PitchStart)
  Osc1:a = vco2(0.3, (iPitch * PitchRandom), 2, 0.5)
  Osc2:a = vco2(0.3, (iPitch * PitchRandom * PitchDrift), 2, 0.5)

  // Filter
  iCutoff:i = random:i(5.1, 6.3) * iPitch
  kCutoff:k = linlin:k(expcurve(madsr(0.00001, 0.09, 0, 0.05), 8), iCutoff, 6000)
  Filt:a = mvclpf2((Osc1 + Osc2), kCutoff, 0.1)

  // Output the audio
  RevSend:i = random:i(0.2, 0.4)
  iPan:i = limit:i(random:i(0, 1), 0.2, 0.8)
  aOut:a = Filt * VolEnv * gPlinkVol
  OutL:a, OutR:a pan2 aOut, iPan
  chnmix((OutL * RevSend), "RevShort.L")
  chnmix((OutR * RevSend), "RevShort.R")
  chnmix(OutL, "Plink.L")
  chnmix(OutR, "Plink.R")
endin

instr PlinkMix
  // Create audio channels
  chn_a("Plink.L", 3)
  chn_a("Plink.R", 3)

  // Read in the audio
  InL:a = chnget:a("Plink.L")
  InR:a = chnget:a("Plink.R")

  // Set the Pink vol
  gPlinkVol = linseg:k(0, 10.3, 0, 6.7, 1, 30, 1, 5.2, 0, 8.8, 0, 2, 1, 20, 1, 7, 0)

  // output the audio
  OutL:a = InL
  OutR:a = InR
  outs OutL * 5.1, OutR * 5.1

  // clear the channels
  chnclear("Plink.L")
  chnclear("Plink.R")
endin

instr RevShort
  // Create the channels
  chn_a("RevShort.L", 3)
  chn_a("RevShort.R", 3)

  // Read the input
  InL:a = chnget:a("RevShort.L")
  InR:a = chnget:a("RevShort.R")

  // Set up the reverb
  RevTime:i = 1
  RevL:a = reverb(InL, RevTime)
  RevR:a = reverb(InR, RevTime)

  // Output the audio
  OutL:a = RevL
  OutR:a = RevR
  outs OutL * 5.1, OutR * 5.1

  // Clear the channels
  chnclear("RevShort.L")
  chnclear("RevShort.R")
endin

instr RevLong
  // Create the input channels
  chn_a("RevLong.L", 3)
  chn_a("RevLong.R", 3)

  // Read the audio input
  InL:a = chnget:a("RevLong.L")
  InR:a = chnget:a("RevLong.R")

  // Set up the reverb
  RevTime:i = 2
  HDiff:i = 0
  RevL:a = nreverb(InL, RevTime, HDiff)
  RevR:a = nreverb(InR, RevTime, HDiff)

  // Filter
  Hpf:i = 300
  HpL:a = butterhp(RevL, Hpf)
  HpR:a = butterhp(RevR, Hpf)

  // Output the audio
  VolFac:i = 0.6
  OutL:a = HpL * VolFac
  OutR:a = HpR * VolFac
  outs OutL * 5.1, OutR * 5.1

  // Clear channels
  chnclear("RevLong.L")
  chnclear("RevLong.R")
endin

instr PlayPlink
  // Set up instrument array
  Ins1:i = nstrnum("Plink1")
  Ins2:i = nstrnum("Plink2")
  Ins3:i = nstrnum("Plink3")
  iInstruments[] = fillarray(Ins1, Ins2, Ins3)

  // Set up performance parameters
  Trig:k = metro(3)
  Note:k init 55
  Velo:k init 60
  InsIndex:k init 0

  // Note LFO
  Ramp:i = ftgenonce(0, 0, 4096, -7, 0, 4096, 1)
  NoteLFO:k = oscil:k(13, 3 / 7, Ramp) + 52

  if (Trig != 0) then
  InsIndex = int(random:k(0, 31) % 3)
  Velo = random:k(0, 127)
  Note = int(NoteLFO)
  schedulek(iInstruments[InsIndex], 0, 0.2, Note, Velo)
  endif
endin

instr Crackle
  // Set up
  DustRate:i = random:i(20, 50)
  TrigThresh:i = linrand:i(0.2) + 0.48
  LpfHi:i = linlin:i(betarand:i(1, 1.7, 0.3), 4000, 7000)
  LpfLo:i = random:i(600, 2000)
  Hpf:i = random:i(250, 850)
  AmpDec:i = (1 * DustRate) * random:i(0.7, 1.2)
  VolFac:i = (linrand:i(0.3) + 0.7) * 0.02
  FiltDec:i = (1 / DustRate) * random:i(0.3, 0.8)
  FiltAtt:i = limit:i(((1 / DustRate) - FiltDec), 0.0001, 1)
  LpfQ:i = random:i(0.1, 0.5)

  // Set up the dust and trigger
  kDust:k = dust:k(1, DustRate)
  Trig:k = trigger(kDust, TrigThresh, 0)
  Lpf:k = trandom(Trig, LpfLo, LpfHi)
  AmpEnv:k = triglinseg:k(Trig, 0, 0.00001, 1, AmpDec, 0) * VolFac
  FiltEnv:k = lagud:k(Lpf, FiltAtt, FiltDec)

  // Create the noise
  iNoise:i = linrand(1)
  aNoise:a = noise(AmpEnv, iNoise)
  Filt:a = butterhp(mvclpf1(aNoise, FiltEnv, LpfQ), Hpf)

  // Outut the audio
  iPan:i = random:i(0.2, 0.8)
  OutL:a, OutR:a pan2 (Filt * VolFac), iPan
  outs OutL * 5.1, OutR * 5.1
endin

instr AmpNoise
  // Low hum
  HumOsc:a = vco2(0.5, 50, 2, 0.1)
  HumFilt:a = butterhp(mvclpf2(HumOsc, 200, 0), 50)
  HumVol:k = oscil:k(0.1, 7) + 0.74
  HumFilt *= HumVol * 0.3

  // Noise
  PinkVol:k = port(randomh:k(0.04, 0.01, 3), 0.09, 0.03)
  Pink:a = fractalnoise(0.012, 1)
  aDust:a = dust:a(1, 50)
  PinkHpf:k = port(randomh:k(7500, 8500, 3), 0.03, 7800)
  PinkBand:k = port(randomh:k(2500, 4000, 4), 0.04, 2500)
  PinkFilt:a = butterbp(Pink, PinkHpf, PinkBand)
  DustFilt:a = butterbp(aDust, 3000, 1500)
  DustRate:k = random:k(0.2, 1)
  DustVol:k = randomh:k(0, 1, DustRate)
  aDust *= DustVol * 0.2

  // Crackle
  CrackTrig:k = gausstrig(1, 0.07, 0.8, 0, 1)
  CrackDur:k init 0
  if (CrackTrig != 0) then
  CrackDur = betarand:k(5.3, 0.7, 0.8) + 0.7
  schedulek("Crackle", 0, CrackDur)
  endif

  // Volume envelope
  Env:k = linseg:k(0, 0.1, 1, (p3 - 2.1), 1, 2, 0) * 0.6

  // Output the audio
  DustPan:k = randomh:k(0.2, 0.8, 0.3)
  DustL:a, DustR:a pan2 aDust, DustPan
  OutL:a = (PinkFilt + HumFilt + DustL) * Env
  OutR:a = (PinkFilt + HumFilt + DustR) * Env
  outs OutL * 5.1, OutR * 5.1
endin
</CsInstruments>
<CsScore>
i "PlinkMix"  0   60
i "RevLong"   0   60
i "RevShort"  0   60
i "AmpNoise"  0   60
i "BassPlay"  .01 59.99
i "Pad"       .01 59.99
i "PlayPlink" .01 59.99
e
</CsScore>
</CsoundSynthesizer>
