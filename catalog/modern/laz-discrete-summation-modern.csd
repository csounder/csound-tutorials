<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-discrete-summation-modern.csd: Discrete Summation Formula
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(1, 0, 16385, 10, 1)

opcode Blsum(amp:k, kw:k, kt:k, ka:k):a
  kn:k = int(((sr / 2) - kw) / kt)
  phw:a = phasor:a(kw)
  pht:a = phasor:a(kt)
  a1:a = tablei:a(phw, -1, 1)
  a2:a = tablei:a(phw - pht, -1, 1, 0, 1)
  a3:a = tablei:a(phw + (kn + 1) * pht, -1, 1, 0, 1)
  a4:a = tablei:a(phw + kn * pht, -1, 1, 0, 1)
  acos:a = tablei:a(pht, -1, 1, 0.25, 1)
  kpw:k = pow:k(ka, kn + 1)
  ksq:k = ka * ka
  den:a = (1 - 2 * ka * acos + ksq)
  sig:a = (a1 - ka * a2 - kpw * (a3 - ka * a4)) / den
  norm:k = sqrt((1 - ksq) / (1 - kpw * kpw))
  xout sig * amp * norm
endop

instr 1
  ka:k = linseg:k(0.05, p3 * 0.5, p7, p3 * 0.5, 0.1)  // how many partials we hear
  sig:a = Blsum(p4, p5, p5 * p6, ka)                  // p6: ratio of the two frequencies
  outall (linenr:a(sig, 0.02, 0.3, 0.01)) * 0.48
endin
</CsInstruments>
<CsScore>
i 1 0  4 .3 110 1     .9
i 1 4  4 .3 110 2     .9
i 1 8  4 .3 200 1.414 .8
i 1 12 5 .3 55  1.005 .95
e
</CsScore>
</CsoundSynthesizer>
