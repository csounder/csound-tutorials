<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-supersaw-modern.csd: Hypersaw
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.13.1_Hipersaw

instr 1

  amp:i = p4

  detune:k = p6

  rnd1:k = poscil:k(detune, 0.1, 1)
  rnd2:k = poscil:k(detune, 0.2, 1)
  rnd3:k = poscil:k(detune, 0.3, 1)
  rnd4:k = poscil:k(detune, 0.4, 1)
  rnd5:k = poscil:k(detune, 0.5, 1)

  a1:a = vco2(amp, p5, 0)
  a2:a = vco2(amp, p5 + detune, 0)
  a3:a = vco2(amp, p5 + (detune + rnd1) * 0.1, 0)
  a4:a = vco2(amp, p5 + (detune + rnd2) * 0.1, 0)
  a5:a = vco2(amp, p5 + (detune + rnd3) * 0.1, 0)
  a6:a = vco2(amp, p5 + (detune + rnd4) * 0.1, 0)
  a7:a = vco2(amp, p5 + (detune + rnd5) * 0.1, 0)

  asum:a = sum:a(a1, a2, a3, a4, a5, a6, a7)

  cut:k = p7
  reso:k = p8

  filt:a = moogladder(asum, cut, reso)

  aout:a = clip(filt, 0, 0.9)

  env:k = adsr:k(0.1, 0.3, 1, 0)

  outall aout * env

endin
</CsInstruments>
<CsScore>
i 1 0 5 .6 120 5 12000 .82
</CsScore>
</CsoundSynthesizer>
