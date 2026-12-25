<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-oscbnk-swarm-modern.csd: Three Voices, Thirty-Two Voices
// Stefano Cucchi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)

// By Stefano Cucchi 2020

instr 1

  cps:k = 300
  amd:k = 3
  fmd:k = 2
  pmd:k = 2.3
  ovrlap:i = p4
  iseed:i = 0.2
  l1minf:k = 1.1
  l1maxf:k = 2.3
  l2minf:k = 0.2
  l2maxf:k = 1.5
  lfomode:i = 64 + 16 + 8 + 2  // LFO1 to amplitude + LFO1 to EQ + LFO2 to frequency + LFO2 to phase
  eqminf:k = 20
  eqmaxf:k = 12000
  eqminl:k = 0.1
  eqmaxl:k = 23
  eqminq:k = 0.2
  eqmaxq:k = 2
  eqmode:i = 1
  kfn:k = 1

  a1:a = oscbnk(cps, amd, fmd, pmd, ovrlap, iseed, l1minf, l1maxf, l2minf, l2maxf, lfomode, eqminf, eqmaxf, eqminl, eqmaxl, eqminq, eqmaxq, eqmode, kfn, 2, 2, 2, 2, 2)
  declick:k = linseg:k(0, 0.3, 0.9, p3 - 0.6, 0.9, 0.3, 0)
  outs (a1 * 0.003 * declick) * 0.77, (a1 * 0.003 * declick) * 0.77

endin
</CsInstruments>
<CsScore>
i 1 0 4 3
i 1 5 4 32

e
</CsScore>
</CsoundSynthesizer>
