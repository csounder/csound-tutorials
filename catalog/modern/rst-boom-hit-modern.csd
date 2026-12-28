<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-boom-hit-modern.csd: Boom
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gReverb@global:a init 0

// Deep boom hit
instr 1
  aNoise:a = rand:a(0.38)
  Env:k = expseg:k(0.0001, 0.005, 1, 0.08, 0.4, 0.3, 0.0001)

  // Very low frequencies
  VLow:a = butterbp(aNoise, 50, 40)
  Low:a = butterbp(aNoise, 120, 90)
  Mid:a = butterbp(aNoise, 400, 300)

  // Sub bass tone
  Sub:a = oscili:a(0.3, 45)
  SubEnv:k = expseg:k(0.0001, 0.008, 1, 0.15, 0.3, 0.22, 0.0001)
  Sub = Sub * SubEnv

  Boom:a = (VLow + Low * 0.8 + Mid * 0.4 + Sub) * Env * 0.4

  gReverb = gReverb + Boom * 0.35

  outs Boom * 7.5, Boom * 7.5
endin

instr 99
  aL:a, aR:a reverbsc gReverb, gReverb, 0.7, 4000
  outs (aL * 0.45) * 7.5, (aR * 0.45) * 7.5
  clear gReverb
endin
</CsInstruments>
<CsScore>
i 1  0 0.6
i 99 0 1.5
e
</CsScore>
</CsoundSynthesizer>
