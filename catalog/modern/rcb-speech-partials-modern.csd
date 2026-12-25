<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-partials-modern.csd: Conversation of Single Partials
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

gvocolvl@global:a init 0.5
grvb@global:a init 0

instr 11

  dur:i = p3
  timpct:i = p4

  ipan:i = p5

  timpnt:k = line:k(0, dur, 1.17)
  kline:k = oscil:k(8, 8, 1)
  line2:k = expon:k(0.05, dur, 1)

start:
  bin:i = 10 + i(kline)
  gap:i = i(line2)
  timout 0, gap, contin
  reinit start
contin:

  kfr:k, kap:k pvread timpnt, "hamlet.pvc", bin
  fr2:k, ap2:k pvread timpnt, "hamlet.pvc", bin - 2
  fr3:k, ap3:k pvread timpnt, "hamlet.pvc", bin + 6
  fr4:k, ap4:k pvread timpnt, "hamlet.pvc", bin - 6

  a1:a = oscil:a(kap * 41.2, kfr, 1)
  a2:a = oscil:a(ap2 * 41.2, fr2, 1)
  a1 = oscil:a(ap3 * 41.2, fr3, 1)
  a2 = oscil:a(ap4 * 41.2, fr4, 1)

  ap:a = a1 + a2

  ampenv:k = linseg:k(0, gap * 0.1, 1, gap * 0.8, 1, gap * 0.1, 0)

  outs (ap * ampenv) * gvocolvl * ipan, (ap * ampenv) * gvocolvl * (1 - ipan)
  grvb = grvb + ap * 0.01
endin

instr 12

  dur:i = p3
  timpct:i = p4
  fmod1:i = p5
  fmod2:i = p6
  ipan:i = p7

  timpnt:k = expon:k(0.1, dur, timpct)
  kfmod:k = line:k(fmod1, dur, fmod2)
  kfr:k, kap:k pvread timpnt, "hamlet.pvc", 40
  fr2:k, ap2:k pvread timpnt, "hamlet.pvc", 60
  a1:a = oscil:a(kap * 41.2, kfr * 0.5 * kfmod, 1)
  a2:a = oscil:a(ap2 * 41.2, kfr * 0.5 * kfmod, 1)

  ap:a = a1 + a2

  ampenv:k = linseg:k(0, dur * 0.1, 1, dur * 0.8, 1, dur * 0.1, 0)

  outs (ap * ampenv) * gvocolvl * ipan, (ap * ampenv) * gvocolvl * (1 - ipan)
  grvb = grvb + ap * 0.1
endin

instr 199

  dur:i = p3
  time:i = p4

  env:k = linseg:k(0, 2.5, 1, dur, 0.01)
  rev:a = reverb(grvb, time, 0.2)
  outs (rev * env) * 0.4, (rev * env) * 0.3
  grvb = 0
endin
</CsInstruments>
<CsScore>
// instr1  start  dur  timpct fmod spcw  pan
// instr2  start  dur  timpct fmod1fmod2 spcw pan
// instr199start  dur  time

t 0 30

i 11 0 6 1 .5
i 11 6 4 1 .5

i 12 4 2 1 .2  .6  .8
i 12 8 2 1 1.6 1.2 .2

i 199 0 11 .6
</CsScore>
</CsoundSynthesizer>
