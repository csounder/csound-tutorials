<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-zucco-chorus-modern.csd: A Chorus Opcode
// Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.13.3_chorus

opcode chorus(sig:a, depth:k, rate:k):a

  k1ch:k = randi:k(depth / 2, rate, 1)
  ar1:a = vdelay(sig, depth / 2 + k1ch, 10)
  k2ch:k = randi:k(depth / 2, rate * 1.1, 0.2)
  ar2:a = vdelay(sig, depth / 2 + k2ch, 10)
  k3ch:k = randi:k(depth / 2, rate * 0.9, 0.2)
  ar3:a = vdelay(sig, depth / 2 + k3ch, 10)
  k4ch:k = randi:k(depth / 2, rate * 0.8, 0.1)
  ar4:a = vdelay(sig, depth / 2 + k4ch, 10)

  aout:a = (ar1 + ar2 + ar3 + ar4) / 4

  xout aout

endop

instr 1

  a1:a = pluck(0.9, 110, 440, 0, 1)

  depth:k = 3
  rate:k = 5

  afx:a = chorus(a1, depth, rate)

  outs afx, afx

endin
</CsInstruments>
<CsScore>
i 1 0 4
</CsScore>
</CsoundSynthesizer>
