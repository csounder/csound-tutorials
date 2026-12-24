<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-bll-modern.csd: Risset's Bell with Eleven Phasors
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab2@global:i = ftgen(2, 0, 1025, 5, 1, 1025, .0001)
Tab3@global:i = ftgen(3, 0, 1025, 7, 1, 700, 1, 200, .6, 100, .2, 25, 0)

instr 1

  lev1:i = p4
  lev2:i = p4 * 0.67
  lev3:i = p4
  lev4:i = p4 * 1.8
  lev5:i = p4 * 2.67
  lev6:i = p4 * 1.67
  lev7:i = p4 * 1.46
  lev8:i = p4 * 1.33
  lev9:i = p4 * 1.33
  lev10:i = p4
  lev11:i = p4 * 1.33

  id:i = 120
  id1:i = id
  id2:i = id * 0.9
  id3:i = id * 0.65
  id4:i = id * 0.55
  id5:i = id * 0.325
  id6:i = id * 0.35
  id7:i = id * 0.25
  id8:i = id * 0.2
  id9:i = id * 0.15
  d10:i = id * 0.1
  d11:i = id * 0.075

  ir1:i = p5 * 0.56
  ir2:i = p5 * 0.56 + 1
  ir3:i = p5 * 0.92
  ir4:i = p5 * 0.92 + 1.7
  ir5:i = p5 * 1.19
  ir6:i = p5 * 1.7
  ir7:i = p5 * 2.0
  ir8:i = p5 * 2.74
  ir9:i = p5 * 3.0
  r10:i = p5 * 3.76
  r11:i = p5 * 4.07

  asum:a = a(0)
osc1:
  timout id1, 999, osc2
  k1:k = phasor:k(1 / id1)
  env:k = table:k(k1, 3, 1)
  amp1:k = table:k(k1, 2, 1)
  a1:a = oscil:a(amp1 * lev1 * env, ir1, 1)
  asum = a1
osc2:
  timout id2, 999, osc3
  k2:k = phasor:k(1 / id2)
  env = table:k(k2, 3, 1)
  amp2:k = table:k(k2, 2, 1)
  a2:a = oscil:a(amp2 * lev2 * env, ir2, 1)
  asum = asum + a2
osc3:
  timout id3, 999, osc4
  k3:k = phasor:k(1 / id3)
  env = table:k(k3, 3, 1)
  amp3:k = table:k(k3, 2, 1)
  a3:a = oscil:a(amp3 * lev3 * env, ir3, 1)
  asum = asum + a3
osc4:
  timout id4, 999, osc5
  k4:k = phasor:k(1 / id4)
  env = table:k(k4, 3, 1)
  amp4:k = table:k(k4, 2, 1)
  a4:a = oscil:a(amp4 * lev4 * env, ir4, 1)
  asum = asum + a4
osc5:
  timout id5, 999, osc6
  k5:k = phasor:k(1 / id5)
  env = table:k(k5, 3, 1)
  amp5:k = table:k(k5, 2, 1)
  a5:a = oscil:a(amp5 * lev5 * env, ir5, 1)
  asum = asum + a5
osc6:
  timout id6, 999, osc7
  k6:k = phasor:k(1 / id6)
  env = table:k(k6, 3, 1)
  amp6:k = table:k(k6, 2, 1)
  a6:a = oscil:a(amp6 * lev6 * env, ir6, 1)
  asum = asum + a6
osc7:
  timout id7, 999, osc8
  k7:k = phasor:k(1 / id7)
  env = table:k(k7, 3, 1)
  amp7:k = table:k(k7, 2, 1)
  a7:a = oscil:a(amp7 * lev7 * env, ir7, 1)
  asum = asum + a7
osc8:
  timout id8, 999, osc9
  k8:k = phasor:k(1 / id8)
  env = table:k(k8, 3, 1)
  amp8:k = table:k(k8, 2, 1)
  a8:a = oscil:a(amp8 * lev8 * env, ir8, 1)
  asum = asum + a8
osc9:
  timout id9, 999, osc10
  k9:k = phasor:k(1 / id9)
  env = table:k(k9, 3, 1)
  amp9:k = table:k(k9, 2, 1)
  a9:a = oscil:a(amp9 * lev9 * env, ir9, 1)
  asum = asum + a9
osc10:
  timout d10, 999, osc11
  k10:k = phasor:k(1 / d10)
  env = table:k(k10, 3, 1)
  amp10:k = table:k(k10, 2, 1)
  a10:a = oscil:a(amp10 * lev10 * env, r10, 1)
  asum = asum + a10
osc11:
  timout d11, 999, end
  k11:k = phasor:k(1 / d11)
  env = table:k(k11, 3, 1)
  amp11:k = table:k(k11, 2, 1)
  a11:a = oscil:a(amp11 * lev11 * env, r11, 1)
  asum = asum + a11
end:
  outall asum / 11

endin
</CsInstruments>
<CsScore>
i 1 0 20 .854 220
e
</CsScore>
</CsoundSynthesizer>
