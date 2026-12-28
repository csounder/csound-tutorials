<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-dragonfly-modern.csd: Dr.C: Dragonfly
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
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Env:k = linsegr(0, 0.15, 1, 0.3, 0.8, 0.3, 0)
  // small pitch darting, only a faint tonal layer
  Dart:k = randomi:k(-0.1, 0.1, 4)
  // irregular wing rate with bursts and stutters
  Rate:k = 28 + randomi:k(-10, 14, 7)
  Wing:k = oscili:k(1, Rate, gSine)
  // hard gate: wing beats with random depth, broken by dropouts
  Gate:k = limit:k((Wing - 0.2) * 4, 0, 1)
  Drop:k = limit:k(randomi:k(-0.5, 1.5, 11) * 4, 0, 1)
  kFl:k = 0.03 + 0.97 * Gate * Drop
  Saw:a = vco2(1, Freq * (1 + Dart))
  Body:a = butterlp(Saw, Freq * 1.5) * 0.08
  // wandering bandpassed noise for wing air and rattle
  Band:k = 3500 + randomi:k(-1800, 3000, 5)
  Air:a = butterbp(rand(1), Band, Band * 0.7) * 2.2
  Sig:a = tanh((Body + Air) * kFl * Env) * Amp * 1.5
  // slow orbit: left-right sweep and near-far distance
  Orbit:k = oscili:k(1, 0.22 + randomi:k(0, 0.12, 0.3), gSine)
  kPan:k = 0.5 + 0.45 * Orbit
  Dist:k = 0.5 + 0.5 * oscili:k(1, 0.15, gSine, 0.25)
  Dry:a = Sig * (0.35 + 0.65 * Dist)
  aL:a = Dry * sqrt(1 - kPan)
  aR:a = Dry * sqrt(kPan)
  gRvbL += Sig * (1 - Dist) * 0.6 * sqrt(1 - kPan)
  gRvbR += Sig * (1 - Dist) * 0.6 * sqrt(kPan)
  outs aL * 2.8, aR * 2.8
endin

instr 2
  Freq:i = cpsmidinn(p4)
  Amp:i = p5
  Env:k = linsegr(0, 0.04, 1, 0.1, 0.7, 0.2, 0)
  // vibrato plus a faint wing tremolo make the singing voice
  Vib:k = oscili:k(0.012, 5.5, gSine) + randomi:k(-0.004, 0.004, 9)
  Trem:k = 0.75 + 0.25 * oscili:k(1, 26, gSine)
  Sig:a = butterlp(vco2(1, Freq * (1 + Vib)), Freq * 3) * Env * Trem * Amp
  kPan:k = 0.5 + 0.4 * oscili:k(1, 0.18, gSine)
  gRvbL += Sig * 0.4
  gRvbR += Sig * 0.4
  outs (Sig * sqrt(1 - kPan)) * 2.8, (Sig * sqrt(kPan)) * 2.8
endin

instr 99
  WetL:a, WetR:a reverbsc gRvbL, gRvbR, 0.86, 9000
  outs (WetL * 0.4) * 2.8, (WetR * 0.4) * 2.8
  gRvbL = 0
  gRvbR = 0
endin
</CsInstruments>
<CsScore>
i 99 0 40
//  section 1:  one dragonfly
i 1 0.0     3.0 85  0.20
i 1 3.5     3.0 82  0.18
i 1 7.0     3.5 87  0.18
i 1 10.0    3.5 83  0.16
//section 2:   the swarm gathers
i 1       13.0 4.0 84    0.16
i 1       14.0 4.0 89    0.14
i 1       15.5 4.0 81    0.16
i 1       17.0 4.5 86    0.14
i 1       18.0 4.0 91    0.12
i 1       19.0 5.0 83    0.15
i 1       20.5 4.0 88    0.13
i 1       21.5 4.5 80    0.15
i 1       23.0 4.5 90    0.12
i 1       24.0 5.0 85    0.14
i 1       25.5 4.5 82    0.14
i 1       26.5 5.0 87    0.13
i 1       28.0 4.5 92    0.11
i 1       29.0 4.5 84    0.14
i 1       30.5 3.5 89    0.12
i 1       31.5 3.0 81    0.13
// section 3: dragonfly song, a two-voice canon
i 2 33.0 0.6 86 0.12
i 2 33.8 0.6 89 0.12
i 2 34.6 1.2 91 0.12
i 2 36.2 0.6 89 0.12
i 2 37.0 0.6 86 0.12
i 2 37.8 1.6 93 0.12
i 2 36.0 0.6 74 0.07
i 2 36.8 0.6 77 0.07
i 2 37.6 1.2 79 0.07
i 2 39.2 0.6 77 0.07
</CsScore>
</CsoundSynthesizer>
