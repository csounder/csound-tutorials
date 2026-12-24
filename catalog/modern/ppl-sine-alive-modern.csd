<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-sine-alive-modern.csd: One Sine That Is Alive
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// and add random deviations to attack time

instr PercSine
  iDb:i = -14
  MidiPitch:i = 70
  AttackTime:i = random:i(1 / 1000, 3 / 1000)  // seconds for rise from zero to maximum
  Env:a = transeg:a(0, AttackTime, 4, ampdb(iDb), p3 - AttackTime, -4, 0)
  EnvRndDb:a = randi:a(2, 20, 2)
  PchRnd:k = randi:k(1 / 6, 6, 2)
  Sine:a = poscil:a(Env * ampdb(EnvRndDb), mtof(MidiPitch + PchRnd))
  outs Sine * 3.8, Sine * 3.8
endin
</CsInstruments>
<CsScore>
i "PercSine" 0 5
</CsScore>
</CsoundSynthesizer>
