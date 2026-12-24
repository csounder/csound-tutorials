<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-arrays-env-modern.csd: High Partials Die First
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// implement different duration for the partials

instr SendPartials

  BasePitch:i = p4  // midi note number
  VolumeDb:i = p5   // db

  BaseFreq:i = mtof:i(BasePitch)
  iFreqProps:i[] = fillarray:i(1, 2, 3, 4, 5)
  iAmps:i[] = fillarray:i(0.5, 0.3, 0.2, 0.1, 0.1)

  // variations of the partial durations:
  // 1 = all partial have the same duration
  // 0.5 = higher partials have half the duration
  DurVar:i = 0.5
  DurDiffStep:i = (1 - DurVar) * p3 / (lenarray(iFreqProps) - 1)

  ndex:i = 0
  while ndex < lenarray(iFreqProps) do

  // frequency is now basefreq times proportion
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
  PchRnd:k = randi:k(1 / 10, 6, 2)
  Sine:a = poscil:a(Env * ampdb(EnvRndDb), mtof(PchRnd + ftom(Freq)))
  outs Sine, Sine

endin
</CsInstruments>
<CsScore>
i "SendPartials" 0 5 48 -6
</CsScore>
</CsoundSynthesizer>
