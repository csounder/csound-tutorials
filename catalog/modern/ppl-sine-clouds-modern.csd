<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-sine-clouds-modern.csd: Clouds of Glasses, Bowls and Plucks
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// now choose one of the new sounds (here WineGlass)
// and replay the cloud (end of workshop I) with it

instr Cloud

  MinDens:i = 2
  MaxDens:i = 7
  MinPitch:i = 40
  MaxPitch:i = 80
  MinVolDb:i = -40
  MaxVolDb:i = -10
  MinDur:i = 1 / 3
  MaxDur:i = 3

  FirstDens:i = (MinDens + MaxDens) / 2
  Density:k init FirstDens

  NextEvent:k = metro(Density)
  if NextEvent == 1 then
  kPitch:k = random:k(MinPitch, MaxPitch)
  Volume:k = random:k(MinVolDb, MaxVolDb)
  Duration:k = random:k(MinDur, MaxDur)
  schedulek "WineGlass", 0, Duration, Volume, kPitch
  Density = random:k(MinDens, MaxDens)
  endif
endin

instr WineGlass

  VolumeDb:i = p4   // db
  BasePitch:i = p5  // midi note number

  BaseFreq:i = mtof:i(BasePitch)
  iFreqProps:i[] = fillarray:i(1, 2.32, 4.25, 6.63, 9.38)
  iAmps:i[] = fillarray:i(1 / 2, 1 / 5, 1 / 9, 1 / 12, 1 / 19)

  DurVar:i = 0.5
  DurDiffStep:i = (1 - DurVar) * p3 / (lenarray(iFreqProps) - 1)

  ndex:i = 0
  while ndex < lenarray(iFreqProps) do

  Freq:i = BaseFreq * iFreqProps[ndex]
  Amp:i = ampdb(VolumeDb) * iAmps[ndex]
  DurDiff:i = DurDiffStep * ndex

  schedule "ReceivePartials", 0, p3 - DurDiff, Amp, Freq

  ndex += 1

  od

endin

instr ReceivePartials

  Amp:i = p4
  Freq:i = p5
  AttackTime:i = random:i(1 / 1000, 3 / 1000)
  Env:a = transeg:a(0, AttackTime, 4, Amp, p3 - AttackTime, -4, 0)
  EnvRndDb:a = randi:a(2, 5, 2)
  PchRnd:k = randi:k(1 / 10, 4, 2)
  Sine:a = poscil:a(Env * ampdb(EnvRndDb), mtof(PchRnd + ftom(Freq)))
  outs Sine * 2.8, Sine * 2.8

endin
</CsInstruments>
<CsScore>
i "Cloud" 0 30
</CsScore>
</CsoundSynthesizer>
