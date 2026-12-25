<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-bass-drum-4004-modern.csd: Bass Drum 4004
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab256@global:i = ftgen(256, 0, 262144, 10, 1)

// bd4004m.orc

seed 0

instr 1

  kgoto start01

  vol:i = 0.6
  bpm:i = 140.0
  rel:i = 0.1667
  del:i = 0.02
  mod0:i = 0.0025
  mod1:i = 0.005

  f01:i = 5.3333
  fd1:i = 14.0
  bw01:i = 0.5
  hp1:i = 0.0625

  apf1:i = 1.0
  apf2:i = 1.0
  apdx:i = 8

  fr3:i = 8
  mx3:i = -5
  fr4:i = 0.5
  mx2:i = -0.4
  hp2:i = 1.5
  bw02:i = 2.0

  fr1:i = 8
  fdx1:i = 8
  fr2:i = 8
  fdx2:i = 8

  fxBP1:i = 7040
  fxBP2:i = 7040
  bw1:i = 2
  fxLP1:i = 3520
  fxLP2:i = 55
  fxd:i = 12
  attn1:i = 0.01
  decn1:i = 3
  mxn:i = 0.6

  i001:i = 1 / 65536
  mkey:i = p4
  mvel:i = p5
  vel:i = (0.0039 + ((mvel) * (mvel)) / 16192.0)
  im0:i = unirand:i(2)
  im1:i = unirand:i(2)
  vel = vel * (1 + (im1 - 1) * mod1)
  del = del + ((im0 - 1) * mod0)
  btime:i = 60 / bpm
  i002:i = exp(log(i001) * (del + rel + 16 / kr) / rel)
  vol = vel * vol

  cps:i = (440.0 * exp(log(2.0) * ((mkey) - 69.0) / 12.0))
  ifmax:i = sr * 0.48
  hp2 = hp2 * cps
  bw02x:i = hp2 / bw02
  fxLP2 = fxLP2 - fxLP1
  fxBP2 = fxBP2 - fxBP1
  apf2 = apf2 - apf1

  xtime:i = (rel + del + 16 / kr)

  p3 = p3 + xtime

start01:

  envn1:k = expseg:k(1, btime / decn1, 0.5)
  envn2:k = linseg:k(0, attn1, 1, 1, 1)
  envn:a = interp(envn1 * envn2)
  envn3:k = expseg:k(1, btime / fxd, 0.5)
  envn3 = (1 - envn3)
  fxBPf:k = fxBP1 + (envn3 * fxBP2)
  a1l:a = unirand:a(2)
  a1l = butterbp(mxn * 32768 * (a1l - 1) * envn, fxBPf, fxBPf * bw1)
  a1l = butterlp(a1l, fxLP1 + (fxLP2 * envn3))

  amp1:k = expseg:k(1, p3 - xtime, 1, xtime, i002)
  frq1:k = expseg:k(1, btime / fd1, 0.5)
  frq:k = cps * (1 + frq1 * (f01 - 1))
  apfr:k = expseg:k(1, btime / apdx, 0.5)
  apfr = frq * (apf1 + apf2 * (1 - apfr))
  frx1:k = expseg:k(1, btime / fdx1, 0.5)
  frx2:k = expseg:k(1, btime / fdx2, 0.5)
  frx:k = frq * (frx1 * fr1 + frx2 * fr2)
  frx = (frx > ifmax ? ifmax : frx)

  numh:k = sr / (2 * frq)
  a1:a = buzz(sr / (10 * 3.14159265), frq, numh, 256, 0.25)
  a2:a = buzz(sr / (10 * 3.14159265), frq, numh, 256, 0.75)
  a1 = tone((a1 - a2) * 16384, 10)
  a2 = a1

  a1 = butterhp(a1, frq * hp1)
  a1 = butterbp(a1, frq, frq * bw01)
  a1x:a = tone(a1, apfr)
  a1 = 2 * a1x - a1
  a3:a = butterhp(a2, frq * fr3)
  a2 = a2 + a3 * mx3
  a2 = butterhp(a2, frq * fr4)
  a0x:a = a2 * mx2 + a1
  tmp:a = butterbp(a0x * bw02, hp2, bw02x)
  a0x = butterhp(a0x + tmp, hp2)
  a0x = butterlp(a0x, frx)

  a0y:a = delay((a0x + a1l) * vol * amp1, del)

  outall a0y / 32768

endin
</CsInstruments>
<CsScore>
// bd4004m.sco

t 0.00 140.000

i 1 0     0.4375 33 120
i 1 0.99  0.4375 33 112
i 1 1.99  0.4375 33 124
i 1 2.995 0.4375 33 112

i 1 4      0.4375 33 116
i 1 4.99   0.4375 33 112
i 1 5.99   0.4375 33 116
i 1 6.995  0.4000 33 112
i 1 8      0.4375 33 120
i 1 8.99   0.4375 33 112
i 1 9.99   0.4375 33 124
i 1 10.995 0.4375 33 112

i 1 12     0.4375 33 116
i 1 12.99  0.4375 33 112
i 1 13.99  0.4375 33 116
i 1 14.995 0.4000 33 112

i 1 15.5 0.4 33 116

e
</CsScore>
</CsoundSynthesizer>
