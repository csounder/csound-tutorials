<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j505-modern.csd: Study 5.5: Sequencer with Pan and Pulse Width
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab100@global:i = ftgen(100, 0, 8, -2, 7.00, 7.03, 7.02, 7.06, 7.05, 7.09, 7.08, 7.12)
Tab101@global:i = ftgen(101, 0, 4, -2, 6.04, 6.08, 6.11, 7.04)
Tab200@global:i = ftgen(200, 0, 8192, -7, 0, 4096, 1, 4096, 0)
Tab201@global:i = ftgen(201, 0, 256, -5, .001, 64, 1, 192, .001)
Tab300@global:i = ftgen(300, 0, 8, -2, 2, 1, 2, 1, 1, 2, 0, 1)
Tab301@global:i = ftgen(301, 0, 4, -2, 2, 1, 1, 1)
Tab302@global:i = ftgen(302, 0, 8, -2, 2, 0, 1, 0, 1, 0, 2, 0)
Tab400@global:i = ftgen(400, 0, 8, -2, 1, 0, 1, .25, .75, 0, .5, .25)
Tab500@global:i = ftgen(500, 0, 8192, -7, 1, 8192, 0)
Tab501@global:i = ftgen(501, 0, 8192, -7, 1, 4096, 0, 4096, 1)

instr 1

  dur:i = p3
  amp:i = p4
  wave:i = p5
  fpch:i = p6
  fenv:i = p7
  facc:i = p8
  fpan:i = p9
  fpwm:i = p10

  length:i = ftlen(fpch)
  lenv:i = ftlen(fenv)
  lpwm:i = ftlen(fpwm)

  aclock:a = phasor:a(1 / dur)
  kclock:k = downsamp(aclock)

  tpch:k = table:k(kclock * length, fpch, 0, 0, 1)
  tenv:a = table:a(aclock * lenv * length, fenv, 0, 0, 1)
  tacc:a = table:a(aclock * length, facc, 0, 0, 1)
  tpan:a = table:a(aclock * length, fpan, 0, 0, 1)
  tpwm:k = table:k(kclock * lpwm * length, fpwm, 0, 0, 1)

  pch:k = cpspch(tpch)
  vco1:a = vco(1, pch, wave, tpwm, 1, 1 / (cpspch(7.00)))
  avco2:a = vco(1, pch * 0.994, wave, tpwm, 1, 1 / (cpspch(7.00)))
  avco:a = (vco1 + avco2) * 0.5 * amp * tenv * tacc

  gate:a = linseg:a(0, 0.015625, 1, dur - 0.03125, 1, 0.015625, 0)
  outs avco * (sqrt(1 - tpan)) * gate, avco * sqrt(tpan) * gate
endin
</CsInstruments>
<CsScore>
t 0 90

i 1 0 4 .192 2 101 200 301 400 501
i 1 + 2 .192 . 100 200 300 .   500
i 1 + 4 .192 . 101 201 301 .   .
i 1 + 2 .192 . 100 201 300 .   501
i 1 + 2 .192 . 100 201 302 .   .

e
</CsScore>
</CsoundSynthesizer>
