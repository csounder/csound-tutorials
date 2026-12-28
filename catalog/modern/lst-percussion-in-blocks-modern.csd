<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lst-percussion-in-blocks-modern.csd: Percussion in Blocks, in the Manner of Varèse
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Last Finds. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Shared acoustic palette. Modal membrane ratios adapted from the Physical Drum Kit.
seed 0

gLeft@global:a init 0
gRight@global:a init 0
gSendL@global:a init 0
gSendR@global:a init 0
gDensity@global:k init 1
gHard@global:k init 0.5
gTune@global:k init 1
gRoom@global:k init 1
gLevel@global:k init 1

// One first-principles damped mode: a force impulse drives a decaying sinusoid.
opcode ImpactMode(iHz:i, T60:i, Phase:i):a
  Decay:a = expseg:a(1, T60, 0.001, T60, 0.000001)
  aMode:a = oscili:a(Decay, iHz, -1, Phase)
  xout aMode
endop

// Instrument 10: material, force, pitch ratio, pan, hardness (0..1).
instr 10
  Kind:i = int(p4)
  Force:i = limit(p5, 0, 1)
  Tune:i = limit(p6 * i(gTune), 0.45, 2.2)
  iPan:i = limit(p7, 0, 1)
  Hard:i = limit(p8 + 0.8 * (i(gHard) - 0.5), 0, 1)
  aNoise:a = rand:a(1)
  ClickEnv:a = expseg:a(1, 0.003 + 0.009 * (1 - Hard), 0.001)
  Click:a = butterlp(aNoise * ClickEnv, 900 + 9500 * Hard)
  if Kind == 0 || Kind == 8 then
  // Circular membrane: Bessel-ratio partials, with an off-centre strike.
  iF:i = (Kind == 0 ? 43 : 74) * Tune
  a0:a = ImpactMode(iF, (Kind == 0 ? 0.94 : 0.53), 0)
  a1:a = ImpactMode(iF * 1.593, 0.34, 0)
  a2:a = ImpactMode(iF * 2.136, 0.23, 0)
  a3:a = ImpactMode(iF * 2.295, 0.19, 0)
  a4:a = ImpactMode(iF * 2.653, 0.15, 0)
  Sig:a = 0.68 * a0 + 0.31 * a1 + 0.14 * a2 + 0.1 * a3 + 0.09 * a4 + (Kind == 0 ? 0.11 : 0.28) * Click
  elseif Kind == 1 then
  // Inharmonic struck steel, with a close pair that beats after the strike.
  iF = 410 * Tune
  a0 = ImpactMode(iF, 0.32, 0)
  a1 = ImpactMode(iF * 2.71, 0.58, 0)
  a2 = ImpactMode(iF * 2.76, 0.49, 0)
  a3 = ImpactMode(iF * 4.08, 0.26, 0)
  a4 = ImpactMode(iF * 6.42, 0.17, 0)
  Sig = 0.28 * a0 + 0.21 * a1 + 0.19 * a2 + Hard * (0.16 * a3 + 0.13 * a4) + 0.24 * Click
  elseif Kind == 2 then
  // Tam-tam plate: split low modes plus harder-strike bloom at high modes.
  iF = 103 * Tune
  a0 = ImpactMode(iF, 2.35, 0)
  a1 = ImpactMode(iF * 1.41, 1.9, 0)
  a2 = ImpactMode(iF * 2.31, 1.6, 0)
  a3 = ImpactMode(iF * 3.79, 1.28, 0)
  a4 = ImpactMode(iF * 5.18, 1.01, 0)
  a5:a = ImpactMode(iF * 5.31, 0.92, 0)
  a6:a = ImpactMode(iF * 8.45, 0.7, 0)
  Bloom:a = linseg:a(0.15, 0.05, 0.5, 0.14, 1, 0.9, 0.35)
  Sig = 0.23 * a0 + 0.17 * a1 + 0.21 * a2 + 0.13 * a3 + Bloom * (0.23 * a4 + 0.19 * a5 + 0.18 * Hard * a6) + 0.19 * Click
  elseif Kind == 3 then
  // Guiro: accelerating contacts excite two hollow shell resonances.
  Rate:k = linseg:k(17 * Tune, p3 * 0.65, 75 * Tune, p3 * 0.35, 31 * Tune)
  Phase:a = phasor:a(Rate)
  Teeth:a = limit:a((1 - Phase * 12), 0, 1)
  aR1:a = reson(aNoise * Teeth, 720 * Tune, 135, 1)
  aR2:a = reson(aNoise * Teeth, 1740 * Tune, 350, 1)
  Sig = 0.9 * aR1 + 0.7 * aR2 + 0.3 * aNoise * Teeth
  elseif Kind == 4 then
  // Maraca: irregular seed collisions excite a bright shell.
  Grains:a = dust2:a(1, 440 * Tune)
  aR1 = reson(Grains, 2730 * Tune, 970, 1)
  aR2 = reson(Grains, 5200 * Tune, 1800, 1)
  Shake:a = linseg:a(0, p3 * 0.18, 1, p3 * 0.52, 0.7, p3 * 0.3, 0)
  Sig = Shake * (1.7 * aR1 + 1.4 * aR2 + 0.27 * Grains)
  elseif Kind == 5 || Kind == 12 then
  // Bossed gong: stable pitched center, beating pairs and an upper bloom.
  iF = (Kind == 5 ? 116 : 207) * Tune
  a0 = ImpactMode(iF, 3.2, 0)
  a1 = ImpactMode(iF * 1.014, 2.65, 0)
  a2 = ImpactMode(iF * 1.51, 1.92, 0)
  a3 = ImpactMode(iF * 2.03, 2.4, 0)
  a4 = ImpactMode(iF * 2.055, 1.86, 0)
  a5 = ImpactMode(iF * 3.47, 1.44, 0)
  a6 = ImpactMode(iF * 5.72, 1.10, 0)
  Bloom = linseg:a(0.16, 0.11, 0.76, 0.23, 1, 0.75, 0.54)
  Sig = 0.41 * a0 + 0.25 * a1 + 0.15 * a2 + Bloom * (0.35 * a3 + 0.25 * a4 + 0.21 * a5 + 0.19 * Hard * a6) + 0.13 * Click
  elseif Kind == 6 then
  // Glass bell: bright, widely spaced modes lose energy at different rates.
  iF = 620 * Tune
  a0 = ImpactMode(iF, 1.45, 0)
  a1 = ImpactMode(iF * 1.51, 1.12, 0)
  a2 = ImpactMode(iF * 2.13, 0.76, 0)
  a3 = ImpactMode(iF * 2.58, 1.29, 0)
  a4 = ImpactMode(iF * 3.76, 0.54, 0)
  Sig = 0.32 * a0 + 0.24 * a1 + 0.22 * a2 + 0.17 * a3 + 0.14 * Hard * a4
  elseif Kind == 7 then
  // Sustained friction approximation: stick-slip excitation of a bowed plate.
  Rate = oscili:k(9, 0.69)
  Slip:a = phasor:a(120 * Tune + Rate)
  Friction:a = tanh(6 * sin(6.2831853 * Slip)) * 0.32 + aNoise * 0.65
  a0 = mode(Friction, 323 * Tune, 34)
  a1 = mode(Friction, 477 * Tune, 81)
  a2 = mode(Friction, 691 * Tune, 113)
  a3 = mode(Friction, 1169 * Tune, 141)
  Bow:a = linseg:a(0, p3 * 0.4, 1, p3 * 0.25, 0.8, p3 * 0.35, 0)
  Sig = Bow * tanh(0.045 * a0 + 0.053 * a1 + 0.041 * a2 + 0.028 * a3)
  elseif Kind == 9 then
  // Timpani: selected near-harmonic modes of an air-loaded kettle membrane.
  iF = 108 * Tune
  a0 = ImpactMode(iF, 1.22, 0)
  a1 = ImpactMode(iF * 1.50, 0.87, 0)
  a2 = ImpactMode(iF * 1.99, 0.66, 0)
  a3 = ImpactMode(iF * 2.47, 0.46, 0)
  a4 = ImpactMode(iF * 2.92, 0.35, 0)
  Sig = 0.53 * a0 + 0.30 * a1 + 0.22 * a2 + 0.16 * a3 + 0.10 * a4 + 0.15 * Click
  elseif Kind == 10 then
  // Slotted woodblock: short shell modes plus the air cavity.
  iF = 720 * Tune
  a0 = ImpactMode(iF, 0.135, 0)
  a1 = ImpactMode(iF * 1.68, 0.074, 0)
  a2 = ImpactMode(iF * 2.51, 0.054, 0)
  a3 = ImpactMode(iF * 3.88, 0.038, 0)
  Sig = 0.49 * a0 + 0.32 * a1 + 0.24 * a2 + 0.13 * a3 + 0.32 * Click
  elseif Kind == 11 then
  // Tuned wooden mallet bar: 1:4:10 plus a low air resonator.
  iF = 263 * Tune
  a0 = ImpactMode(iF, 0.95, 0)
  a1 = ImpactMode(iF * 1.009, 0.59, 0)
  a2 = ImpactMode(iF * 4, 0.22, 0)
  a3 = ImpactMode(iF * 9.98, 0.085, 0)
  Sig = 0.57 * a0 + 0.17 * a1 + (0.17 + 0.20 * Hard) * a2 + 0.25 * Hard * a3 + 0.09 * Click
  else
  Sig = 0
  endif

  Edge:a = linseg:a(0, 0.0012, 1, p3 - 0.0312, 1, 0.03, 0)
  Sig = tanh(Sig) * Force * Edge
  Left:a, Right:a pan2 Sig, iPan
  gLeft += Left
  gRight += Right
  gSendL += Left * (0.15 + 0.25 * (Kind == 2 || Kind >= 5 ? 1 : 0))
  gSendR += Right * (0.15 + 0.25 * (Kind == 2 || Kind >= 5 ? 1 : 0))
endin

instr 99
  // p4 = dry gain, p5 = space, p6 = feedback, p7 = output safety fade.
  WetL:a, WetR:a reverbsc gSendL, gSendR, p6, 7800
  End:a = linseg:a(1, p3 - p7, 1, p7, 0)
  Room:k = port(gRoom, 0.06, 1)
  Left:a = dcblock2(gLeft * p4 + WetL * p5 * Room)
  Right:a = dcblock2(gRight * p4 + WetR * p5 * Room)
  Level:k = port(gLevel, 0.04, 1)
  outs (0.88 * End * tanh(Left * Level)) * 2.2, (0.88 * End * tanh(Right * Level)) * 2.2
  clear gLeft, gRight, gSendL, gSendR
endin

// Shared event lengths, long enough for the modes to decay naturally.
gTimes@global:i = ftgen(0, 0, 16, -2, 1.2, 0.8, 2.9, 0.43, 0.27, 3.65, 1.8, 2.65, 0.85, 1.48, 0.25, 1.19, 3.65)

// Ionisation Blocks — four sections, rhythm cells, rotation and sectional weights.
gPalette@global:i = ftgen(0, 0, 32, -2, 0, 9, 10, 5, 8, 11, 0, 2, 10, 8, 11, 3, 9, 1, 12, 4, 0, 8, 9, 10, 5, 11, 1, 2, 12, 11, 9, 10, 5, 0, 11, 4)
gCells@global:i = ftgen(0, 0, 32, -2, 1, 0, 0, 0.56, 0, 0, 0.78, 0, 1, 0, 0.65, 0.45, 0, 1, 0, 0.6, 1, 0.43, 0.73, 0, 1, 0.64, 0.52, 0.79, 1, 0, 0, 0, 0.58, 0, 0, 0)

instr 1
  Age:k = timeinsts()
  Step:k init 0
  kCell:k init 0
  Rotate:k init 0
  Next:k init 0
  LastScene:k init -1
  Scene:k = (Age < 5.5 ? 0 : (Age < 11.5 ? 1 : (Age < 17.8 ? 2 : 3)))
  if Scene != LastScene then
  Step = 0
  kCell = Scene
  Rotate = 0
  Next = Age
  LastScene = Scene
  if Scene == 0 then
  event "i", 10, 0, 1.1, 0, 0.79, 0.91, 0.44, 0.42
  event "i", 10, 0.56, 3.65, 5, 0.82, 0.94, 0.62, 0.53
  elseif Scene == 2 then
  event "i", 10, 0, 3.65, 5, 0.72, 1.07, 0.83, 0.72
  event "i", 10, 0.38, 3.65, 12, 0.55, 0.92, 0.16, 0.59
  event "i", 10, 0, 2.9, 2, 0.75, 0.8, 0.45, 0.72
  elseif Scene == 3 then
  event "i", 10, 0, 3.65, 5, 0.71, 0.83, 0.55, 0.45
  endif
  endif

  if Age >= Next then
  if Step == 0 then
  kSwitch:k = random:k(0, 1)
  // Markov transition: retention, return to sectional anchor, or neighboring cell.
  if kSwitch >= 0.52 && kSwitch < 0.84 then
  kCell = Scene
  elseif kSwitch >= 0.84 then
  kCell = (kCell + 1) % 4
  endif
  if Scene == 1 || Scene == 2 then
  Pivot:k = random:k(0, 3)
  Rotate = int(Pivot)
  endif
  endif

  Accent:k = table:k(8 * kCell + ((Step + Rotate) % 8), gCells)
  if Accent > 0 then
  Choice:k = random:k(0, 8)
  Kind:k = table:k(Scene * 8 + int(Choice), gPalette)
  kPan:k = random:k(0.15, 0.85)
  kPitch:k = random:k(0.77, 1.25)
  Force:k = (0.43 + 0.12 * Scene) * Accent
  if Scene == 3 then
  Force = Accent * max(0.16, 0.48 - 0.065 * (Age - 17.8))
  endif
  Dur:k = table:k(Kind, gTimes)
  event "i", 10, 0, Dur, Kind, Force, kPitch, kPan, 0.39 + 0.15 * Scene
  if Scene == 2 && Accent >= 0.73 then
  event "i", 10, 0.023, 0.83, 0, Force * 0.69, 0.85, 0.45, 0.78
  event "i", 10, 0.048, 0.83, 8, Force * 0.64, 1.21, 1 - kPan, 0.82
  endif
  endif
  Step = (Step + 1) % 8
  Grid:k = (Scene == 0 ? 0.32 : (Scene == 1 ? 0.18 : (Scene == 2 ? 0.107 : 0.41)))
  Next += Grid / max(0.25, gDensity)
  endif
endin

instr 30            // the controls of the whole ensemble
  Density:k init 1  // Density, 0.35 to 1.6
  Hard:k init 0.5   // Hardness, 0 to 1
  Tune:k init 1     // Tune, 0.7 to 1.4
  Room:k init 1     // Room, 0 to 1.5
  Level:k init 0.8  // Level, 0 to 1.25
  gDensity = port(Density, 0.06, 1)
  gHard = port(Hard, 0.03, 0.5)
  gTune = port(Tune, 0.04, 1)
  gRoom = Room
  gLevel = Level
endin
</CsInstruments>
<CsScore>
i 30 0 26
i 1  0 22 1    .74 .62 1
i 99 0 26 1.02 .74 .85 1.5
e
</CsScore>
</CsoundSynthesizer>
