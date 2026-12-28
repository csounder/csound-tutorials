<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-riser-modern.csd: Riser
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gReverb@global:a init 0

// Epic cinematic riser
instr 1
  Freq:k = expseg:k(80, p3, 3500)
  Env:k = linseg:k(0, p3 * 0.4, 0.18, p3 * 0.6, 0.3)

  // Main sweep
  aNoise:a = rand:a(Env)
  Rise:a = butterbp(aNoise, Freq, 800)

  // Low rumble
  Rumble:a = butterbp(aNoise, Freq * 0.3, 150)

  // High shimmer
  ShimFreq:k = expseg:k(4000, p3, 10000)
  Shimmer:a = butterbp(aNoise, ShimFreq, 3000)

  // Pitched element
  Osc1:a = oscili:a(Env * 0.3, Freq * 0.5)
  Osc2:a = oscili:a(Env * 0.2, Freq * 0.75)

  aOut:a = (Rise + Rumble * 0.7 + Shimmer * 0.6 + Osc1 + Osc2) * 0.4

  gReverb = gReverb + aOut * 0.35

  outs aOut * 6.5, aOut * 6.5
endin

instr 99
  aL:a, aR:a reverbsc gReverb, gReverb, 0.8, 8000
  outs (aL * 0.5) * 6.5, (aR * 0.5) * 6.5
  clear gReverb
endin
</CsInstruments>
<CsScore>
i 1  0 3.5
i 99 0 4
e
</CsScore>
</CsoundSynthesizer>
