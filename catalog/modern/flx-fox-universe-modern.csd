<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-fox-universe-modern.csd: The Fox Universe
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

opcode Chan, S, Si
  Sname:S, id:i xin
  Sout:S = sprintf("%s_%d", Sname, id)
  xout Sout
endop

gSample@global:i = ftgen(0, 0, 0, -1, "fox.wav", 0, 0, 1)
gSinc@global:i = ftgen(0, 0, 1024, 20, 9, 1)
g_ID@global:i = 1

instr Quick
  id:i = g_ID
  g_ID += 1
  iStart:i = 0.2
  chnset(1 / 100, Chan("PointerSpeed", id))
  chnset(linseg:k(10, p3, 1), Chan("GrainDur", id))
  chnset(randomi:k(15, 20, 1 / 3, 3), Chan("Density", id))
  chnset(linseg:k(7000, p3 / 2, 6000), Chan("Transpos", id))
  chnset(600, Chan("TransposRndDev", id))
  chnset(linseg:k(-10, p3 - 3, -10, 3, -30), Chan("Volume", id))
  chnset(randomi:k(0.2, 0.8, 1, 3), Chan("Pan", id))
  chnset(0.2, Chan("PanRndDev", id))
  schedule("Granulator", 0, p3, id, iStart)
  schedule("Output", 0, p3, id, 0)
endin

instr Brown
  id:i = g_ID
  g_ID += 1
  iStart:i = 0.42
  chnset(1 / 100, Chan("PointerSpeed", id))
  chnset(50, Chan("GrainDur", id))
  chnset(50, Chan("Density", id))
  chnset(100, Chan("TransposRndDev", id))
  chnset(linseg:k(-50, 3, -10, 12, -10, 3, -50), Chan("Volume", id))
  chnset(0.5, Chan("Pan", id))
  schedule("Granulator", 0, p3, id, iStart)
  schedule("Output", 0, p3 + 3, id, 0.3)
endin

instr F
  id:i = g_ID
  g_ID += 1
  iStart:i = 0.68
  chnset(50, Chan("GrainDur", id))
  chnset(40, Chan("Density", id))
  chnset(100, Chan("TransposRndDev", id))
  chnset(linseg:k(-30, 3, -10, p3 - 6, -10, 3, -30) + randomi:k(-10, 10, 1 / 3), Chan("Volume", id))
  chnset(0.5, Chan("Pan", id))
  chnset(0.5, Chan("PanRndDev", id))
  schedule("Granulator", 0, p3, id, iStart)
  schedule("Output", 0, p3 + 3, id, 0.9)
endin

instr Ox
  id:i = g_ID
  g_ID += 1
  iStart:i = 0.72
  chnset(1 / 100, Chan("PointerSpeed", id))
  chnset(50, Chan("GrainDur", id))
  chnset(40, Chan("Density", id))
  chnset(-2000, Chan("Transpos", id))
  chnset(linseg:k(-20, 3, -10, p3 - 6, -10, 3, -30) + randomi:k(-10, 0, 1 / 3), Chan("Volume", id))
  chnset(randomi:k(0.2, 0.8, 1 / 5, 2, 0.8), Chan("Pan", id))
  schedule("Granulator", 0, p3, id, iStart)
  schedule("Output", 0, p3 + 3, id, 0.9)
endin

instr Jum
  id:i = g_ID
  g_ID += 1
  iStart:i = 1.3
  chnset(0.01, Chan("PointerRndDev", id))
  chnset(50, Chan("GrainDur", id))
  chnset(40, Chan("Density", id))
  chnset(transeg:k(p4, p3 / 3, 0, p4, p3 / 2, 5, 3 * p4), Chan("Transpos", id))
  chnset(linseg:k(0, 1, -10, p3 - 7, -10, 6, -50) + randomi:k(-10, 0, 1, 3), Chan("Volume", id))
  chnset(p5, Chan("Pan", id))
  schedule("Granulator", 0, p3, id, iStart)
  schedule("Output", 0, p3 + 3, id, 0.7)
  if p4 < 300 then
  schedule("Jum", 0, p3, p4 + 500, p5 + 0.3)
  endif
endin

instr Whole
  id:i = g_ID
  g_ID += 1
  iStart:i = 0
  chnset(1 / 2, Chan("PointerSpeed", id))
  chnset(5, Chan("GrainDur", id))
  chnset(20, Chan("Density", id))
  chnset(0.5, Chan("Pan", id))
  chnset(0.3, Chan("PanRndDev", id))
  schedule("Granulator", 0, p3, id, iStart)
  schedule("Output", 0, p3 + 1, id, 0)
endin

instr Granulator
  // get ID for resolving string channels
  id:i = p4
  // standard input parameter
  SndTab:i = gSample
  SampleLen:i = ftlen(SndTab) / sr
  iStart:i = p5
  PointerSpeed:k = chnget:k(Chan("PointerSpeed", id))
  GrainDur:k = chnget:k(Chan("GrainDur", id))
  Transpos:k = chnget:k(Chan("Transpos", id))
  Volume:k = chnget:k(Chan("Volume", id))
  Env:i = gSinc
  kPan:k = chnget:k(Chan("Pan", id))
  Density:k = chnget:k(Chan("Density", id))
  Distribution:i = 1
  // random deviations
  PointerRndDev:k = chnget:k(Chan("PointerRndDev", id))
  TransposRndDev:k = chnget:k(Chan("TransposRndDev", id))
  PanRndDev:k = chnget:k(Chan("PanRndDev", id))
  // perform
  kPhasor:k = phasor:k(PointerSpeed / SampleLen, iStart / SampleLen)
  Trig:k = metro(Density)
  if Trig == 1 then
  Pointer:k = kPhasor * SampleLen + rnd31:k(PointerRndDev, 0)
  Offset:k = random:k(0, Distribution / Density)
  Transpos = cent(Transpos + rnd31:k(TransposRndDev, 0))
  kPan = kPan + rnd31:k(PanRndDev, 0)
  schedulek("Grain", Offset, GrainDur / 1000, SndTab, SampleLen, Pointer, Transpos, Volume, Env, kPan, id)
  endif
endin

instr Grain
  // input parameters
  SndTab:i = p4
  SampleLen:i = p5
  iStart:i = p6
  Speed:i = p7
  Volume:i = p8
  EnvTab:i = p9
  iPan:i = p10
  id:i = p11
  // perform
  Env:a = poscil3:a(ampdb(Volume), 1 / p3, EnvTab)
  Sound:a = poscil3:a(Env, Speed / SampleLen, SndTab, iStart / SampleLen)
  aL:a, aR:a pan2 Sound, iPan
  // write audio to channels for id
  chnmix(aL, Chan("L", id))
  chnmix(aR, Chan("R", id))
endin

instr Output
  id:i = p4
  RvrbTim:i = p5
  L_dry:a = chnget:a(Chan("L", id))
  R_dry:a = chnget:a(Chan("R", id))
  L_wet:a, R_wet:a reverbsc L_dry, R_dry, RvrbTim, sr / 2
  outs (L_dry + L_wet) * 2.7, (R_dry + R_wet) * 2.7
  chnclear(Chan("L", id), Chan("R", id))
endin
</CsInstruments>
<CsScore>
i "Quick" 0  20
i "Brown" 10 20
i "F"     20 25
i "Ox"    30 15
</CsScore>
</CsoundSynthesizer>
