<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-5-modern.csd: Haiku V
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gsendL@global:a init 0
gsendR@global:a init 0
seed 0
alwayson "start_sequences"
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr start_sequences
  BaseRate:i = random:i(1, 2.5)
  event_i "i", "sound_instr", 0, 3600 * 24 * 7, BaseRate, 0.9, 0.03, 0.06, 7, 0.5, 1
  event_i "i", "sound_instr", 1 / (2 * BaseRate), 3600 * 24 * 7, BaseRate, 0.9, 0.03, 0.06, 7, 0.5, 1
  event_i "i", "sound_instr", 1 / (4 * BaseRate), 3600 * 24 * 7, BaseRate, 0.9, 0.03, 0.06, 7, 0.5, 1
  event_i "i", "sound_instr", 3 / (4 * BaseRate), 3600 * 24 * 7, BaseRate, 0.9, 0.03, 0.06, 7, 0.5, 1
  trig1:k = metro(BaseRate / 64)
  schedkwhennamed trig1, 0, 0, "sound_instr", 1 / BaseRate, 64 / BaseRate, BaseRate / 16, 0.996, 0.003, 0.01, 3, 0.7, 1
  schedkwhennamed trig1, 0, 0, "sound_instr", 2 / BaseRate, 64 / BaseRate, BaseRate / 16, 0.996, 0.003, 0.01, 4, 0.7, 1
  trig2:k = metro(BaseRate / 72)
  schedkwhennamed trig2, 0, 0, "sound_instr", 3 / BaseRate, 72 / BaseRate, BaseRate / 20, 0.996, 0.003, 0.01, 5, 0.7, 1
  schedkwhennamed trig2, 0, 0, "sound_instr", 4 / BaseRate, 72 / BaseRate, BaseRate / 20, 0.996, 0.003, 0.01, 6, 0.7, 1
endin

instr sound_instr
  trig:k = metro(p4)
  if trig=1 then
  reinit PULSE
  endif
PULSE:
  oct:i = random:i(7.3, 10.5)
  cps:i = cpsoct(oct)
  ptr:a = linseg:a(0, 1 / cps, 1)
  rireturn
  a1:a = tablei:a(ptr, gsine, 1)
  amp:k = rspline:k(0.2, 0.7, 0.1, 0.8)
  a1 = a1 * (amp^3)
  phsoct:k = rspline:k(6, 10, p6, p7)
  isep:i = random:i(0.5, 0.75)
  ksep:k = transeg:k(isep + 1, 0.02, -50, isep)
  feedback:k = rspline:k(0.85, 0.99, 0.01, 0.1)
  phs2:a = phaser2(a1, cpsoct(phsoct), 0.3, p8, p10, isep, p5)
  ChoRate:i = random:i(0.5, 2)
  DlyMod:a = oscili:a(0.0005, ChoRate, gsine)
  cho:a = vdelay3(phs2 + a1, (DlyMod + 0.0005 + 0.0001) * 1000, 100)
  phs2 = sum:a(phs2, cho)
  phs2 = butlp(phs2, 1000)
  env:k = linseg:k(1, p3 - 4, 1, 4, 0)
  kpan:k = rspline:k(0, 1, 0.1, 0.8)
  attrel:k = linsegr:k(1, 1, 0)
  a1, a2:a pan2 phs2 * env * p9 * attrel, kpan
  a1 = delay(a1, rnd(0.01) + 0.0001)
  a2 = delay(a2, rnd(0.01) + 0.0001)
  send:k = rspline:k(0.2, 0.7, 0.05, 0.1)
  send = send^2
  outs (a1 * (1 - send)) * 0.81, (a2 * (1 - send)) * 0.81
  gsendL = gsendL + (a1 * send)
  gsendR = gsendR + (a2 * send)
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.85, 5000
  outs aL * 0.81, aR * 0.81
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
