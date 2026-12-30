<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-smith-nonlinear-daylight-modern.csd: Nonlinear Daylight
// Emory Smith. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// sr = 44100
// ksmps = 256

gsigL@global:a init 0
gsigR@global:a init 0

gRoomSize@global:k init 0.98
gHFDamp@global:k init 0.3
gmix@global:k init 0.6

gModRoomSize@global:k = random:k(0.9, 1.0)
gModHFDamp@global:k = random:k(0.25, 0.35)

instr 100
  seed 0
  gkeyoffset@global:k = random:k(-8, 2)
  gtempo@global:k = random:k(40, 65)
endin

instr 1
  tick:k = metro(gtempo / 60)
  chance:k = random:k(0, 1)
  noterand:k = random:k(0, 26)
  if (tick == 1 && chance < 0.65) then
  if (noterand < 4) then
  note:k = 48
  elseif (noterand < 6) then
  note = 50
  elseif (noterand < 12) then
  note = 52
  elseif (noterand < 14) then
  note = 53
  elseif (noterand < 18) then
  note = 55
  elseif (noterand < 23) then
  note = 57
  else
  note = 59
  endif
  note = note + gkeyoffset
  ratiorand:k = random:k(0, 36)
  if (ratiorand < 12) then
  ratio:k = 0
  elseif (ratiorand < 18) then
  ratio = 1
  elseif (ratiorand < 24) then
  ratio = 2
  elseif (ratiorand < 28) then
  ratio = 3
  elseif (ratiorand < 31) then
  ratio = 4
  elseif (ratiorand < 33) then
  ratio = 5
  elseif (ratiorand < 34) then
  ratio = 6
  elseif (ratiorand < 35) then
  ratio = 7
  else
  ratio = 8
  endif
  indexrand:k = random:k(0, 36)
  if (indexrand < 3) then
  index:k = 0
  elseif (indexrand < 9) then
  index = 1
  elseif (indexrand < 18) then
  index = 2
  elseif (indexrand < 27) then
  index = 3
  else
  index = 4
  endif
  schedkwhen 1, 0, 0, 2, 0, 10, note, ratio, index
  endif
endin

instr 2
  midi:i = p4
  ratio:i = p5
  index:i = p6
  freq:i = cpsmidinn(midi)
  amp:i = 0.3
  vibfreq:k = 0.3
  vibdepth:k = 11 / 1200
  vib:k = oscil:k(vibdepth, vibfreq)
  modfreq:k = freq * (1 + vib)
  att:i = 1.5
  dec:i = 0.5
  sus:i = 0.5
  rel:i = 5
  env:k = adsr:k(att, dec, sus, rel)
  FMatt:i = random:i(0, 2.5)
  FMdec:i = random:i(0, 2.5)
  FMsus:i = random:i(0, 0.681)
  FMrel:i = random:i(0, 2.5)
  FMenv:k = adsr:k(FMatt, FMdec, FMsus, FMrel)
  mod:a = oscili:a(modfreq * index * FMenv, modfreq * ratio)
  car:a = oscili:a(amp * env, modfreq + mod)
  phasorLFO:k = oscil:k(0.002, 0.05)
  phasorL:a = comb(car, 0.2 + phasorLFO, 0.005, 0.8)
  phasorR:a = comb(car, 0.2 - phasorLFO, 0.005, 0.8)
  mixPhasorL:a = car
  mixPhasorR:a = car
  flangerL:a = comb(mixPhasorL, 0.02, 0.005, 0.9)
  flangerR:a = comb(mixPhasorR, 0.02, 0.005, 0.9)
  mixFlangerL:a = 0.8 * mixPhasorL + 0.2 * flangerL
  mixFlangerR:a = 0.8 * mixPhasorR + 0.2 * flangerR
  chorusLFO:k = oscil:k(0.002, 0.1)
  chorusL:a = vdelay(mixFlangerL, 0.03 + chorusLFO, 0.05)
  chorusR:a = vdelay(mixFlangerR, 0.03 - chorusLFO, 0.05)
  mixChorusL:a = 0.8 * mixFlangerL + 0.2 * chorusL
  mixChorusR:a = 0.8 * mixFlangerR + 0.2 * chorusR
  gsigL = gsigL + mixChorusL
  gsigR = gsigR + mixChorusR
endin

gsigL init 0
gsigR init 0
gRoomSize init 0.98
gHFDamp init 0.3
gmix init 1.0
gLFO1freq@global:k init 0.03
gLFO2freq@global:k init 0.15

LFO1:k = oscil:k(0.02, 0.03)
LFO2:k = oscil:k(0.05, 0.15)

instr 3
  LFO1:k = oscil:k(0.02, gLFO1freq)
  LFO2:k = oscil:k(0.05, gLFO2freq)
  ModRoomSize:k = gRoomSize + LFO1 * 0.05
  ModHFDamp:k = gHFDamp + LFO2 * 0.1
  PreDelayL:k = oscil:k(0.01, 0.15)
  PreDelayR:k = oscil:k(0.01, 0.17)
  delayedL:a = vdelay(gsigL, 0.05 + PreDelayL, 0.1)
  delayedR:a = vdelay(gsigR, 0.05 + PreDelayR, 0.1)
  combL:a = comb(delayedL, 0.2, 0.1, 0.7)
  combR:a = comb(delayedR, 0.2, 0.1, 0.7)
  rvbL:a, rvbR:a freeverb combL, combR, ModRoomSize, ModHFDamp
  outs (rvbL * 0.8) * 0.54, (rvbR * 0.8) * 0.54
  clear gsigL, gsigR
endin
</CsInstruments>
<CsScore>
i 100 0 1
i 1   0 120
i 3   0 120
</CsScore>
</CsoundSynthesizer>
