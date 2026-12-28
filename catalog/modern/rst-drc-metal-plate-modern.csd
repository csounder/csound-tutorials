<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-metal-plate-modern.csd: Dr.C: A Bowed Metal Plate Goes out of Tune
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gSine@global:i = ftgen(0, 0, 4096, 10, 1)
gRvbL@global:a init 0
gRvbR@global:a init 0

instr 1
  DrcNote:i = p4
  DrcVel:i = 1 * p5 / 127
  iF:i = cpsmidinn(DrcNote)
  Amp:i = DrcVel
  // slow bow swell, fixed-time release
  Env:k = linsegr(0, 1.5, 1, 1, 0.8, 3, 0)
  // detune grows over ten seconds, plus a slow wobble
  Det:k = linseg(0, 10, 1)
  Wob:k = randi(0.0015, 0.6)
  a1:a = oscili(0.5, iF * (1 + Wob))
  a2:a = oscili(0.35, iF * 2.32 * (1 + Det * 0.004 + Wob))
  a3:a = oscili(0.25, iF * 3.67 * (1 + Det * 0.009 - Wob))
  a4:a = oscili(0.18, iF * 4.98 * (1 + Det * 0.015 + Wob))
  a5:a = oscili(0.12, iF * 6.41 * (1 - Det * 0.02))
  // bow friction noise around the second mode
  aN:a = butterbp(rand(0.6), iF * 2.32, iF * 0.3) * 0.15
  Sig:a = (a1 + a2 + a3 + a4 + a5 + aN) * Env * Amp * 0.5
  Sig = dcblock2(Sig)
  gRvbL += Sig * 0.5
  gRvbR += Sig * 0.5
  outs Sig * 0.75, Sig * 0.75
endin

instr 99
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.9, 9000
  outs (aL * 0.35) * 0.75, (aR * 0.35) * 0.75
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 99 0 20

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
