<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// brandt-stanford-modern.csd: Gated Voice in a Large Reverb
// Brandt. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

instr 9
  dur:i = p3
  iamp:i = p4
  fileno:i = p5
  skiptime:i = p6
  attack:i = p7
  irelease:i = p8
  ipan:i = p9  // 1 = left, .5 = center, 0 = right
  rvbgain:i = p10

  kamp:k = linen:k(iamp, attack, dur, irelease)
  sig:a = soundin(fileno, skiptime, 4)
  rampsig:a = kamp * sig

  outl:a = rampsig * ipan
  outr:a = rampsig * (1 - ipan)

  ga2 = outl * p10
  ga1 = outr * p11

  outs outl, outr

endin

instr 99       // accepts global outputs and adds reverb

  revfactor:i = p4
  lowpass:i = 9000
  outputscale:i = p5

  del1:i = 1237.000 / sr
  del2:i = 1381.000 / sr
  del3:i = 1607.000 / sr
  del4:i = 1777.000 / sr
  del5:i = 1949.000 / sr
  del6:i = 2063.000 / sr
  del7:i = 307.000 / sr
  del8:i = 97.000 / sr
  del9:i = 71.000 / sr
  del10:i = 53.000 / sr
  del11:i = 47.000 / sr
  del12:i = 37.000 / sr
  del13:i = 31.000 / sr

  csc1:i = 0.822 * revfactor
  csc2:i = 0.802 * revfactor
  csc3:i = 0.773 * revfactor
  csc4:i = 0.753 * revfactor
  csc5:i = 0.753 * revfactor
  csc6:i = 0.753 * revfactor

  csc7:i = 0.7 * revfactor

  comb1:a = comb(ga1, csc1, del1)
  comb2:a = comb(ga1, csc2, del2)
  comb3:a = comb(ga1, csc3, del3)
  comb4:a = comb(ga1, csc4, del4)
  comb5:a = comb(ga1, csc5, del5)
  comb6:a = comb(ga1, csc6, del6)

  comball:a = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1:a = alpass(comball, csc7, del7)
  llp2:a = alpass(llp1, csc7, del8)
  llp3:a = alpass(llp2, csc7, del9)
  low:a = tone(llp3, lowpass)
  llp4:a = alpass(low, csc7, del10)
  llp5:a = alpass(llp4, csc7, del12)
  revout1:a = llp5 * outputscale

  comb1 = comb(ga2, csc1, del1)
  comb2 = comb(ga2, csc2, del2)
  comb3 = comb(ga2, csc3, del3)
  comb4 = comb(ga2, csc4, del4)
  comb5 = comb(ga2, csc5, del5)
  comb6 = comb(ga2, csc6, del6)

  comball = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1 = alpass(comball, csc7, del7)
  llp2 = alpass(llp1, csc7, del8)
  llp3 = alpass(llp2, csc7, del9)
  low = tone(llp3, lowpass)
  llp4 = alpass(low, csc7, del10)
  llp6:a = alpass(llp4, csc7, del13)
  revout2:a = llp6 * outputscale

  outs revout1, revout2

  ga1 = 0
  ga2 = 0

endin
</CsInstruments>
<CsScore>
//ins strt dur rvbtime rvbreturn
i 99  0    25  2.1     .4
//ins strt dur amp snd# skip atk rel blnce(0-1) rvbLsnd rvbRsnd
i 9   0    3   1   5    0    0   .1  .5         .2      .3
i 9   +    .   .   5    0    0   .1  0          .3      .4
i 9   +    .   .   5    0    0   .1  1          .4      .1
i 9   +    .   .   5    0    0   .1  0          .1      .3
i 9   +    .   .   5    0    0   .1  .3         .3      .4
i 9   +    .   .   5    0    0   .1  .8         .3      .2
e
</CsScore>
</CsoundSynthesizer>
