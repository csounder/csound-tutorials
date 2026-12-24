<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-8-modern.csd: Haiku VIII
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ggaps@global:i = ftgen(0, 0, 100, -17, 0, 32, 5, 2, 45, 1 / 2, 70, 1 / 8, 90, 2 / 9)
gdurs@global:i = ftgen(0, 0, 100, -17, 0, 0.4, 85, 4)
gwave@global:i = ftgen(0, 0, 131072, 10, 1, 0, 0, 0, 0.05)
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gsendL@global:a init 0
gsendR@global:a init 0
seed 0
event_i "i", "start_layers", 0, 0
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr start_layers
  event_i "i", "layer", 0, 3600 * 24 * 7
  event_i "i", "layer", 0, 3600 * 24 * 7
  event_i "i", "layer", 0, 3600 * 24 * 7
endin

instr layer
  ndx:k = randomh:k(0, 1, 1)
  gap:k = table:k(ndx, ggaps, 1)
  trig:k = metro(1 / gap)
  kpitch:k = randomh:k(0, 12, 0.1)
  amp:k = rspline:k(0, 0.1, 1, 2)
  kpan:k = rspline:k(0.1, 0.9, 0.1, 1)
  mul:k = rspline:k(0.1, 0.9, 0.1, 0.3)
  schedkwhen trig, 0, 0, "note", rnd(0.1), 0.01, int(kpitch) * 3, amp, kpan, mul
endin

instr note
  ratio:i = int(rnd(20)) + 1
  p3 = table:i(rnd(1), gdurs, 1)
  env:a = expseg:a(1, p3, 0.001)
  perc:a = expseg:a(5, 0.001, 1, 1, 1)
  prob:i = random:i(0, 1)
  if prob <= 0.1 then
  range:i = random:i(-8, 4)
  curve:i = random:i(-4, 4)
  bend:a = linseg:a(1, p3, semitone(range))
  perc = perc * bend
  endif
  mul:k = expon:k(abs(p7), p3, 0.0001)
  a1:a = gbuzz(p5 * env, cpsmidinn(p4) * ratio * perc, int(rnd(500)) + 1, rnd(12) + 1, mul, gwave)
  prob2:i = random:i(0, 1)
  if prob2 <= 0.2 && p3 > 1 then
  fshift:k = transeg:k(0, p3, -15, rnd(200) - 100)
  ar:a, ai:a hilbert a1
  asin:a = oscili:a(1, fshift, gsine, 0)
  acos:a = oscili:a(1, fshift, gsine, 0.25)
  mod1:a = ar * acos
  mod2:a = ai * asin
  a1 = ((mod1 - mod2) / 3) + a1
  endif
  a1 = butlp(a1, cpsoct(rnd(8) + 4))
  a1, a2:a pan2 a1, p6
  a1 = delay(a1, rnd(0.03) + 0.001)
  a2 = delay(a2, rnd(0.03) + 0.001)
  outs a1 * 2.1, a2 * 2.1
  gsendL = gsendL + a1 * 0.3
  gsendR = gsendR + a2 * 0.3
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.75, 10000
  outs aL * 2.1, aR * 2.1
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
