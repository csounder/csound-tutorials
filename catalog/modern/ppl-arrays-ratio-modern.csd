<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-arrays-ratio-modern.csd: Partials as Proportions
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// we substitute the raw frequencies in the main instrument by proportions

instr SendPartials

  // frequencies are now calculated by a base frequency ...
  BaseFreq:i = 100
  // ... and an array of proportions
  iFreqProps:i[] = fillarray:i(1, 2, 3, 4, 5)
  iAmps:i[] = fillarray:i(0.5, 0.3, 0.2, 0.1, 0.1)

  ndex:i = 0
  while ndex < lenarray(iFreqProps) do

  // frequency is now basefreq times proportion
  Freq:i = BaseFreq * iFreqProps[ndex]
  Amp:i = iAmps[ndex]

  schedule "ReceivePartials", 0, p3, Freq, Amp

  ndex += 1

  od

endin

instr ReceivePartials

  Freq:i = p4
  Amp:i = p5
  AttackTime:i = random:i(1 / 1000, 3 / 1000)
  Env:a = transeg:a(0, AttackTime, 4, Amp, p3 - AttackTime, -4, 0)
  EnvRndDb:a = randi:a(1, 3, 2)
  PchRnd:k = randi:k(1 / 12, 6, 2)
  Sine:a = poscil:a(Env * ampdb(EnvRndDb), mtof(PchRnd + ftom(Freq)))
  outs Sine, Sine

endin
</CsInstruments>
<CsScore>
i "SendPartials" 0 5
</CsScore>
</CsoundSynthesizer>
