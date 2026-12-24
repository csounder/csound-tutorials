<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-karplus3-modern.csd: The String, Three Versions
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// karplus.orc
// simple versions of the karplus strong algorithm

// the karplus-strong plucked string

instr 1
  feedback:a init 0
  anoise:a = a(0)
  looptime:i = 1 / cpspch(p4)
  amp:i = p5
  randenv:k = linseg:k(1, looptime, 1, 0, 0, p3 - looptime, 0)
  anoise = rand:a(randenv)

  a2:a = delay(feedback + anoise, looptime)
  a3:a = delay1(a2)
  feedback = (a2 + a3) * 0.5

  outall a2 * amp

endin

instr 2
  feedback:a init 0
  anoise:a = a(0)
  looptime:i = 1 / cpspch(p4)
  amp:i = p5
  timout looptime, p3 - looptime, skiprand
  anoise = rand:a(1)
skiprand:
  dum:a delayr 0.2
  a2:a = deltapi(looptime)
  delayw feedback + anoise
  a3:a = delay1(a2)
  feedback = (a2 + a3) * 0.5

  outall a2 * amp

endin

instr 3

  revtime:i = 10
  looptime:i = 1 / cpspch(p4)
  timout looptime, p3 - looptime, skiprand
  sig:a = rand:a(p5)
skiprand:
  del:a init 0
  delin:a init 0
  del = delay(delin, looptime)
  ton:a = tone(del, 10000)
  delin = ton + sig
  sig = 0

  outall del
endin
</CsInstruments>
<CsScore>
// KARPLUS.SCO

i 1 1  5 6.09 .854
i 2 7  5 7.09 .854
i 3 13 5 8.09 .854
f 0 15
e
</CsScore>
</CsoundSynthesizer>
