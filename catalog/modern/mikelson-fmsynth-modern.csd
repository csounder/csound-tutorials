<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-fmsynth-modern.csd: FM Synth with rezzy
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 65536, 10, 1, .5, .333, .25, .2)
Tab3@global:i = ftgen(3, 0, 65536, 10, 1, .05, .03, .02)
Tab10@global:i = ftgen(10, 0, 1024, -7, 1, 1024, 1)

zakinit 50, 50

instr 5

  dur:i = p3
  amp:i = p4
  rate:i = p5
  tab1:i = p6
  ioutch:i = p7

  klfo:k = oscil:k(amp, rate / dur, tab1)
  zkw klfo, ioutch

endin

instr 10

  dur:i = p3 + 0.2
  p3 = p3 + 0.2
  amp:i = p4
  fqc:i = cpspch(p5)
  tab1:i = p6
  actch:i = p7

  act1:k = zkr(actch)

  atk1:i = 0.04
  dec1:i = 0.2
  dl1:i = 0.8
  sl1:i = 0.6
  rel1:i = 0.2

  atk2:i = 0.2
  dec2:i = 0.2
  dl2:i = 0.4
  sl2:i = 0.1
  rel2:i = 0.2

  atk3:i = 0.1
  dec3:i = 0.1
  dl3:i = 0.8
  sl3:i = 0.6
  rel3:i = 0.2

  atk4:i = 0.01
  dec4:i = 0.1
  dl4:i = 0.1
  sl4:i = 0.01
  rel4:i = 0.1

  atk5:i = 0.01
  dec5:i = 0.1
  dl5:i = 0.05
  sl5:i = 0.001
  rel5:i = 0.2

  atk6:i = 0.01
  dec6:i = 0.1
  dl6:i = 0.5
  sl6:i = 0.1
  rel6:i = 0.1

  ifa:i = 1
  op1:a init 0
  op2:a init 0
  op3:a init 0

  env1:k = linseg:k(0, atk1, 1, dec1, dl1, dur - atk1 - dec1 - rel1, sl1, rel1, 0)
  env2:k = linseg:k(0, atk2, ifa, dec2, dl2 * ifa, dur - atk2 - dec2 - rel2, sl2 * ifa, rel2, 0)
  env3:k = linseg:k(0, atk3, ifa, dec3, dl3 * ifa, dur - atk3 - dec3 - rel3, sl3 * ifa, rel3, 0)
  env4:k = linseg:k(0, atk4, ifa, dec4, dl4 * ifa, dur - atk4 - dec4 - rel4, sl4 * ifa, rel4, 0)
  env5:k = linseg:k(0, atk5, ifa, dec5, dl5 * ifa, dur - atk5 - dec5 - rel5, sl5 * ifa, rel5, 0)
  env6:k = linseg:k(0, atk6, ifa, dec6, dl6 * ifa, dur - atk6 - dec6 - rel6, sl6 * ifa, rel6, 0)

  // Amp            Fqc   Car                    Mod                 Env      Table Phase
  op3 = foscil(env5 * 3, fqc, (1 + op2 * 2) * 2.5, (1 + op1 * 3) * 0.5, env6 * 4, tab1)
  op2 = foscil(env3 * act1, fqc, 2, (1 + op3 * 3) * 4, env4 * 4, tab1)
  op1 = foscil(env1, fqc, 1 + op3, (1 + op2) * 0.333 * act1, env2 * 6, tab1)

  aout:a = rezzy(op1, 100 + env2 * 500 + op2 * 20, 10)

  outs aout * amp, aout * amp

endin

instr 11

  dur:i = p3 + 0.2
  p3 = p3 + 0.2
  amp:i = p4
  fqc:i = cpspch(p5)
  tab1:i = p6
  actch:i = p7
  ipan:i = p8

  act1:k = zkr(actch)

  atk1:i = 2.4
  dec1:i = 2.2
  dl1:i = 0.8
  sl1:i = 0.6
  rel1:i = 1.2

  atk2:i = 1.2
  dec2:i = 1.2
  dl2:i = 0.4
  sl2:i = 0.1
  rel2:i = 1.2

  atk3:i = 1.1
  dec3:i = 1.1
  dl3:i = 0.8
  sl3:i = 0.6
  rel3:i = 0.2

  atk4:i = 0.1
  dec4:i = 0.1
  dl4:i = 0.1
  sl4:i = 0.01
  rel4:i = 0.1

  atk5:i = 0.1
  dec5:i = 0.1
  dl5:i = 0.05
  sl5:i = 0.01
  rel5:i = 0.2

  atk6:i = 0.1
  dec6:i = 0.1
  dl6:i = 0.5
  sl6:i = 0.1
  rel6:i = 0.1

  ifa:i = 1
  op1:a init 0
  op2:a init 0
  op3:a init 0

  env1:k = linseg:k(0, atk1, 1, dec1, dl1, dur - atk1 - dec1 - rel1, sl1, rel1, 0)
  env2:k = linseg:k(0, atk2, ifa, dec2, dl2 * ifa, dur - atk2 - dec2 - rel2, sl2 * ifa, rel2, 0)
  env3:k = linseg:k(0, atk3, ifa, dec3, dl3 * ifa, dur - atk3 - dec3 - rel3, sl3 * ifa, rel3, 0)
  env4:k = linseg:k(0, atk4, ifa, dec4, dl4 * ifa, dur - atk4 - dec4 - rel4, sl4 * ifa, rel4, 0)
  env5:k = linseg:k(0, atk5, ifa, dec5, dl5 * ifa, dur - atk5 - dec5 - rel5, sl5 * ifa, rel5, 0)
  env6:k = linseg:k(0, atk6, ifa, dec6, dl6 * ifa, dur - atk6 - dec6 - rel6, sl6 * ifa, rel6, 0)

  anz:a = rand:a(1 / 10)
  fnz:a = butterbp(anz, fqc / 2 / act1, fqc / 2 / act1 / 200)

  // Amp            Fqc   Car                    Mod                 Env      Table Phase
  op3 = foscil(env5 * 3, fqc, (1 + op2 * 2) * 2.5, (1 + op1 * 3) * 0.5 + fnz, env6 * 4, tab1)
  op2 = foscil(env3 * act1, fqc, 2, (1 + op3 * 3) * 4, env4 * 4, tab1)
  op1 = foscil(env1, fqc, 1 + op3, (1 + op2) * 0.333 * act1, env2 * 6, tab1)

  aout:a = rezzy(op1, 200 + env2 * 900 + op2 * 50, 40)

  outs (aout + fnz) * amp * sqrt(ipan), (aout + fnz) * amp * sqrt(1 - ipan)

endin

instr 12

  dur:i = p3 + 0.1
  p3 = p3 + 0.1
  iamp:i = p4
  fqc:i = cpspch(p5)
  tab1:i = p6
  actch:i = p7
  ipan:i = p8

  act1:k = zkr(actch)

  atk1:i = 0.04
  dec1:i = 0.1
  dl1:i = 0.8
  sl1:i = 0.6
  rel1:i = 0.2

  atk2:i = 0.02
  dec2:i = 0.1
  dl2:i = 0.4
  sl2:i = 0.1
  rel2:i = 0.2

  atk3:i = 0.01
  dec3:i = 0.1
  dl3:i = 0.8
  sl3:i = 0.6
  rel3:i = 0.2

  atk4:i = 0.01
  dec4:i = 0.1
  dl4:i = 0.1
  sl4:i = 0.01
  rel4:i = 0.1

  atk5:i = 0.01
  dec5:i = 0.1
  dl5:i = 0.05
  sl5:i = 0.01
  rel5:i = 0.2

  atk6:i = 0.01
  dec6:i = 0.1
  dl6:i = 0.5
  sl6:i = 0.1
  rel6:i = 0.1

  ifa:i = 1
  op1:a init 0
  op2:a init 0
  op3:a init 0

  env1:k = linseg:k(0, atk1, 1, dec1, dl1, dur - atk1 - dec1 - rel1, sl1, rel1, 0)
  env2:k = linseg:k(0, atk2, ifa, dec2, dl2 * ifa, dur - atk2 - dec2 - rel2, sl2 * ifa, rel2, 0)
  env3:k = linseg:k(0, atk3, ifa, dec3, dl3 * ifa, dur - atk3 - dec3 - rel3, sl3 * ifa, rel3, 0)
  env4:k = linseg:k(0, atk4, ifa, dec4, dl4 * ifa, dur - atk4 - dec4 - rel4, sl4 * ifa, rel4, 0)
  env5:k = linseg:k(0, atk5, ifa, dec5, dl5 * ifa, dur - atk5 - dec5 - rel5, sl5 * ifa, rel5, 0)
  env6:k = linseg:k(0, atk6, ifa, dec6, dl6 * ifa, dur - atk6 - dec6 - rel6, sl6 * ifa, rel6, 0)

  anz:a = rand:a(1 / 2)
  fnz:a = butterbp(anz, fqc / 2 / act1, fqc / 2 / act1 / 200)

  // Amp            Fqc   Car                    Mod                 Env      Table Phase
  op3 = foscil(env5 * 3, fqc, (1 + op2 * 2) * 2.5, (1 + op1 * 3) * 0.5, env6 * 4, tab1)
  op2 = foscil(env3 * act1, fqc, 2, (1 + op3 * 3) * 4, env4 * 4, tab1)
  op1 = foscil(env1, fqc, 1 + op3, (1 + op2) * 0.333 * act1, env2 * 6, tab1)

  aout:a = rezzy(op1, 150 + env2 * 400 + op2 * 10, 20)

  aamp:a = linseg:a(0, 0.005, iamp, dur - 0.01, iamp, 0.005, 0)
  outs aout * sqrt(ipan) * aamp, aout * sqrt(1 - ipan) * aamp

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp Rate Table OutCh
i 5 0   8   1   1    10    1

//   Sta Dur Amp  Pitch Table AccentCh
i 10 0.0 .4  .458 7.00  1     1
i 10 +   .2  .    7.07  .     .
i 10 .   .4  .    6.10  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .2  .    7.05  .     .
i 10 .   .4  .    6.10  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .2  .    7.07  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .2  .    8.00  .     .
i 10 .   .2  .    8.00  .     .
i 10 .   .2  .    8.00  .     .
i 10 .   .4  .458 7.00  1     1
i 10 .   .2  .    7.07  .     .
i 10 .   .4  .    6.10  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .2  .    7.05  .     .
i 10 .   .4  .    6.10  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .2  .    7.07  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .4  .    7.00  .     .
i 10 .   .2  .    8.00  .     .
i 10 .   .2  .    8.00  .     .
i 10 .   .2  .    8.00  .     .
</CsScore>
</CsoundSynthesizer>
