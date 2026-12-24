<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-marbles-modern.csd: Marbles of Memory: Arpeggio
// Keyi Ding. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gdurs@global:i = ftgen(0, 0, -100, -17, 0, 4, 5, 10, 45, 1 / 2, 70, 1 / 4, 90, 1 / 3) // table for indexing rate
glens@global:i = ftgen(0, 0, -100, -17, 0, 0.4, 85, 4)
gsendL@global:a init 0
gsendR@global:a init 0

alwayson "trigger_arpeggio"
alwayson "start_sequence"
alwayson "reverb"
instr 1999                         // the end
  event_i "e", 0, 45
endin

instr start_sequence
  event_i "i", "sequence", 0, 600

  turnoff
endin

instr sequence
  ndx:k = randomh:k(0, 1, 1)
  rate:k = table:k(ndx, gdurs, 1)  // indexing table gidurs
  note:k = randomh:k(0, 20, 0.1)   // randomize note
  amp:k = rspline:k(0, 0.1, 1, 2)  // randomize amplitude
  dur:k = randomh:k(0.5, 5, 1)     // randomize note duration
  kpan:k = rspline:k(0.1, 0.9, 0.1, 1)
  trig:k = metro(0.12 / rate)      // triggering events
  schedkwhen trig, 0, 0, "oscil", 0, dur, int(note) * 3, amp, kpan
  schedkwhen trig, 0, 0, "bell", 0, dur, int(note) * 3, amp
endin

instr trigger_arpeggio
  rate:k = randomh:k(0.2, 0.02, 0.04)
  trig:k = metro(rate)
  schedkwhennamed trig, 0, 0, "arpeggio", 0, 25
endin

instr arpeggio
  rate:k = rspline:k(0.01, 0.5, 0.3, 0.7)
  trig:k = metro(rate / 5)
  harm1:k = rspline:k(1, 14, 0.4, 0.8)
  harm2:k = random:k(-3, 3)
  harm:k = mirror:k(harm1 + harm2, 1, 23)
  bas:i = random:i(0, 24)
  amp:k = rspline:k(0, 0.05, 0.1, 0.2)
  schedkwhen trig, 0, 0, "bell", 0, 4, cpsmidinn((int(bas) * 3) + 24) * int(harm), amp * 0.5
endin

instr bell
  ratio:i = int(rnd(20)) + 2
  env:k = linseg:k(0, 0.1, 0.3, p3 - 0.1, 0)
  a1:a = fmbell(p5 * env, p4, 1, 1, 1, 1)
  outs a1 * 13, a1 * 13

endin

instr oscil
  ratio:i = int(rnd(20)) + 1

  env:a = linseg:a(0, 0.1, 0.3, p3 - 0.1, 0)
  perc:a = expseg:a(5, 0.001, 1, 1, 1)
  prob:i = random:i(0, 1)
  if prob <= 0.1 then
  range:i = random:i(-8, 4)
  curve:i = random:i(-4, 4)
  bend:a = transeg:a(1, p3, 0, semitone(range))
  perc = perc * bend
  endif
  a1:a = oscil:a(env * p5, cpsmidinn(p4) * ratio * perc)
  a1, a2:a pan2 a1, p6
  outs a1 * 13, a2 * 13
  gsendL = gsendL + a1 * 0.3
  gsendR = gsendR + a2 * 0.3

endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.8, 10000
  outs aL * 13, aR * 13
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1    0 36
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
