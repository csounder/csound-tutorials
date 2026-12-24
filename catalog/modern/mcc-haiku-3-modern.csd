<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-3-modern.csd: Haiku III
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gImpulseWave@global:i = ftgen(0, 0, 4097, 10, 1, 1 / 2, 1 / 4, 1 / 8)
gmixL@global:a, gmixR@global:a, gsendL@global:a, gsendR@global:a init 0
seed 0
gtims@global:i = ftgen(0, 0, 128, -7, 1, 100, 0.1)
alwayson "start_sequences"
alwayson "spatialise"
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr start_sequences
  rate:k = rspline:k(0, 1, 0.1, 2)
  rate = scale(rate^2, 10, 0.3)
  trig:k = metro(rate)
  oct:k = rspline:k(4.3, 9.5, 0.1, 1)
  cps:k = cpsoct(oct)
  kpan:k = rspline:k(0.1, 4, 0.1, 1)
  amp:k = rspline:k(0.1, 1, 0.25, 2)
  wgoct1:k = rspline:k(6, 9, 0.05, 1)
  wgoct2:k = rspline:k(6, 9, 0.05, 1)
  schedkwhennamed trig, 0, 0, "wguide2_note", 0, 4, cps, wgoct1, wgoct2, amp, kpan
endin

instr wguide2_note
  env:a = expon:a(1, 10 / p4, 0.001)
  impulse:a = poscil:a(env - 0.001, p4, gImpulseWave)
  oct1:i = random:i(5, 11)
  oct2:i = random:i(5, 11)
  plk1:a = transeg:a(1 + rnd(0.2), 0.1, -15, 1)
  plk2:a = transeg:a(1 + rnd(0.2), 0.1, -15, 1)
  dmptim:i = random:i(0.1, 3)
  cutoff:k = expseg:k(20000, p3 - dmptim, 20000, dmptim, 200, 1, 200)
  wg2:a = wguide2(impulse, cpsoct(p5) * plk1, cpsoct(p6) * plk2, cutoff, cutoff, 0.27, 0.23)
  wg2 = dcblock2(wg2)
  rel:a = linseg:a(1, p3 - dmptim, 1, dmptim, 0)
  wg2 = wg2 * rel
  wg2 = wg2 / (rnd(4) + 3)
  aL:a, aR:a pan2 wg2, p8
  gsendL = gsendL + (aL * 0.05)
  gsendR = gsendR + (aR * 0.05)
  gmixL = gmixL + aL
  gmixR = gmixR + aR
endin

instr spatialise
  dlytim1:a = rspline:a(0.1, 5, 0.1, 0.4)
  dlytim2:a = rspline:a(0.1, 5, 0.1, 0.4)
  aL:a = vdelay(gmixL, dlytim1, 50)
  aR:a = vdelay(gmixR, dlytim2, 50)
  outs aL * 0.88, aR * 0.88
  gsendL = gsendL + (aL * 0.05)
  gsendR = gsendR + (aR * 0.05)
  clear gmixL, gmixR
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.95, 10000
  outs aL * 0.88, aR * 0.88
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
