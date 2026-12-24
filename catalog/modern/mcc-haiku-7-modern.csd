<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-7-modern.csd: Haiku VII
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gampscl@global:i = ftgen(0, 0, 20000, -16, 1, 20, 0, 1, 19980, -30, 0.1)
gwave@global:i = ftgen(0, 0, 4097, 9, 3, 1, 0, 10, 1 / 10, 0, 18, 1 / 14, 0, 26, 1 / 18, 0, 34, 1 / 22, 0, 42, 1 / 26, 0, 50, 1 / 30, 0, 58, 1 / 34, 0)
gcos@global:i = ftgen(0, 0, 131072, 11, 1)
gseq@global:i = ftgen(0, 0, 12, -2, 3 / 2, 2, 3, 1, 1, 3 / 2, 1 / 2, 3 / 4, 5 / 2, 2 / 3, 2, 1)
gsendL@global:a init 0
gsendR@global:a init 0
seed 0
alwayson "trigger_sequence"
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr trigger_sequence
  trig:k = metro(0.2)
  schedkwhennamed trig, 0, 0, "trigger_notes", 0, 30
  crossfade:k = rspline:k(0, 1, 0.01, 0.1)
  gcrossfade@global:k = crossfade^3
endin

instr trigger_notes
  time_unit:i = random:i(2, 10)
  istart:i = random:i(0, 6)
  loop:i = random:i(6, 13)
  trig_out:k = seqtime(int(time_unit), int(istart), int(loop), 0, gseq)
  dur:i = random:i(8, 15)
  note:i = random:i(0, 48)
  note = (int(note)) + 36
  SemiDrop:k = line:k(rnd(2), p3, -rnd(2))
  cps:k = cpsmidinn(note + int(SemiDrop))
  ipan:i = random:i(0, 1)
  send:i = random:i(0.05, 0.2)
  flam:k = random:k(0, 0.02)
  amp:k = rspline:k(0.008, 0.4, 0.05, 0.2)
  offset:i = random:i(-0.2, 0.2)
  attlim:k = rspline:k(0, 1, 0.01, 0.1)
  schedkwhennamed trig_out, 0, 0, "long_bell", flam, dur, cps * semitone(offset), ipan, send, amp
  event_i "i", "gbuzz_long_note", 0, 30, cpsmidinn(note + 19)
endin

instr long_bell
  cps:a = transeg:a(1, p3, 3, 0.95)
  attrnd:i = random:i(0, 1)
  att:i = (attrnd > (p8^1.5) ? 0.002 : p3 / 2)
  env:a = expsega(0.001, att, 1, p3 - 0.2 - att, 0.002, 0.2, 0.001)
  perc:a = expseg:a(10000, 0.003, p4, 1, p4)
  ampscl:i = table:i(p4, gampscl)
  jit:i = random:i(0.5, 1)
  a1:a = oscili:a(p7 * env * ampscl * jit * (1 - gcrossfade), (cps * perc) / 2, gwave)
  a2:a = oscili:a(p7 * env * ampscl * jit * (1 - gcrossfade), (cps * perc * semitone(rnd(0.02))) / 2, gwave)
  dlt:a = rspline:a(1, 5, 0.4, 0.8)
  cho:a = vdelay(a1, dlt, 40)
  a1 = a1 - cho
  cho = vdelay(a2, dlt, 40)
  a2 = a2 - cho
  icf:i = random:i(0, 1.75)
  icf = p4 + (p4 * (icf^3))
  cfenv:k = expseg:k(icf, 0.3, icf, p3 - 0.3, 20)
  a1 = butlp(a1, cfenv)
  a2 = butlp(a2, cfenv)
  a1 = butlp(a1, cfenv)
  a2 = butlp(a2, cfenv)
  outs a1 * 1.3, a2 * 1.3
  gsendL = gsendL + (a1 * p6)
  gsendR = gsendR + (a2 * p6)
endin

instr gbuzz_long_note
  env:k = expseg:k(0.001, 3, 1, p3 - 3, 0.001)
  mul:k = rspline:k(0.01, 0.1, 0.1, 1)
  NseDep:k = rspline:k(0, 1, 0.2, 0.4)
  Nse:k = jspline:k(NseDep, 50, 100)
  agbuzz:a = gbuzz(gcrossfade / 80, p4 / 2 * semitone(Nse), 5, 1, mul * env, gcos)
  a1:a = delay(agbuzz, rnd(0.08) + 0.001)
  a2:a = delay(agbuzz, rnd(0.08) + 0.001)
  gsendL = gsendL + (a1 * env)
  gsendR = gsendR + (a2 * env)
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.95, 10000
  outs aL * 1.3, aR * 1.3
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
