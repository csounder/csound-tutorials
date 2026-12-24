<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-haiku-2-modern.csd: Haiku II
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gampscl@global:i = ftgen(0, 0, 20000, -16, 1, 20, 0, 1, 19980, -5, 1)
gwave1@global:i = ftgen(0, 0, 131073, 9, 6, 1, 0, 9, 1 / 10, 0, 13, 1 / 14, 0, 17, 1 / 18, 0, 21, 1 / 22, 0, 25, 1 / 26, 0, 29, 1 / 30, 0, 33, 1 / 34, 0)
gwave2@global:i = ftgen(0, 0, 131073, 9, 7, 1, 0, 10, 1 / 10, 0, 14, 1 / 14, 0, 18, 1 / 18, 0, 22, 1 / 22, 0, 26, 1 / 26, 0, 30, 1 / 30, 0, 34, 1 / 34, 0)
gwave3@global:i = ftgen(0, 0, 131073, 9, 8, 1, 0, 11, 1 / 10, 0, 15, 1 / 14, 0, 19, 1 / 18, 0, 23, 1 / 22, 0, 27, 1 / 26, 0, 31, 1 / 30, 0, 35, 1 / 34, 0)
gwave4@global:i = ftgen(0, 0, 131073, 9, 9, 1, 0, 12, 1 / 10, 0, 16, 1 / 14, 0, 20, 1 / 18, 0, 24, 1 / 22, 0, 28, 1 / 26, 0, 32, 1 / 30, 0, 36, 1 / 34, 0)
gwave5@global:i = ftgen(0, 0, 131073, 9, 10, 1, 0, 13, 1 / 10, 0, 17, 1 / 14, 0, 21, 1 / 18, 0, 25, 1 / 22, 0, 29, 1 / 26, 0, 33, 1 / 30, 0, 37, 1 / 34, 0)
gwave6@global:i = ftgen(0, 0, 131073, 9, 11, 1, 0, 19, 1 / 10, 0, 28, 1 / 14, 0, 37, 1 / 18, 0, 46, 1 / 22, 0, 55, 1 / 26, 0, 64, 1 / 30, 0, 73, 1 / 34, 0)
gwave7@global:i = ftgen(0, 0, 131073, 9, 12, 1 / 4, 0, 25, 1, 0, 39, 1 / 14, 0, 63, 1 / 18, 0, 87, 1 / 22, 0, 111, 1 / 26, 0, 135, 1 / 30, 0, 159, 1 / 34, 0)
gseq@global:i = ftgen(0, 0, 12, -2, 1, 1 / 3, 1 / 3, 1 / 3, 1, 1 / 3, 1 / 3, 1 / 3, 1 / 2, 1 / 2, 1 / 2, 1 / 2)
gdurs@global:i = ftgen(0, 0, 100, -17, 0, 0.4, 50, 0.8, 90, 1.5)
gsendL@global:a init 0
gsendR@global:a init 0
gmixL@global:a init 0
gmixR@global:a init 0

grescales@global:i = ftgen(0, 0, -7, -2, 6, 7, 8, 9, 10, 11, 12)

alwayson "start_sequences"
alwayson "sound_output"
alwayson "reverb"
seed 0

opcode tonea(ain:a, cps:i, Decay:i):a
  setksmps 1
  cfenv:k = transeg:k(cps * 4, Decay, -8, 1, 1, 0, 1)
  aout:a = tone(ain, cfenv)
  xout aout
endop
instr 1999  // the end
  event_i "e", 0, 30
endin

instr start_sequences
  trig:k = metro(1 / 4)
  schedkwhennamed trig, 0, 0, "play_sequence", 0, 48
endin

instr play_sequence
  time_unit:i = random:i(2, 5)
  istart:i = random:i(0, 6)
  loop:i = random:i(6, 13)
  trig_in:k init 0
  trig_out:k = seqtime(int(time_unit) / 3, int(istart), int(loop), 0, gseq)
  note:i = random:i(48, 100)
  envscl:i = ((1 - (note - 48) / (100 - 48)) * 0.8) + 0.2
  envscl = limit:i(envscl, 0.3, 1)
  cps:i = cpsmidinn(int(note))
  ipan:i = random:i(0, 1)
  send:i = random:i(0.3, 0.5)
  amp:k = rspline:k(0.007, 0.6, 0.05, 0.2)
  flam:k = random:k(0, 0.02)
  ifn:i = random:i(0, 7)
  schedkwhennamed trig_out, 0, 0, "play_note", flam, 0.01, cps, ipan, send, amp, int(ifn), envscl
endin

instr play_note
  durndx:i = random:i(0, 100)
  p3 = table:i(durndx, gdurs)
  jit:i = random:i(0.1, 1)
  cps:a = expseg:a(8000, 0.003, p4, 1, p4)
  env:a = expsega(0.001, 0.003, jit^2, (p3 - 0.2 - 0.002) * p9, 0.002, 0.2, 0.001, 1, 0.001)
  dip:a = transeg:a(1, p3, 4, 0.99)
  ampscl:i = table:i(p4, gampscl)
  rescale:i = table:i(p8, grescales)
  dtn:i = random:i(0.995, 1.005)
  a1:a = oscili:a(p7 * env * ampscl, (cps * dip * dtn) / (6 + rescale), gwave1 + p8)
  dlt:a = rspline:a(1, 10, 0.1, 0.2)
  ramp:a = linseg:a(0, 0.02, 1)
  cho:a = vdelay(a1 * ramp, dlt, 40)
  icf:i = random:i(0, 2)
  cfenv:k = transeg:k(p4 + (p4 * icf^3), p9, -8, 1, 1, 0, 1)
  a1 = tonex(a1, cfenv)
  a1, a2:a pan2 a1, p5
  outs a1, a2
  gmixL = gmixL + a1
  gmixR = gmixR + a2
  gsendL = gsendL + (a1 * (p6^2))
  gsendR = gsendR + (a2 * (p6^2))
endin

instr sound_output
  a1:a, a2:a reverbsc gmixL, gmixR, 0.01, 500
  a1 = a1 * 100
  a2 = a2 * 100
  a1 = atone(a1, 250)
  a2 = atone(a2, 250)
  outs a1, a2
  clear gmixL, gmixR
endin

instr reverb
  aL:a, aR:a reverbsc gsendL, gsendR, 0.75, 4000
  outs aL, aR
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
