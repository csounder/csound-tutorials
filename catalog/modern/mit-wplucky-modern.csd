<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-wplucky-modern.csd: Plucky
// White. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// plucky.orc

// p6           =         amp

instr 1
  i1:i = cpspch(p5)
  k1:k = i1
  k2:k = linen:k(p6, 0.05, p3, p3 - 0.05)  // p6 is amp
  k3:k = randh:k(i1 / 10, 5 / p3, -0.2)
  a1:a = pluck(k2, k1 + k3, i1, 0, 1)

  outs a1, a1
endin
</CsInstruments>
<CsScore>
i 1 0 .1 0 9.02 .687
i 1 + .2 . 8.09 .275
i 1 + .3 . 8.04 .549
i 1 + .4 . 7.05 .412
i 1 + .2 . 6.08 .824
i 1 + .1 . 5.06 1.1
i 1 + .2 . 4.03 .412
e
</CsScore>
</CsoundSynthesizer>
