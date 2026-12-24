<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-9-modern.csd: Haiku IX
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsendL@global:a init 0
gsendR@global:a init 0
gwave@global:i = ftgen(0, 0, 128, 10, 1, 1 / 4, 1 / 16, 1 / 64)
gampscl1@global:i = ftgen(0, 0, 20000, -16, 1, 20, 0, 1, 19980, -20, 0.01)
seed 0
alwayson "trigger_arpeggio"
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr trigger_arpeggio
  rate:k = randomh:k(0.0005, 0.2, 0.04)
  trig:k = metro(rate)
  schedkwhennamed trig, 0, 0, "arpeggio", 0, 25
endin

instr arpeggio
  bas:i = random:i(0, 24)
  bas = cpsmidinn((int(bas) * 3) + 24)
  rate:k = rspline:k(0.1, 3, 0.3, 0.7)
  trig:k = metro(rate)
  harm1:k = rspline:k(1, 14, 0.4, 0.8)
  harm2:k = random:k(-3, 3)
  harm:k = mirror:k(harm1 + harm2, 1, 23)
  amp:k = rspline:k(0, 0.05, 0.1, 0.2)
  schedkwhen trig, 0, 0, "note", 0, 4, bas * int(harm), amp
endin

instr note
  env:a = linsegr:a(0, p3 / 2, 1, p3 / 2, 0, p3 / 2, 0)
  ampscl:i = table:i(p4, gampscl1)
  sig:a = oscili:a(p5 * env * ampscl, p4, gwave)
  dlt:a = rspline:a(0.01, 0.1, 0.2, 0.3)
  delsig:a = vdelay(sig, dlt * 1000, 0.1 * 1000)
  aL:a, aR:a pan2 sig + delsig, rnd(1)
  outs aL * 4.8, aR * 4.8
  gsendL = gsendL + aL
  gsendR = gsendR + aR
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.88, 10000
  outs aL * 4.8, aR * 4.8
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
