<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-footsteps-gravel-modern.csd: Footsteps on Gravel
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gReverb@global:a init 0

// Walking on gravel - crunchy, sharp
instr 1
  StepRate:k = 1.8
  Trig:k = metro(StepRate)

  if Trig == 1 then
  iDelay:i = rnd(0.03)
  event "i", 2, iDelay, 0.35, 0.5
  endif
endin

// Single gravel step
instr 2
  iPan:i = p4

  aNoise:a = rand:a(0.25)

  // Sharp attack for crunch
  Env:k = expseg:k(0.0001, 0.005, 1, 0.15, 0.4, 0.195, 0.0001)

  // Multiple frequency bands for crunch texture
  High:a = butterbp(aNoise, 4500 + rnd(2000), 2500)
  MidHigh:a = butterbp(aNoise, 2000 + rnd(800), 1200)
  Mid:a = butterbp(aNoise, 800 + rnd(300), 600)
  Low:a = butterbp(aNoise, 200 + rnd(80), 150)

  // Crunchy overlay with fast modulation
  kCrunch:k = lfo:k(1, 120 + rnd(80))
  CrunchNoise:a = rand:a(0.12 * abs(kCrunch))
  aCrunch:a = butterbp(CrunchNoise, 3000, 2000)

  Step:a = (High * 0.6 + MidHigh * 0.7 + Mid * 0.8 + Low + aCrunch * 0.5) * Env * 0.35

  gReverb = gReverb + Step * 0.15

  aL:a, aR:a pan2 Step, iPan
  outs aL * 16, aR * 16
endin

instr 99
  aL:a, aR:a reverbsc gReverb, gReverb, 0.6, 6000
  outs (aL * 0.25) * 16, (aR * 0.25) * 16
  clear gReverb
endin
</CsInstruments>
<CsScore>
i 1  0 10
i 99 0 10.5
e
</CsScore>
</CsoundSynthesizer>
