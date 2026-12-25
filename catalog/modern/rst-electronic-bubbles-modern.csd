<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-electronic-bubbles-modern.csd: Electronic Bubbles
// Jacob Joaquin. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 21, 1)
Tab100@global:i = ftgen(100, 0, 16, -2, 1, 1, 2, 2, 3, 3, 1, 1, 6, 2, 4, 3, 3, 2, 2, 4)
Tab101@global:i = ftgen(101, 0, 16, -2, .5, 1, .7, .6, .5, .2, .1, .1, 2, 1, .5, .4, .3, .2, .3, .5)
Tab102@global:i = ftgen(102, 0, 16, -2, .2, .1, .1, .5, 1, .7, .6, .5, 2, 1, .4, .3, .2, .3, .4, .5)

// electronic bubbles  (spring 1998)
// composed by  jacob joaquin
// e-mail

g100@global:a init 0

instr 1
  dur:i = p3
  igain:i = p4
  ipan:i = (p5 + 100) / 200
  ibw:i = p6
  bubble:i = p7
  iseed:i = p8
  attack:i = p9
  decay:i = p10

  res1:i = 925
  res2:i = 950
  res3:i = 975

  env1:k = line:k(0, dur, 10000)

  rand1:a = randh:a(10000, bubble, iseed)
  osc1:a = oscil:a(10000, rand1, 1)
  kgain:k = linseg:k(0.1, attack, igain, dur - (attack + decay), igain, decay, 0.1)

  sig1:a = reson(osc1, res1, ibw)
  sig2:a = reson(osc1, res2, ibw)
  sig3:a = reson(osc1, res3, ibw)

  gain1:a = gain(sig1, kgain)
  gain2:a = gain(sig2, kgain)
  gain3:a = gain(sig3, kgain)

  mix:a = gain1 + gain2 + gain3
  lpf1:a = butterlp(mix, 5000)
  lpf1 = butterlp(mix, 5000)

  left:a = lpf1 * (1 - ipan)
  right:a = lpf1 * ipan
  outs left / 32768, right / 32768
  g100 = g100 + lpf1
endin

instr 2
  dur:i = p3
  amp:i = p4
  attack:i = p5
  decay:i = dur - attack

  env1:k = expseg:k(0.1, attack, amp, decay, 0.1)
  osc1:a = oscil:a(env1, 440, 2)

  env2:k = line:k(500, dur, 1250)
  env3:k = expon:k(0.5, dur, 0.05)
  res:a = reson(osc1, env2, env2 * env3, 1)
  res = reson(res, env2, env2 * 0.5, 1)

  res = balance(res, osc1)

  outs res / 32768, res / 32768
endin

instr 100
  dur:i = p3

  sig:a = g100

  kfn:k = oscil1i(0, 1, dur, 100)
  kfn = kfn * 0.1

  fn2:k = oscil1i(0, 1, dur, 101)
  fn3:k = oscil1i(0, 1, dur, 102)

  rev:a = reverb(sig * kfn, fn2)
  rev2:a = reverb2(sig * kfn, fn3, 0.5)

  outs rev / 32768, rev2 / 32768
  g100 = 100
endin
</CsInstruments>
<CsScore>
// ELECTRONIC BUBBLES (SPRING 1998)
//     COMPOSED BY  JACOB JOAQUIN
// E-MAIL

// 1   2    3    4    5    6    7    8    9    10

i 1 0 40 800 0 15 200 1 15 15

i 1 30 10 650 -100 17 188 .1 5  10
i 1 30 10 650 100  16 185 .2 10 5

i 100 0 36
</CsScore>
</CsoundSynthesizer>
