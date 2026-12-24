<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-6-modern.csd: Haiku VI
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsendL@global:a init 0
gsendR@global:a init 0
seed 0
alwayson "trigger_6_notes_and_plucks"
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr trigger_6_notes_and_plucks
  event_i "i", "guitar_string", 0, 60 * 60 * 24 * 7, 40
  event_i "i", "guitar_string", 0, 60 * 60 * 24 * 7, 45
  event_i "i", "guitar_string", 0, 60 * 60 * 24 * 7, 50
  event_i "i", "guitar_string", 0, 60 * 60 * 24 * 7, 55
  event_i "i", "guitar_string", 0, 60 * 60 * 24 * 7, 59
  event_i "i", "guitar_string", 0, 60 * 60 * 24 * 7, 64
  rate:k = rspline:k(0.005, 0.15, 0.1, 0.2)
  trig:k = metro(rate)
  if trig == 1 then
  reinit update
  endif
update:
  env:a = expseg:a(0.0001, 0.02, 1, 0.2, 0.0001, 1, 0.0001)
  apluck:a = pinkish(env)
  rireturn
  oct:k = randomi:k(5, 10, 2)
  gpluck@global:a = butlp(apluck, cpsoct(oct))
endin

instr guitar_string
  dlt:a = rspline:a(50, 250, 0.03, 0.06)
  apluck:a = vdelay3(gpluck, dlt, 500)
  dtn:a = jspline:a(15, 0.002, 0.02)
  string:a = wguide1(apluck, cpsmidinn(p4) * semitone(dtn), 5000, 0.9995)
  string = dcblock(string)
  kpan:k = rspline:k(0, 1, 0.1, 0.2)
  strL:a, strR:a pan2 string, kpan
  outs strL, strR
  gsendL = gsendL + (strL * 0.6)
  gsendR = gsendR + (strR * 0.6)
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.85, 10000
  outs aL, aR
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
