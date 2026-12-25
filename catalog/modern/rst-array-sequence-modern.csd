<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-array-sequence-modern.csd: Sequence from an Array
// Victor Lazzarini and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gCombL@global:a init 0
gCombR@global:a init 0

gRvbL@global:a init 0
gRvbR@global:a init 0

gRate@global:k init 5

gSaw@global:i = ftgen(0, 0, 8192, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, 0.111)

instr 1

  gMetro@global:k = metro(gRate)
  kpattern:k[] = fillarray:k(30, 34, 37, 34)
  ndex:k init 0
  if gMetro == 1 then
  ndex += 1
  gfreq@global:k = cpsmidinn(kpattern[ndex % 4])
  endif
endin

instr 2
  kpan:k = lfo:k(0.5, 1.215, 0)
  kpan = kpan + 0.5
  env:k = expon:k(1, p3, 0.001)
  mod:a = poscil:a(env, gfreq * rnd(11))
  sig:a = poscil:a(env, gfreq, gSaw)
  sig = sig * mod
  flt:a = rezzy(sig, 2800, 190)
  SigL:a, SigR:a pan2 flt, kpan

  outs SigL * 12, SigR * 12

  vincr gCombL, SigL * 0.63
  vincr gCombR, SigR * 0.63

  vincr gRvbL, SigL * 0.63
  vincr gRvbR, SigR * 0.63

endin

instr 9
  denorm gRvbL, gRvbR
  aL:a, aR:a freeverb gRvbL, gRvbR, 0.618, 0.01235
  outs aL * 12, aR * 12
  clear gRvbL, gRvbR
endin

instr 10
  denorm gCombL, gCombR
  rvt:k = 3.20
  lpt:i = i(gRate) / 3
  a1L:a = comb(gCombL, rvt, lpt * 1.0)
  a2L:a = comb(gCombL, rvt, lpt * 0.502)
  a3L:a = comb(gCombL, rvt, lpt * 1.1)
  a1R:a = comb(gCombR, rvt, lpt * 1.01)
  a2R:a = comb(gCombR, rvt, lpt * 0.498)
  a3R:a = comb(gCombR, rvt, lpt * 1.21)
  outs (a1L + a2L + a3L) * 12, (a1R + a2R + a3R) * 12
  clear gCombL, gCombR
endin
</CsInstruments>
<CsScore>
i 1  0 20
i 2  0 20
i 9  0 20
i 10 0 20
</CsScore>
</CsoundSynthesizer>
