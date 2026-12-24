<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-j501-modern.csd: Study 5.1: Sequencer
// Jacob Joaquin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab100@global:i = ftgen(100, 0, 8, -2, 7.00, 7.03, 7.02, 7.06, 7.05, 7.09, 7.08, 7.12)

instr 1

  dur:i = p3
  amp:i = p4
  wave:i = p5
  fpch:i = p6

  length:i = ftlen(fpch)

  aclock:a = phasor:a(1 / dur)
  kclock:k = downsamp(aclock)

  tpch:k = table:k(kclock * length, fpch, 0, 0, 1)

  pch:k = cpspch(tpch)
  vco1:a = vco(1, pch, wave, 0.5, 1, 1 / (cpspch(7.00)))
  avco2:a = vco(1, pch * 0.994, wave, 0.5, 1, 1 / (cpspch(7.00)))
  avco:a = (vco1 + avco2) * 0.5 * amp

  gate:a = linseg:a(0, 0.015625, 1, dur - 0.03125, 1, 0.015625, 0)
  outs avco * gate, avco * gate
endin
</CsInstruments>
<CsScore>
t 0 90

i 1 0 4 .305 2 100
i 1 + 2 .305 1 100
i 1 + 2 .305 1 100

e
</CsScore>
</CsoundSynthesizer>
