<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-tibetan-bowl-modern.csd: Tibetan Bowl
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ... or tibetan bowl

instr TibetanBowl

  BasePitch:i = p4  // midi note number
  VolumeDb:i = p5   // db

  BaseFreq:i = mtof:i(BasePitch)
  iFreqProps:i[] = fillarray:i(1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99)
  iAmps:i[] = fillarray:i(1 / 2, 1 / 5, 1 / 11, 1 / 16, 1 / 23, 1 / 31, 1 / 40)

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
  outs Sine * 1.6, Sine * 1.6

endin
</CsInstruments>
<CsScore>
i "TibetanBowl" 0 5 48 -6
</CsScore>
</CsoundSynthesizer>
