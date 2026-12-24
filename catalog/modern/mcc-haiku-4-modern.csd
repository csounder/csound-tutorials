<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-4-modern.csd: Haiku IV
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)
goctfn@global:i = ftgen(0, 0, 4096, -19, 1, 0.5, 270, 0.5)
gsendL@global:a, gsendR@global:a init 0
gnotes@global:i = ftgen(0, 0, 100, -17, 0, 8.00, 10, 8.03, 15, 8.04, 25, 8.05, 50, 8.07, 60, 8.08, 73, 8.09, 82, 8.11)
seed 0
alwayson "trigger_notes"
alwayson "reverb"
instr 1999  // the end
  event_i "e", 0, 30
endin

instr trigger_notes
  rate:k = rspline:k(0.05, 0.12, 0.05, 0.1)
  trig:k = metro(rate)
  gtrans@global:k = trandom(trig, -1, 1)
  gtrans = semitone(gtrans)
  dur:i = 15
  schedkwhen trig, 0, 0, "hboscil_note", rnd(2), dur
  schedkwhen trig, 0, 0, "hboscil_note", rnd(2), dur
  schedkwhen trig, 0, 0, "hboscil_note", rnd(2), dur
  schedkwhen trig, 0, 0, "hboscil_note", rnd(2), dur
endin

instr hboscil_note
  pch:i = table:i(int(rnd(100)), gnotes)
  cps:i = cpspch(pch) * i(gtrans) * semitone(rnd(0.5) - 0.25)
  amp:k = expseg:k(0.001, 0.02, 0.2, p3 - 0.01, 0.001)
  tonemoddep:k = jspline:k(0.01, 0.05, 0.2)
  tonemodrte:k = jspline:k(6, 0.1, 0.2)
  ktone:k = oscil:k(tonemoddep, tonemodrte, gsine)
  brite:k = rspline:k(-2, 3, 0.0002, 3)
  basfreq:i = cps
  octcnt:i = 2
  iphs:i = 0
  a1:a = hsboscil(amp, ktone, brite, basfreq, gsine, goctfn, octcnt, iphs)
  mod:a = oscil:a(1, basfreq * 3.47, gsine)
  arm:a = a1 * mod
  mix:k = expseg:k(0.001, 0.01, rnd(1), rnd(3) + 0.3, 0.001)
  a1 = ntrpol:a(a1, arm, mix)
  a1 = pareq(a1 / 10, 400, 15, 0.707)
  a1 = tone(a1, 500)
  panrte:k = jspline:k(5, 0.05, 0.1)
  pandep:k = jspline:k(0.9, 0.2, 0.4)
  kpan:k = oscil:k(pandep, panrte, gsine)
  a1, a2:a pan2 a1, kpan
  a1 = delay(a1, rnd(0.1))
  a2 = delay(a2, rnd(0.1))
  env:k = linsegr:k(1, 1, 0)
  a1 = a1 * env
  a2 = a2 * env
  outs a1, a2
  gsendL = gsendL + a1 / 6
  gsendR = gsendR + a2 / 6
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.95, 10000
  outs aL, aR
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
f 0 604800
</CsScore>
</CsoundSynthesizer>
