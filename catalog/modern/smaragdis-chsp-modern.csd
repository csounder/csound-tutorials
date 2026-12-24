<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-chsp-modern.csd: Chowning's Soprano
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1

  ia:i = 1
  sqa:i = sqrt(ia)
  ifm:i = cpspch(p4)
  goto r1
  if ifm > cpspch(8.06) && ifm < cpspch(9.00) igoto r1
  if ifm > cpspch(9.00) && ifm < cpspch(9.06) igoto r2
  if ifm > cpspch(9.06) && ifm < cpspch(10.00) igoto r3
  if ifm > cpspch(10.00) && ifm < cpspch(10.06) igoto r4
  if ifm > cpspch(10.06) && ifm < cpspch(11.00) igoto r5
  if ifm > cpspch(11.00) && ifm < cpspch(11.06) igoto r6
  if ifm > cpspch(11.06) && ifm < cpspch(12.00) igoto r7

r1:
  fmt1:i = 175
  ia1:i = 0.400
  i1:i = 0.1
  fmt2:i = 350
  ia2:i = 0.800
  i2:i = 0.5
  fmt3:i = 2800
  ia3:i = 0.150
  i3:i = 1.6
  igoto numcrunch

r2:
  fmt1 = 262
  ia1 = 0.400
  i1 = 0.1
  fmt2 = 524
  ia2 = 0.800
  i2 = 0.1
  fmt3 = 2700
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch

r3:
  fmt1 = 392
  ia1 = 0.800
  i1 = 0.1
  fmt2 = 784
  ia2 = 0.400
  i2 = 0.1
  fmt3 = 2500
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch

r4:
  fmt1 = 523
  ia1 = 0.800
  i1 = 0.1
  fmt2 = 950
  ia2 = 0.200
  i2 = 0.1
  fmt3 = 2450
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch

r5:
  fmt1 = 784
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 1568
  ia2 = 0.100
  i2 = 0.0
  fmt3 = 2400
  ia3 = 0.150
  i3 = 1.6
  igoto numcrunch

r6:
  fmt1 = 1046
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 2092
  ia2 = 0.100
  i2 = 0.0
  fmt3 = 2350
  ia3 = 0.100
  i3 = 1.5
  igoto numcrunch

r7:
  fmt1 = 1568
  ia1 = 0.800
  i1 = 0.0
  fmt2 = 3136
  ia2 = 0.000
  i2 = 0.0
  fmt3 = 4500
  ia3 = 0.100
  i3 = 1.0

numcrunch:

  inj:i = fmt1 / ifm
  fc1:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))

  inj = fmt2 / ifm
  fc2:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))

  inj = fmt3 / ifm
  fc3:i = (inj - int(inj) > 0.5 ? int(inj + 1) : int(inj))

  itf:i = 6.28
  amp:i = 25000

  am:a = oscil:a(amp, itf * ifm, 1)

  a1:a = oscil:a(amp * ia1, itf * fc1 + i1 * am, 1)
  a2:a = oscil:a(amp * ia2, itf * fc2 + i2 * am, 1)
  a3:a = oscil:a(amp * ia3, itf * fc3 + i3 * am, 1)

  a1 = a1 * (1 / sqa)
  a2 = a2 * (ia / sqa)
  a3 = a3 * sqa

  outall ((a1 + a2 + a3)) / 39480

endin
</CsInstruments>
<CsScore>
i 1 0 2 8.09
e
</CsScore>
</CsoundSynthesizer>
