<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-organ-choir-modern.csd: Dr.C: Organ Becomes Choir
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

// Additive Organ-Choir
// ORGAN: 9 drawbar harmonics (16', 5-1/3', 8', 4', 2-2/3', 2', 1-3/5', 1-1/3', 1')
// CHOIR: detuned saws through vowel formant filters (a e i o u) + breath
// MORPH: equal-power crossfade organ <-> choir
gSine@global:i = ftgen(1, 0, 16384, 10, 1)
// vowel formant tables (a e i o u), padded to 8 points for tablei
giF1@global:i = ftgen(2, 0, 8, -2, 800, 400, 350, 450, 325, 325, 325, 325)
giF2@global:i = ftgen(3, 0, 8, -2, 1150, 1600, 1700, 800, 700, 700, 700, 700)
giF3@global:i = ftgen(4, 0, 8, -2, 2900, 2700, 2700, 2830, 2530, 2530, 2530, 2530)
// per-vowel loudness trim so every vowel sits at a similar level
giFg@global:i = ftgen(5, 0, 8, -2, 4.8, 2.8, 2.8, 2.1, 2.4, 2.4, 2.4, 2.4)

gDryL@global:a init 0
gDryR@global:a init 0
gRvbL@global:a init 0
gRvbR@global:a init 0

// drawbar levels 0..1 (default: a warm 16'-8'-4'-2'-1' registration)
gDb1@global:k init 0.6
gDb2@global:k init 0.0
gDb3@global:k init 1.0
gDb4@global:k init 0.8
gDb5@global:k init 0.0
gDb6@global:k init 0.4
gDb7@global:k init 0.0
gDb8@global:k init 0.0
gDb9@global:k init 0.25

gMorph@global:k init 0    // 0 = organ, 1 = choir
gVowel@global:k init 0    // 0..4 = a e i o u
gVib@global:k init 0.4    // vibrato depth
gTrem@global:k init 0.3   // tremolo (rotary-style) depth
gClick@global:k init 0.3  // key click
gRvbSend@global:k init 0.5
gDecay@global:k init 0.88
gLevel@global:k init 0.5
gAttack@global:i = 0.04
gRelease@global:i = 0.6

// Demo automation for the score: organ -> choir -> vowel sweep -> back to organ
instr 90
  gMorph = linseg(0, 9, 0, 8, 1, 10, 1, 7, 0.1)
  gVowel = linseg(0, 17, 0, 4, 1, 4, 2, 4, 3, 4, 4, 1, 4)
  gVib = linseg(0.3, 9, 0.3, 8, 0.7, 17, 0.7)
endin

// Voice (p4 = Hz, p5 = amp)
instr 1
  Freq:i = p4
  Amp:i = p5

  Env:k = linsegr(0, gAttack, 1, gRelease, 0)

  // vibrato with a delayed onset, tremolo as a slow amplitude wobble
  VibEnv:k = linseg(0, 0.35, 0, 0.9, 1)
  Vib:k = 1 + VibEnv * gVib * 0.012 * poscil(1, 5.6)
  Trem:k = 1 - gTrem * 0.45 * (0.5 + 0.5 * poscil(1, 6.2))

  // ORGAN: nine drawbar partials (skip any above 0.45 * sr)
  iO1:i = (Freq * 0.5 < 0.45 * sr) ? 1 : 0
  iO2:i = (Freq * 1.5 < 0.45 * sr) ? 1 : 0
  iO3:i = (Freq * 1 < 0.45 * sr) ? 1 : 0
  iO4:i = (Freq * 2 < 0.45 * sr) ? 1 : 0
  iO5:i = (Freq * 3 < 0.45 * sr) ? 1 : 0
  iO6:i = (Freq * 4 < 0.45 * sr) ? 1 : 0
  iO7:i = (Freq * 5 < 0.45 * sr) ? 1 : 0
  iO8:i = (Freq * 6 < 0.45 * sr) ? 1 : 0
  iO9:i = (Freq * 8 < 0.45 * sr) ? 1 : 0

  Org:a = poscil(gDb1 * iO1, Freq * 0.5 * Vib, gSine)
  Org += poscil(gDb2 * iO2, Freq * 1.5 * Vib, gSine)
  Org += poscil(gDb3 * iO3, Freq * 1 * Vib, gSine)
  Org += poscil(gDb4 * iO4, Freq * 2 * Vib, gSine)
  Org += poscil(gDb5 * iO5, Freq * 3 * Vib, gSine)
  Org += poscil(gDb6 * iO6, Freq * 4 * Vib, gSine)
  Org += poscil(gDb7 * iO7, Freq * 5 * Vib, gSine)
  Org += poscil(gDb8 * iO8, Freq * 6 * Vib, gSine)
  Org += poscil(gDb9 * iO9, Freq * 8 * Vib, gSine)
  Org = Org * 0.11

  // key click: a short bright tick at note start
  ClickEnv:k = expseg(1, 0.018, 0.001, 1, 0.001)
  Click:a = poscil(ClickEnv * gClick * 0.25, min(Freq * 6, 9000), gSine)
  Org = Org + Click

  // CHOIR: detuned saws -> three vowel formants
  SawA:a = vco2(0.5, Freq * Vib * 1.0045, 0)
  SawB:a = vco2(0.5, Freq * Vib / 1.0045, 0)
  SawC:a = vco2(0.4, Freq * Vib, 0)
  Src:a = (SawA + SawB + SawC) * 0.4

  kV:k = limit(gVowel, 0, 4)
  kF1:k = tablei(kV, giF1)
  kF2:k = tablei(kV, giF2)
  kF3:k = tablei(kV, giF3)
  kFg:k = tablei(kV, giFg)

  Fm1:a = reson(Src, kF1, 90, 1)
  Fm2:a = reson(Src, kF2, 110, 1) * 0.5
  Fm3:a = reson(Src, kF3, 140, 1) * 0.25

  Breath:a = butterbp(rand(0.5), kF2, kF2 * 0.5) * 0.06
  Choir:a = ((Fm1 + Fm2 + Fm3) * 0.5 + Breath) * kFg

  // morph (equal power), tremolo, envelope
  kMo:k = cos(gMorph * 1.5707963)
  kCh:k = sin(gMorph * 1.5707963)
  Body:a = (Org * kMo + Choir * kCh) * Trem * Env * Amp

  // gentle stereo width: opposite micro-delays on the two channels
  aL:a = Body
  aR:a = vdelayx(Body, 0.0009 + 0.0004 * poscil(1, 0.31), 0.01, 4)
  gDryL += aL
  gDryR += aR
  gRvbL += aL * gRvbSend
  gRvbR += aR * gRvbSend
endin

// Master: reverb + soft clip
instr 99
  RvL:a, RvR:a reverbsc gRvbL, gRvbR, gDecay, 7000
  OutL:a = tanh((gDryL + RvL * 0.7) * gLevel * 4.5)
  OutR:a = tanh((gDryR + RvR * 0.7) * gLevel * 4.5)
  outs OutL, OutR
  clear gDryL, gDryR, gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 99 0 36
i 90 0 36

// Dm9 (organ) -> Bbmaj7 (morphing to choir) -> A7sus/G (choir vowels) -> release
i 1 0   11 146.83 0.25
i 1 0   11 220.00 0.20
i 1 0   11 349.23 0.18
i 1 0   11 440.00 0.15
i 1 0.1 11 523.25 0.12

i 1 10 12 116.54 0.25
i 1 10 12 233.08 0.20
i 1 10 12 293.66 0.18
i 1 10 12 349.23 0.16
i 1 10 12 440.00 0.14

i 1 21 14 110.00 0.25
i 1 21 14 196.00 0.20
i 1 21 14 261.63 0.18
i 1 21 14 329.63 0.16
i 1 21 14 392.00 0.14
e
</CsScore>
</CsoundSynthesizer>
