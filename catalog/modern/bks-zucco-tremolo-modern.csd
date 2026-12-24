<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-tremolo-modern.csd: Tremolo that Speeds Up
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 0, 1)

// Esempio Cap.3.9_tremolo

instr 1

  env:k = linseg:k(0, p3 / 2, 8, p3 / 2, 0)
  k1:k = poscil:k(0.3, env, 1)
  amp:i = p4
  freq:i = cpspch(p5)
  a1:a = poscil:a(amp * (k1 + 1), freq, 1)
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 20 .6 7.00
</CsScore>
</CsoundSynthesizer>
