<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-arrays-first-modern.csd: Partials from Two Arrays
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// the code of "ReceivePartial" is now what we did in the first part
// note that we reduced some random deviations as the audible
// effect is different (stronger) compared to a simple sine

instr SendPartials

  // two arrays of the same length, with frequencies and amplitudes
  iFreqs:i[] = fillarray:i(100, 200, 300, 400, 500)
  iAmps:i[] = fillarray:i(0.5, 0.3, 0.2, 0.1, 0.1)

  ndex:i = 0
  while ndex < lenarray(iFreqs) do

  // get the frequency and the amplitude for a certain partial
  Freq:i = iFreqs[ndex]
  Amp:i = iAmps[ndex]

  // ... and send them as p4 and p5 (p3 is set to this p3)
  schedule "ReceivePartials", 0, p3, Amp, Freq

  ndex += 1

  od

endin

instr ReceivePartials

  Amp:i = p4
  Freq:i = p5
  AttackTime:i = random:i(1 / 1000, 3 / 1000)
  Env:a = transeg:a(0, AttackTime, 4, Amp, p3 - AttackTime, -4, 0)
  EnvRndDb:a = randi:a(1, 6, 2)
  PchRnd:k = randi:k(1 / 12, 3, 2)
  Sine:a = poscil:a(Env * ampdb(EnvRndDb), mtof(PchRnd + ftom(Freq)))
  outs Sine, Sine

endin
</CsInstruments>
<CsScore>
i "SendPartials" 0 5
</CsScore>
</CsoundSynthesizer>
