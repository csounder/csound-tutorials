<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-leaky-noise-modern.csd: A Leaky Integrator
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Leaky(sig:a, fac:k):a
  setksmps 1
  asum:a init 0
  asum = sig + asum * fac
  xout asum
endop

instr 1
  a1:a = rand:a(p4)
  fac:k = limit(line:k(0.2, p3, 0.998), 0, 0.998)
  outall (Leaky(a1, fac) * linenr:a(1, 0.05, 0.3, 0.01) * (1 - fac + 0.03) * 6) * 0.56
endin
</CsInstruments>
<CsScore>
i 1 0 12 .25
e
</CsScore>
</CsoundSynthesizer>
