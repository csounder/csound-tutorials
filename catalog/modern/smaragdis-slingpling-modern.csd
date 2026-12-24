<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-slingpling-modern.csd: Sling Pling
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 1, 1024, 0)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 128, 1, 128, 0, 128, 1, 256, -1, 128, 0, 128, -1, 128, 0)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, 7, -.5, 24, .5, 1000, -.5)

instr 1
  wave:i = 2
  envp:i = 1
  note:i = cpspch(p4)

  amp:k = linseg:k(p5, p3 / 2, 1000, p3 / 2, 500)

  kop1:k = oscil:k(amp, 2, envp)
  kop2:k = oscil:k(amp, 2.2, envp)
  kop3:k = oscil:k(amp, 7.2, envp)
  kop4:k = oscil:k(amp, 5.2, envp)
  kop5:k = oscil:k(amp, 3.2, envp)
  kop6:k = oscil:k(amp, 4.2, envp)

  aop1:a = oscil:a(kop1, note, wave)
  aop2:a = oscil:a(kop2, note * 2, wave)
  aop3:a = oscil:a(kop3, note * 3, wave)
  aop4:a = oscil:a(kop4, note * 4, wave)
  aop5:a = oscil:a(kop5, note * 5, wave)
  aop6:a = oscil:a(kop6, note * 6, wave)

  aout:a = (aop1 + aop2 + aop3 + aop4 + aop5 + aop6)
  apan:a = oscil:a(0.5, 1, 1)
  apan = (apan + 0.5) * 1.3

  outs (aout * apan) / 42556, (aout * (1 - apan)) / 42556
endin

instr 2
  nos:k = linseg:k(1, 0.01, 0, p3 - 0.01, 0)
  amp:k = expon:k(10000, 0.5, 0.0001)
  a1:a = oscil:a(amp / 2, 100, 3)
  a2:a = oscil:a(amp, 50, 3)
  a3:a = rand:a(5000)
  aout:a = (a1 + a2 + nos * a3) / 2
  outs aout / 42556, aout / 42556
endin

instr 3
  amp:k = line:k(1, p3, 0)
  ans:a = rand:a(10000)
  a1:a = oscil:a(2000 * amp, 180, 3)
  a2:a = oscil:a(2000 * amp, 200, 3)
  fn1:a = reson(ans, 500, 100)
  fn2:a = reson(ans, 1000, 200)
  fn3:a = reson(ans, 1500, 400)

  nss:a = amp * (fn1 + fn2 + fn3 + 10 * ans)
  aout:a = (nss + a2 + a1) / 75
  outs aout / 42556, aout / 42556
endin

instr 4
  amp:k = expon:k(1, p3, 0.000000001)
  ans:a = rand:a(10000)
  fn1:a = reson(ans, 2500, 100)
  fn2:a = reson(ans, 3000, 200)
  fn3:a = reson(ans, 4000, 400)

  aout:a = amp * (fn1 + fn2 + fn3) / 75
  outs aout / 42556, aout / 42556
endin

instr 5
  note:i = cpspch(p4)

  amp:k = line:k(1000, p3, 0)

  op1:a = foscil(10 * amp, 1, note, note, 1, 4)
  fil:a = tone(op1, amp)

  aout:a = fil / 4
  outs aout / 42556, aout / 42556
endin

instr 6
  note:i = cpspch(p4)

  amp:k = linseg:k(p5, p3 / 4, 10000, 3 * p3 / 4, 5000)

  op1:a = foscil(amp, 1, note, note, 2, 4)
  op2:a = foscil(amp, 1, note + 2, note + 2, 2, 4)
  op3:a = foscil(amp, 1, note - 2, note - 2, 2, 4)

  ouf:a = op1 + op2 + op3
  frs:k = oscil:k(200, 0.2, 3)
  kfr:k = frs + 500
  oul:a = tone(ouf, kfr)
  our:a = reson(ouf, kfr * 4, 100)

  aout:a = (our / 3 + oul) / 60

  outs aout / 42556, aout / 42556
endin

instr 7
  kp:k = expon:k(p4, p3, 240)
  ka:k = line:k(5000, p3, 0)
  a1:a = oscil:a(ka, kp, 3)
  outs a1 / 42556, a1 / 42556
endin
</CsInstruments>
<CsScore>
// BAR 1
t 0 50

i 1 0 4 7.00 0
i 1 0 4 7.09 0

i 2 0 .5
i 5 0 .5 5.09

i 2 .75  .5
i 5 .75  .5 5.09
i 2 2    .5
i 5 2    .5 5.09
i 2 2.75 .5
i 5 2.75 .5 5.09
i 2 3.25 .5
i 5 3.25 .5 5.08

i 3 1   .2
i 3 3   .2
i 4 0   .3
i 4 .5  .3
i 4 1   .3
i 4 1.5 .3
i 4 2   .3
i 4 2.5 .3
i 4 3   .3
i 4 3.5 .3

i 7 1.50 .08 200
i 7 1.75 .08 200
i 7 3.50 .08 280
i 7 3.75 .08 280

i 6 0 4 8.04 0
i 6 0 4 8.09 0
i 6 0 4 9.00 0
i 6 0 4 9.04 0
s
// BAR 2
t 0 50

i 1 0 4 7.00 500
i 1 0 4 7.07 500

i 2 0    .5
i 5 0    .5 5.07
i 2 .75  .5
i 5 .75  .5 5.07
i 2 2    .5
i 5 2    .5 5.07
i 2 2.75 .5
i 5 2.75 .5 5.07
i 2 3.25 .5
i 5 3.25 .5 5.08
i 3 1    .2
i 3 3    .2
i 4 1    .3
i 4 1.5  .3
i 4 2    .3
i 4 2.5  .3
i 4 3    .3
i 4 3.5  .3
i 4 0    .3
i 4 .5   .3

i 7 1.50 .08 200
i 7 1.75 .08 200
i 7 3.50 .08 280
i 7 3.75 .08 280

i 6 0 4 8.04 5000
i 6 0 2 8.07 0
i 6 0 2 8.11 0
i 6 0 2 9.02 0
s
// BAR 3
t 0 50

i 1 0 4 7.00 500
i 1 0 4 7.09 500

i 2 0    .5
i 5 0    .5 5.09
i 2 .75  .5
i 5 .75  .5 5.09
i 2 2    .5
i 5 2    .5 5.09
i 2 2.75 .5
i 5 2.75 .5 5.09
i 2 3.25 .5
i 5 3.25 .5 5.08

i 3 1   .2
i 3 3   .2
i 4 1   .3
i 4 1.5 .3
i 4 2   .3
i 4 2.5 .3
i 4 3   .3
i 4 3.5 .3
i 4 0   .3
i 4 .5  .3

i 7 1.50 .08 200
i 7 1.75 .08 200
i 7 3.50 .08 280
i 7 3.75 .08 280

i 6 0 4 8.04 5000
i 6 0 4 8.09 0
i 6 0 4 9.00 0
i 6 0 4 9.04 0
s
// BAR 4
t 0 50

i 1 0 4 7.00 500
i 1 0 4 7.07 500

i 2 0    .5
i 5 0    .5 5.07
i 2 .75  .5
i 5 .75  .5 5.07
i 2 2    .5
i 5 2    .5 5.07
i 2 2.75 .5
i 5 2.75 .5 5.07
i 2 3.25 .5
i 5 3.25 .5 5.06
i 3 1    .2
i 3 3    .2
i 4 1    .3
i 4 1.5  .3
i 4 2    .3
i 4 2.5  .3
i 4 3    .3
i 4 3.5  .3
i 4 0    .3
i 4 .5   .3

i 7 1.50 .08 200
i 7 1.75 .08 200
i 7 3.50 .08 280
i 7 3.75 .08 280

i 6 0 4 8.04 5000
i 6 0 2 8.07 0
i 6 0 2 8.11 0
i 6 0 2 9.02 0
s
// BAR 5
t 0 50

i 1 0 4 7.00 500
i 1 0 4 7.07 500

i 2 0    .5
i 5 0    .5 5.05
i 2 .75  .5
i 5 .75  .5 5.05
i 2 2    .5
i 5 2    .5 5.05
i 2 2.75 .5
i 5 2.75 .5 5.05
i 2 3.25 .5
i 5 3.25 .5 5.06
i 3 1    .2
i 3 3    .2
i 4 1    .3
i 4 1.5  .3
i 4 2    .3
i 4 2.5  .3
i 4 3    .3
i 4 3.5  .3
i 4 0    .3
i 4 .5   .3

i 7 1.50 .08 200
i 7 1.75 .08 200
i 7 3.50 .08 280
i 7 3.75 .08 280

i 6 0 4 8.04 5000
i 6 0 4 8.05 0
i 6 0 4 8.09 0
i 6 0 4 9.00 0
s
// BAR 7
t 0 50

i 1 0 4 7.02 500
i 1 0 4 7.07 500

i 2 0    .5
i 5 0    .5 5.07
i 2 .75  .5
i 5 .75  .5 5.07
i 2 2    .5
i 5 2    .5 5.07
i 2 2.75 .5
i 5 2.75 .5 5.07
i 2 3.25 .5
i 5 3.25 .5 5.08
i 3 1    .2
i 3 3    .2
i 4 1    .3
i 4 1.5  .3
i 4 2    .3
i 4 2.5  .3
i 4 3    .3
i 4 3.5  .3
i 4 0    .3
i 4 .5   .3

i 7 1.50 .08 200
i 7 1.75 .08 200
i 7 3.50 .08 280
i 7 3.75 .08 280

i 6 0 4 8.07 0
i 6 0 4 8.02 0
i 6 0 2 9.00 5000
i 6 2 2 8.11 0
s
// BAR 8
t 0 50

i 1 0 6 7.01 500
i 1 0 6 7.09 500

i 2 0    .5
i 5 0    .5 5.09
i 2 .75  .5
i 5 .75  .5 5.09
i 2 2    .5
i 5 2    .5 5.09
i 2 2.75 .5
i 5 2.75 .5 5.09
i 2 3.25 .5
i 5 3.25 .5 5.09
i 3 1    .2
i 3 3    .2
i 4 1    .3
i 4 1.5  .3
i 4 2    .3
i 4 2.5  .3
i 4 3    .3
i 4 3.5  .3
i 4 0    .3
i 4 .5   .3

i 7 1.50 .08 200
i 7 1.75 .08 200
i 7 3.50 .08 280
i 7 3.75 .08 280

i 6 0 4 8.04 0
i 6 0 4 8.09 0
i 6 0 4 9.01 0

i 2 0 .5
i 5 0 .5 5.09
e
</CsScore>
</CsoundSynthesizer>
