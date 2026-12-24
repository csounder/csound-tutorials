<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-powershape-modern.csd: Bend a Sine with a Power
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.7.8_powershape

instr 1

  shape:k = linseg:k(p5, p3 / 2, p6, p3 / 2, p5)
  osc:a = oscili:a(0.5, cpspch(p4), 1)
  aout:a = powershape(osc, shape)
  outall aout * 1.800e-05

endin
</CsInstruments>
<CsScore>
i 1 0 22 6.00 0.1 2.3
</CsScore>
</CsoundSynthesizer>
