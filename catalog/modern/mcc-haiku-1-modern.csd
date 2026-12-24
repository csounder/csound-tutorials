<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-1-modern.csd: Haiku I
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
gcos@global:i = ftgen(0, 0, 131072, 11, 1)
gsendL@global:a, gsendR@global:a init 0

event_i "i", "start_long_notes", 0, 0
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr start_long_notes
  event_i "i", "trombone", 0, 60 * 60 * 24 * 7
  event_i "i", "trombone", 1, 60 * 60 * 24 * 7
  event_i "i", "trombone", 2, 60 * 60 * 24 * 7
  event_i "i", "trombone", 3, 60 * 60 * 24 * 7
  event_i "i", "trombone", 4, 60 * 60 * 24 * 7
  event_i "i", "trombone", 5, 60 * 60 * 24 * 7
endin

instr trombone
  inote:i = random:i(54, 66)
  knote:k init int(inote)
  trig:k = metro(0.015)
  if trig == 1 then
  reinit retrig
  endif
retrig:
  note1:i = i(knote)
  note2:i = random:i(54, 66)
  note2 = int(note2)
  notemid:i = note1 + ((note2 - note1) / 2)
  dur:i = random:i(22.5, 27.5)
  curve:i = 2
  timout 0, dur, skip
  knote = transeg:k(note1, dur / 2, curve, notemid, dur / 2, -curve, note2)
skip:
  rireturn
  env:k = linseg:k(0, 25, 0.05, p3 - 50, 0.05, 25, 0)
  dtn:k = jspline:k(0.05, 0.4, 0.8)
  mul:k = rspline:k(0.3, 0.82, 0.04, 0.2)
  amp:k = rspline:k(0.02, 3, 0.05, 0.1)
  a1:a = gbuzz(env * amp, cpsmidinn(knote) * semitone(dtn), 75, 1, mul^1.75, gcos)
  kpan:k = rspline:k(0, 1, 0.1, 1)
  a1, a2:a pan2 a1, kpan
  outs a1, a2
  gsendL = gsendL + a1
  gsendR = gsendR + a2
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.85, 10000
  outs aL, aR
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
f 0 604800
</CsScore>
</CsoundSynthesizer>
