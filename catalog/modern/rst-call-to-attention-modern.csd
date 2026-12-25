<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-call-to-attention-modern.csd: A Call to Attention
// Paul Batchelor. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr = 44100
// ksmps = 441

gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gaL@global:a init 0
gaR@global:a init 0
gaL2@global:a init 0
gaR2@global:a init 0
gDlyL@global:a init 0
gDlyR@global:a init 0
instr 1
  idrop:i = random:i(0, 1)
  rel:i = 4

  jit:k = jitter(0.004, 1, 4)
  if (idrop < 0.8) then
  ipch:i = cpsmidinn(p4)
  kpch:k = ipch + (1 + jit)
  else
  pch_a:i = cpsmidinn(p4)
  pch_b:i = cpsmidinn(p4 - 0.5)
  kpch = linsegr:k(pch_a, rel, pch_b)
  kpch = kpch + (1 + jit)

  endif
  amp:i = p5 * 0.74
  ipan:i = p6
  numh:i = 4
  low:i = 0
  mul:i = 2
  kdrop:k = expsegr:k(1, rel, 0.95)
  a1:a = gbuzz(amp, kpch, numh, low, mul, gsine)
  // smooth it out
  a1 = moogvcf(a1, 2500, 0)
  // aenv madsr 5, 5, 0.8, irel
  env:a = linsegr:a(0, 5, 1, 5, 0.8, rel, 0)
  a1 = a1 * env
  aL:a, aR:a pan2 a1, ipan
  // iamp = p5
  outs aL * 2.6, aR * 2.6
  gaL = gaL + aL * 0.3
  gaR = gaR + aR * 0.3
  gDlyL = gDlyL + aL * 0.1
  gDlyR = gDlyR + aR * 0.1
endin

instr 999
  aL:a, aR:a reverbsc gaL, gaR, 0.94, 15000
  gate:a = linsegr:a(1, 6, 0)
  outs (aL * gate) * 2.6, (aR * gate) * 2.6
  gaL = 0
  gaR = 0
endin

// cloud reverb
instr 998
  aL:a, aR:a reverbsc gaL2, gaR2, 0.98, 15000
  gate:a = linsegr:a(1, 6, 0)
  outs (aL * gate) * 2.6, (aR * gate) * 2.6
  gaL2 = 0
  gaR2 = 0
endin

instr 888
  aL:a init 0
  aR:a init 0
  dlyL:i = p4
  dlyR:i = p5
  fdbkL:i = p6
  fdbkR:i = p7
  aL = delay(gDlyL + aL * fdbkL, dlyL)
  aR = delay(gDlyR + aR * fdbkR, dlyR)
  aL = moogvcf(aL, 3000, 0)
  aR = moogvcf(aR, 3000, 0)
  gate:a = linsegr:a(1, 6, 0)
  outs (aL * gate) * 2.6, (aR * gate) * 2.6
  gDlyL = 0
  gDlyR = 0
endin

instr 2
  cps:i = p4
  amp:i = p5 * 0.8
  ipan:i = p6
  anoise:a = rand:a(amp)

  aline:a = linseg:a(0, p3 * 0.5, 1, p3 * 0.5, 0)

  anoise = moogvcf(anoise, 300 + cps * aline, 0.6 * (1 - aline))
  anoise = buthp(anoise, cps - (cps * 0.2))

  anoise = anoise * aline
  aL:a, aR:a pan2 anoise, ipan
  outs anoise * 2.6, anoise * 2.6
  gaL2 = gaL2 + anoise
  gaR2 = gaR2 + anoise
endin

instr 3
  cps:i = cpsmidinn(p4) * 0.5
  cps2:i = cpsmidinn(p4 + 0.05) * 0.5
  cps3:i = cpsmidinn(p4 - 0.05) * 0.5
  amp:i = p5
  a1:a = vco2(amp, cps)
  a2:a = vco2(amp, cps2)
  a3:a = vco2(amp, cps3)

  a1 = sum:a(a1, a3, a3)
  a1 = a1 * 0.3

  env:k = linseg:k(0, 2.4, 1, 2, 0.7)

  a1 = moogvcf(a1, 1000 * env, 0.4)

  gate:a = linsegr:a(1, 3, 0)

  aL:a = a1 * gate
  aR:a = aL
  outs aL * 2.6, aR * 2.6
  gaL2 = gaL2 + aL * 0.6
  gaR2 = gaR2 + aR * 0.6
endin
</CsInstruments>
<CsScore>
t 0 70
i 1   0  5       71   0.1  0
i 1   25 5       71   0.15 1
i 1   4  5       66   0.1  0.5
i 1   21 5       66   0.15 0.6
i 1   38 5       66   0.1  0.4
i 1   8  5       64   0.1  0.1
i 1   20 5       64   0.15 0.2
i 1   32 5       64   0.1  0.3
i 1   44 5       64   0.17 0.2
i 1   12 5       75   0.1  0.9
i 1   35 5       75   0.15 0.8
i 1   14 5       78   0.1  0
i 1   34 5       78   0.15 1
i 1   16 5       68   0.1  0.5
i 1   45 5       68   0.15 0.6
i 2   10 14      1000 0.1  0
i 2   40 6.66667 1000 0.01 1
i 2   20 12      500  0.1  0.8
i 2   30 10      200  0.1  0.5
i 2   24 3       2000 0.1  0.9
i 2   38 5       900  0.1  0.1
i 999 0  36
i 998 0  36
i 888 0  36      1    1    0.8 0.6
</CsScore>
</CsoundSynthesizer>
