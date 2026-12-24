<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-sine-cloud-modern.csd: Sine Cloud
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// put all together and clean up code

instr Cloud

  MinDens:i = 2
  MaxDens:i = 7
  MinPitch:i = 66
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
  schedulek "PercSine", 0, Duration, Volume, kPitch
  Density = random:k(MinDens, MaxDens)
  endif
endin

instr PercSine
  iDb:i = p4
  MidiPitch:i = p5
  AttackTime:i = random:i(1 / 1000, 3 / 1000)
  Env:a = transeg:a(0, AttackTime, 4, ampdb(iDb), p3 - AttackTime, -4, 0)
  EnvRndDb:a = randi:a(2, 20, 2)
  PchRnd:k = randi:k(1 / 10, 6, 2)
  Sine:a = poscil:a(Env * ampdb(EnvRndDb), mtof(MidiPitch + PchRnd))
  Sine = linen:a(Sine, 0.003, p3, 0)
  outs Sine, Sine
endin
</CsInstruments>
<CsScore>
i "Cloud" 0 20
</CsScore>
</CsoundSynthesizer>
