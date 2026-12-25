<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-analog-drum-keys-modern.csd: Four Electronic Drums
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 1, 4096, 0)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 512, 1, 512, 0, 512, 1, 1024, -1, 512, 0, 512, -1, 512, 0)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 4096, 7, -.5, 96, .5, 4000, -.5)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1
  nos:k = linseg:k(1, 0.01, 0, 10, 0)
  kamp:k = expon:k(0.305, 0.5, 0.0001)
  a1:a = oscil:a(kamp / 2, 100, 3)
  a2:a = oscil:a(kamp, 50, 3)
  a3:a = rand:a(5000)
  aout:a = (a1 + a2 + nos * a3)

  iamp:i = 1 * p5 / 127
  kamp = linenr:k(iamp, 0, 2, 0.01)
  outs kamp * aout, kamp * aout
endin

instr 2
  kamp:k = linseg:k(1, 0.2, 0, 10, 0)
  ans:a = rand:a(0.305)
  a1:a = oscil:a(0.061 * kamp, 180, 3)
  a2:a = oscil:a(0.061 * kamp, 200, 3)
  fn1:a = reson(ans, 500, 100)
  fn2:a = reson(ans, 1000, 200)
  fn3:a = reson(ans, 1500, 400)

  nss:a = kamp * (fn1 + fn2 + fn3 + 10 * ans)
  aout:a = (nss + a2 + a1) / 75

  iamp:i = 1 * p5 / 127
  kamp = linenr:k(iamp, 0, 0.1, 0.01)
  outs kamp * aout, kamp * aout
endin

instr 3
  kamp:k = expon:k(1, 1, 0.00001)
  ans:a = rand:a(0.305)
  fn1:a = reson(ans, 2500, 100)
  fn2:a = reson(ans, 3000, 200)
  fn3:a = reson(ans, 4000, 400)

  aout:a = kamp * (fn1 + fn2 + fn3) / 75
  iamp:i = 1 * p5 / 127
  kamp = linenr:k(iamp, 0, 0.1, 0.01)
  outs kamp * aout, kamp * aout
endin

instr 4
  note:i = cpsmidinn(p4)
  iamp:i = 1 * p5 / 127
  kamp:k = linenr:k(iamp, 0, 0.5, 0.01)

  kp:k = expon:k(note, 0.5, 240)
  ka:k = line:k(0.153, 1, 0)
  a1:a = oscil:a(ka, kp, 3)

  outs kamp * a1, kamp * a1
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 0   0.66 48 100
i 4 0.6 0.66 55 80
i 4 1.2 0.66 60 90
i 4 1.8 0.66 63 85
i 4 2.4 0.66 67 95
i 4 3   0.66 72 110
i 4 3.6 0.66 70 90
i 4 4.2 1.32 67 80
i 4 5.4 3    48 85
i 4 5.4 3    60 85
i 4 5.4 3    63 85
i 4 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
