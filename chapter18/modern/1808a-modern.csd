<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1808a-modern.csd: A Probability Mask
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine

lowest@global:k = init(0)
highest@global:k = init(0)

instr 1826                                   // the mask: two curves for the whole piece
  lowest = linseg(0, p3 * 0.4, 0.5, p3 * 0.3, 0.5, p3 * 0.3, 0.1)
  highest = linseg(0.1, p3 * 0.4, 0.9, p3 * 0.3, 0.55, p3 * 0.3, 1)
endin

instr 1827                                   // twelve notes a second, inside the mask
  place:k = 0.5 + rand:k(0.5, 0.3)           // from 0 to 1
  place = place * (highest - lowest) + lowest
  schedkwhen(metro(12), 0, 0, 1828, 0, 0.3, p4, 6 + 4 * place, place)
endin

instr 1828                                   // one note
  env:k = expseg(p4, p3, 0.0005)
  tone:a = foscili(env, cpsoct(p5), 1, 1, 1 + p6 * 2, Sine)
  outch(1, tone * sqrt(1 - p6), 2, tone * sqrt(p6))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1826  0     20
//ins   strt  dur   amp
i 1827  0     19.6  .25
</CsScore>
</CsoundSynthesizer>
