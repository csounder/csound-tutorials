<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-pendulum-modern.csd: Pendulum
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gHit@global:i = ftgen(0, 0, 0, -1, "marmstk1.wav", 0, 0, 0)

gLastPan@global:k init 0
instr 1999  // the end
  event_i "e", 0, 16
endin

instr Marimba
  // Basic parameters
  Freq:i = cpsmidinn(p4)
  Vel:i = p5
  Pos:i = (0.7 + p5 * (0.85 - (0.7)) / 127)
  Hrd:i = (0.05 + p5 * (0.15 - (0.05)) / 127)
  iLpf:i = (Freq * 2 + p5 * (Freq * 9 - (Freq * 2)) / 127)
  iPan:i = limit:i(linlin:i(p4, 0, 1, 36, 84), 0, 1)
  Sine:i = ftgenonce(0, 0, 4096, 10, 1)
  Env:k = madsr(0.0001, 0.1, 1, 0.55)

  // Marimba model
  Mar:a = marimba(Vel, Freq, Hrd, Pos, gHit, 6, 0.1, Sine, 0.5, 0.0001, 0.0001)
  Guide:a = wguide1(Mar, Freq, Freq * 16, 0.95)

  // Noise component
  NEnv:k = expcurve(madsr(0.01, 0.4, 0, 0.4), 6)
  NVol:i = linlin:i(Vel, 0.01, 0.05)
  aNoise:a = wguide1(noise(NVol * NEnv, 0), Freq * 1.47, 20000, 0.6)
  Band1:a = butterbp(aNoise, Freq * 2.572, Freq / 2.94)
  Band2:a = butterbp(aNoise, Freq * 4.644, Freq * 1.47)
  Band3:a = butterbp(aNoise, Freq * 6.984, Freq / 2.09)
  Band4:a = butterbp(aNoise, Freq * 9.723, Freq)

  // Lowpass filter the mmix of marimba and noise
  Mix:a = Guide + butterhp((Band1 + Band2 + Band3 + Band4), Freq * 5)
  aLpf:a = butterlp(Mix * Env * 4, iLpf)

  // Audio output
  Left:a, Right:a pan2 aLpf, iPan
  OutVol:i = 0.5
  outs Left * OutVol, Right * OutVol
  chnmix(Left, "Left")
  chnmix(Right, "Right")
endin

instr Bell
  Sine:i = ftgenonce(0, 0, 32768, 10, 1)
  if (p3 < 3) then
  xtratim (3 - p3)
  endif

  Env:k = logcurve(line(1, 3, 0), 4) * 0.1
  ModDepth:i = 4
  Vol:i = 0.2
  Mod:a = oscil:a((Env * ModDepth), (cpsmidinn(72) * 3.5), Sine)
  aPhasor:a = phasor:a(cpsmidinn(72))
  aOut:a = table:a((aPhasor + Mod), Sine, 1, 0, 1)
  aOut *= Env * 0.1
  outs aOut * Vol, aOut * Vol
  chnset(aOut, "Long")
endin

instr Room
  // Get the audio
  Left:a = chnget:a("Left")
  Right:a = chnget:a("Right")
  Vol:i = 1
  Left *= Vol
  Right *= Vol

  // Reverb
  kFb:k init 0.4
  Cutoff:k init 4000
  OutL:a, OutR:a reverbsc Left, Right, kFb, Cutoff, sr, 1.3
  outs OutL, OutR
  chnclear("Left")
  chnclear("Right")
endin

instr Long
  aIn:a = chnget:a("Long")
  aIn *= 0.8
  InL:a, InR:a hilbert aIn

  // Reverb
  kFb:k init 0.98
  Cutoff:k init 6000
  OutL:a, OutR:a reverbsc InL, InR, kFb, Cutoff, sr, 1.1

  // Output
  outs OutL, OutR
  chnclear("Long")
endin

instr Play
  iNotes[] = fillarray(39, 43, 48, 50, 51, 55, 60, 62, 63, 67, 72, 74, 75, 79, 84)
  kTrig:k[] init 15
  kTrig[0] = metro(60 / 60)
  kTrig[1] = metro(60.2 / 60)
  kTrig[2] = metro(60.4 / 60)
  kTrig[3] = metro(60.6 / 60)
  kTrig[4] = metro(60.8 / 60)
  kTrig[5] = metro(61 / 60)
  kTrig[6] = metro(61.2 / 60)
  kTrig[7] = metro(61.4 / 60)
  kTrig[8] = metro(61.6 / 60)
  kTrig[9] = metro(61.8 / 60)
  kTrig[10] = metro(62 / 60)
  kTrig[11] = metro(62.2 / 60)
  kTrig[12] = metro(62.4 / 60)
  kTrig[13] = metro(62.6 / 60)
  kTrig[14] = metro(62.8 / 60)

  Counter:k = 0
  MasterCount:k init 0

  if (kTrig[0] == 1) then
  Vel:k = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[0], Vel)
  endif

  if (kTrig[1] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[1], Vel)
  endif

  if (kTrig[2] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[2], Vel)
  endif

  if (kTrig[3] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[3], Vel)
  endif

  if (kTrig[4] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[4], Vel)
  endif

  if (kTrig[5] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[5], Vel)
  endif

  if (kTrig[6] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[6], Vel)
  endif

  if (kTrig[7] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[7], Vel)
  endif

  if (kTrig[8] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[8], Vel)
  endif

  if (kTrig[9] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[9], Vel)
  endif

  if (kTrig[10] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[10], Vel)
  endif

  if (kTrig[11] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[11], Vel)
  endif

  if (kTrig[12] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[12], Vel)
  endif

  if (kTrig[13] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[13], Vel)
  endif

  if (kTrig[14] == 1) then
  Vel = random:k(0.5, 0.7)
  Counter += 1
  schedulek("Marimba", 0, 1, iNotes[14], Vel)
  endif

  if (Counter >= 6) then
  MasterCount += 1

  schedulek("Bell", 0, 3)
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 16  // stops after 16 seconds
// f0 z
i "Play" 0 360
i "Room" 0 365
i "Long" 0 380
</CsScore>
</CsoundSynthesizer>
