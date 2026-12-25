<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-deklicker-modern.csd: A Note that Never Clicks
// Søren Jakobsen. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gka@global:k init 0.0
gdur@global:i = 1.0
instr 1
  xtratim gdur
  tie:i = tival()
  gka = linsegr:k(i(gka), 2, 1, gdur, 0)
  sig:a = poscil3:a(interp(gka, 0, 1), 300, -1, -tie)
  outs sig
endin
</CsInstruments>
<CsScore>
i 1 0   -1
i 1 0.5 -1
i -1 1
e 2
</CsScore>
</CsoundSynthesizer>
