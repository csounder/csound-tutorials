<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-ffitch-demo-modern.csd: A Demo Set of Instruments
// John ffitch. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)
Tab7@global:i = ftgen(7, 0, 1024, 8, 0.001, 300, .2, 212, 1, 212, .2, 300, 0.001)
Tab9@global:i = ftgen(9, 0, 1024, 8, 1, 512, .6, 512, 1)

ga1@global:a init 0
ga2@global:a init 0

gnsr@global:i = 44100
gsize32@global:i = gnsr / 32768

instr 1
  note:i = cpsmidinn(p4)
  kinote:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.8, 0.01)

  kpan:k = oscil:k(0.5, 0.2, 3)
  kpan = kpan + 0.5

  kinote = kinote / 2

  kva:k = line:k(0, 3, 0.02)
  kv:k = oscil:k(kinote * kva, 5, 3)

  k11:k = oscil:k(20000, 0.2, 9)
  k1:k = oscil:k(10000, 2, 7)

  k2:k = oscil:k(200, 1.5, 7)
  k3:k = oscil:k(200, 1.3, 7)
  k4:k = oscil:k(200, 1.8, 7)

  a3:a = oscil:a(k2, kinote * 13, 3)
  a4:a = oscil:a(k3, kinote * 9, 3)
  a5:a = oscil:a(k4, kinote * 4, 3)

  a2:a = oscil:a(k1, kinote * 6 + a3 + a4 + a5 + kv, 3)
  a1:a = oscil:a(k11, kinote + kv, 3)
  a3 = pluck(25000, 2 * kinote, note, 0, 1)
  a2 = a1 + a2 + a3

  ga1 = ga1 + a2 * gate * kpan
  ga2 = ga1 + a2 * gate * (1 - kpan)
endin

instr 2
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.1, 0.01)

  k1:k = expon:k(40000, 0.3, 0.1)
  k2:k = linseg:k(200, 0.1, 900 * iveloc, 0.1, 300)

  a2:a = oscil:a(1000, note * 0.5, 3)
  a1:a = oscil:a(k1, note + a2, 3)

  ab:a = a1 / 5
  a1 = butterlp(a1 / 5, k2)
  a2 = butterbp(ab, k2, 10)

  a1 = a1 + a2
  ga1 = ga1 + a1              // aux out l
  ga2 = ga2 + a1              // aux out r
endin

instr 3
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 1, 0.01)

  kpan:k = oscil:k(0.5, 0.2, 3)
  kpan = kpan + 0.5

  kva:k = line:k(0, 3, 0.02)
  kv:k = oscil:k(note * kva, 4, 3)

  kf:k = linseg:k(220, 1.5, 1200, 0.5, 880, 5, 440)

  k1:k = linseg:k(0, 0.5, 15000, 5, 8000)
  k2:k = line:k(0, 0.5, 700)

  a5:a = oscil:a(k2, note, 3)
  a6:a = oscil:a(k2, note * 1.499, 3)

  a1:a = oscil:a(k1, note * 2.001 + a5 + kv, 3)
  a2:a = oscil:a(k1, note * 1.502 + a6 + kv, 3)
  a2 = butterlp(a2 + a1, kf)

  ga1 = ga1 + a2 * gate * kpan
  ga2 = ga1 + a2 * gate * (1 - kpan)
endin

instr 13
  iknote:i = cpsmidinn(p4)
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 1, 0.01)
  fgate:k = linenr:k(iveloc, 0, 1, 0.01)

  // idet gauss .05*iknote

  kpan:k = oscil:k(0.5, 0.1, 3)
  kpan = kpan + 0.5

  kva:k = line:k(0, 3, 0.02)
  kv:k = oscil:k(note * kva, 2, 3)

  kf:k = linseg:k(0, 10, 1000)

  a6:a = oscil:a(2000, note * 2, 3)
  a5:a = oscil:a(200, note * 6, 3)
  a4:a = oscil:a(2000, note * 5 + a5, 3)
  a3:a = oscil:a(200, note * 2, 3)
  a2:a = oscil:a(2000, note * 3 + a3, 3)

  a1:a = oscil:a(20000, note + a2 + a4 + a6 + kv, 3)

  a2 = a1
  a1 = butterlp(a1, kf)
  a2 = butterbp(a2, kf, 50)

  a1 = a1 + a2 * 4
  // outs a1 * kgate, a1 * kgate
  ga1 = ga1 + a1 * gate
  ga2 = ga2 + a1 * gate
endin

instr 4
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 1, 0.01)

  k1:k = line:k(1000, 0.5, 0)

  a3:a = oscil:a(k1, note * 24, 3)
  a2:a = oscil:a(k1 * 2, note * 7.49 + a3, 3)
  a1:a = oscil:a(k1 * 5, note + a2, 3)

  // outs a1 * kgate, a1 * kgate
  ga1 = ga1 + a1 * gate
  ga2 = ga2 + a1 * gate
endin

instr 17
  ivl:i = p5                  // get velocity

  ipn:i = gauss:i(0.5)        // gaussian panning!
  ipn = ipn + 0.5             // center it!

  mod:i = 0
  rel:i = 0.2
  inn:i = p4                  // find which drum

  if inn == 44 igoto pbd
  if inn == 45 igoto tbd
  if inn == 46 igoto psd
  if inn == 52 igoto lsd
  if inn == 57 igoto hhc
  if inn == 59 igoto hho
  if inn == 61 igoto lcr
  if inn == 62 igoto rdb
  if inn == 66 igoto hcr
  if inn == 76 igoto hst
  if inn == 74 igoto mst
  if inn == 72 igoto lst
  if inn == 56 igoto shk
  if inn == 86 igoto lbk
  if inn == 88 igoto hbk
  if inn == 43 igoto htm
  if inn == 42 igoto mtm
  if inn == 41 igoto ltm
  if inn == 40 igoto ftm
  if inn == 92 igoto hmr

  igoto oops

pbd:
  ift:i = 1010
  rel = 0.5
  igoto kstuff
tbd:
  ift = 101
  igoto kstuff
psd:
  ift = 1011
  rel = 0.4
  igoto kstuff
lsd:
  ift = 102
  igoto kstuff
hhc:
  ift = 103
  igoto kstuff
hho:
  ift = 104
  igoto kstuff
lcr:
  ift = 105
  rel = 0.4
  igoto kstuff
hcr:
  ift = 105
  mod = 0.4
  rel = 0.5
  igoto kstuff
hst:
  ift = 106
  mod = 0
  igoto kstuff
mst:
  ift = 106
  mod = -0.2
  igoto kstuff
lst:
  ift = 106
  mod = -0.4
  igoto kstuff
shk:
  ift = 107
  igoto kstuff
hbk:
  ift = 108
  igoto kstuff
lbk:
  ift = 108
  mod = -0.4
  igoto kstuff
htm:
  ift = 109
  igoto kstuff
mtm:
  ift = 109
  mod = -0.2
  igoto kstuff
ltm:
  ift = 109
  mod = -0.4
  igoto kstuff
ftm:
  ift = 109
  mod = -0.6
  igoto kstuff
rdb:
  ift = 1013
  rel = 0.5
  igoto kstuff
hmr:
  ift = 1012
  igoto kstuff
oops:                         // dummy ftable for wrong note
  ift = 2876

kstuff:

  kgt:k = linenr:k(200 * ivl, 0, rel, 0.01) // gate

  a1:a = oscilx(20000, gsize32 + mod, ift, 1)

  ga1 = ga1 + a1 * ipn        // Aux out L
  ga2 = ga2 + a1 * (1 - ipn)  // Aux out R

endin

instr 16
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 1, 0.1)

  ipn:i = gauss:i(0.5)        // gaussian panning!
  ipn = ipn + 0.5             // center it!

  mod:i = 0
  rel:i = 0.2
  inn:i = p4                  // find which drum

  if inn == 44 kgoto pbd
  if inn == 45 kgoto tbd
  if inn == 46 kgoto psd
  if inn == 52 kgoto lsd
  if inn == 57 kgoto hhc
  if inn == 59 kgoto hho

  aout:a = a(0)
  kgoto out

pbd:
  nos:k = line:k(1, 0.01, 0)
  amp:k = expon:k(10000, 0.7, 0.0001)
  a1:a = oscil:a(amp / 2, 100, 3)
  a2:a = oscil:a(amp, 50, 3)
  a3:a = rand:a(5000)
  aout = (a1 + a2 + nos * a3) * 5 * gate
  kgoto out

tbd:
  nos = line:k(1.2, 0.02, 0)
  amp = expon:k(10000, 0.5, 0.0001)
  a1 = oscil:a(amp / 2, 100, 3)
  a2 = oscil:a(amp, 50, 3)
  a3 = rand:a(5000)
  aout = (a1 + a2 + nos * a3) * 3 * gate
  aout = butterlp(aout, 500)
  kgoto out

psd:
  amp = line:k(1, 0.3, 0)
  ans:a = rand:a(10000)
  a1 = oscil:a(2000 * amp, 180, 3)
  a2 = oscil:a(2000 * amp, 200, 3)
  fn1:a = reson(ans, 500, 100)
  fn2:a = reson(ans, 1000, 200)
  fn3:a = reson(ans, 1500, 400)

  nss:a = amp * (fn1 + fn2 + fn3 + 10 * ans)
  aout = (nss + a2 + a1) / 10 * gate
  kgoto out

lsd:
  amp = line:k(1, 0.2, 0)
  ans = rand:a(10000)
  a1 = oscil:a(2000 * amp, 180, 3)
  a2 = oscil:a(2000 * amp, 200, 3)
  fn1 = reson(ans, 500, 1000)
  fn2 = reson(ans, 1000, 200)
  fn3 = reson(ans, 1500, 400)

  nss = amp * (fn1 + fn2 + fn3 + 10 * ans)
  aout = (nss + a2 + a1) / 20 * gate
  aout = butterlp(aout, 4000)
  kgoto out

hhc:
  amp = expon:k(1, 0.3, 0.0001)
  ans = rand:a(10000)
  fn1 = reson(ans, 2500, 100)
  fn2 = reson(ans, 3000, 200)
  fn3 = reson(ans, 4000, 400)

  aout = butterhp(amp * (fn1 + fn2 + fn3) / 8 * gate, 4000)
  kgoto out

hho:
  amp = expon:k(1, 0.3, 0.01)
  ans = rand:a(10000)
  fn1 = reson(ans, 2500, 100)
  fn2 = reson(ans, 3000, 200)
  fn3 = reson(ans, 4000, 400)

  aout = butterhp(amp * (fn1 + fn2 + fn3) / 8 * gate, 4000)
  kgoto out

out:
  // outs aout*.5,  aout*.5
  ga1 = ga1 + aout * 0.5
  ga2 = ga2 + aout * 0.5
endin

instr 129
  ab:a = ga1 + ga2
  a1:a = reverb2(ab, 1.1, 0.2)

  outs ((ga1 + a1 / 7)) / 48188, ((ga2 + a1 / 7)) / 48188
  // outs ga1, ga2
  ga1 = 0
  ga2 = 0
endin
</CsInstruments>
<CsScore>
// f5 0 1024 1 "wave5" .02 4 1
// f6 0 1024 1 "wave12" .02 4 1

// f101  0 32768 1 "SY Tight BD"  0 4 1
// f103  0 32768 1 "SY HHclosed"  0 4 1
// f104  0 32768 1 "SY HH open"  0 4 1
// f108  0 32768 1 "SY Block"   0 4 1

i 129 0 30
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 13 26.4 0.66 48 100
i 13 27   0.66 55 80
i 13 27.6 0.66 60 90
i 13 28.2 0.66 63 85
i 13 28.8 0.66 67 95
i 13 29.4 0.66 72 110
i 13 30   0.66 70 90
i 13 30.6 1.32 67 80
i 13 31.8 3    48 85
i 13 31.8 3    60 85
i 13 31.8 3    63 85
i 13 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
