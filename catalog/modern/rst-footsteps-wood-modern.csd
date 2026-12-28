<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-footsteps-wood-modern.csd: Footsteps on Wood
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gReverb@global:a init 0

// Walking on wood floor/deck - hollow, resonant
instr 1
  StepRate:k = 2.2
  Trig:k = metro(StepRate)

  if Trig == 1 then
  iDelay:i = rnd(0.015)
  event "i", 2, iDelay, 0.3, 0.5
  endif
endin

// Single wood step
instr 2
  iPan:i = p4

  // Impact noise
  aNoise:a = rand:a(0.2)
  Env:k = expseg:k(0.0001, 0.003, 1, 0.05, 0.4, 0.247, 0.0001)

  // Wood resonance - pitched component
  ResonFreq:i = 180 + rnd(40)
  Resonance:a = oscili:a(0.18, ResonFreq)
  ResonEnv:k = expseg:k(0.0001, 0.005, 1, 0.1, 0.3, 0.195, 0.0001)
  Resonance = Resonance * ResonEnv

  // Filtered impact
  Impact:a = butterbp(aNoise, 1200 + rnd(400), 800)
  Low:a = butterbp(aNoise, 250, 150)

  // Wood creak
  Creak:a = butterbp(aNoise, 600 + rnd(200), 300)
  CreakEnv:k = linseg:k(0, 0.02, 0.15, 0.15, 0.1, 0.13, 0)
  Creak = Creak * CreakEnv

  Step:a = (Resonance + Impact * Env * 0.6 + Low * Env + Creak) * 0.4

  gReverb = gReverb + Step * 0.25

  aL:a, aR:a pan2 Step, iPan
  outs aL * 14, aR * 14
endin

instr 99
  aL:a, aR:a reverbsc gReverb, gReverb, 0.65, 5500
  outs (aL * 0.3) * 14, (aR * 0.3) * 14
  clear gReverb
endin
</CsInstruments>
<CsScore>
i 1  0 10
i 99 0 10.5
e
</CsScore>
</CsoundSynthesizer>
