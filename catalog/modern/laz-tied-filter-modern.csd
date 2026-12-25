<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-tied-filter-modern.csd: Tied Notes Through One Filter
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  tie:i = tival()
  tigoto dur
env:
  ist:i = p2
  idur:i = abs(p3)
  k1:k = linen:k(1, 0.2, idur, 2)
dur:
  if tie == 0 igoto osc
  end:i = idur + ist - p2
  p3 = end > 0 ? end : 0
osc:
  a1:a = vco2(p4 * k1, cpspch(p5), 0, tie)
  a2:a = moogladder(a1, 1000 + k1 * 3000, 0.7, tie)
  outall (a2 * linenr(1, 0.01, 0.1, 0.01)) * 4.1
endin
</CsInstruments>
<CsScore>
i 1 0 -6 .4 8.00
i 1 2 -1 .4 8.07
i 1 3 -1 .4 8.06
i 1 4 1  .4 8.05
i 1 6 -6 .4 7.00
i 1 7 -1 .4 7.10
i 1 8 -1 .4 7.03
i 1 9 3  .4 7.07
e
</CsScore>
</CsoundSynthesizer>
