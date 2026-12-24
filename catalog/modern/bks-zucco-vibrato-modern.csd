<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-vibrato-modern.csd: Five Kinds of Vibrato
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.3.8_vibrato

instr 1

  kvibrato:k = oscili:k(3, 2, 1)
  amp:i = p4
  freq:i = cpspch(p5)
  a1:a = vco2(amp, freq + kvibrato, 0, 0.8)
  outall a1

endin

instr 2

  kvibrato:k = lfo:k(4, 0.7)
  amp:i = p4
  freq:i = cpspch(p5)
  a1:a = vco2(amp, freq + kvibrato, 0, 0.8)
  outall a1

endin

instr 3

  kvibrato:k = jitter(6, 0.1, 8)
  amp:i = p4
  freq:i = cpspch(p5)
  a1:a = pluck(amp, freq + kvibrato, 220, 0, 1)
  outall a1

endin

instr 4

  kvibrato:k = jitter2(6, 0.5, 4, 0.1, 22, 0.3, 12)
  amp:i = p4
  freq:i = cpspch(p5)
  a1:a = pluck(amp, freq + kvibrato, 220, 0, 1)
  outall a1

endin

instr 5

  kvibrato:k = jspline:k(5, 1, 8)
  amp:i = p4
  freq:i = cpspch(p5)
  a1:a = pluck(amp, freq + kvibrato, 220, 0, 1)
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 4 .6 8.00
s
i 2 0 4 .6 8.00
s
i 3 0 4 .6 8.00
s
i 4 0 4 .6 8.00
s
i 5 0 4 .6 8.00
s
</CsScore>
</CsoundSynthesizer>
