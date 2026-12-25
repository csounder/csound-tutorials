<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-infinity-modern.csd: Infinity Study
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sine wave
g_sine@global:i = ftgen(999, 0, 2^18, 10, 1)

// tanh function
g_tanh@global:i = ftgen(2, 0, 16385, "tanh", -157, 157, 0)

// global audio output busses
g_main_out_1@global:a init 0
g_main_out_2@global:a init 0

instr Tone0
  dur:i = p3
  amp:i = ampdb(p4)
  ipan:i = p5
  base:i = p6

  env:k = linenr(amp, 2, 2, 0.1)
  a1:a = poscil3(env, base, 999)

  dst:k = linenr(amp * 0.07, 2, 2, 0.1)
  ad1:a = dcblock2(distort(a1, dst, g_tanh))

  a1L:a, a1R:a pan2 (a1 * 0.5) + (ad1 * 0.03), ipan

  outL:a = a1L
  outR:a = a1R

  g_main_out_1 = g_main_out_1 + outL
  g_main_out_2 = g_main_out_2 + outR
endin

instr Tone
  dur:i = p3
  amp:i = ampdb(p4)
  ipan:i = p5
  base:i = p6
  mul:i = p7

  // prints("iamp=%f imul=%f\n", iamp, imul)
  if (mul == 0) then
  mul = 1
  elseif (mul < 0) then
  mul -= 1
  else
  mul += 1
  endif

  amp *= 1 / abs(mul)
  // prints("\niamp=%f imul=%f dur=%f\n", iamp, imul, idur)

  if (mul < 0) then
  mul = 1 / abs(mul)
  endif
  cps:i = base * mul
  if (cps < 48) then
  cps *= 2
  endif

  // prints("base=%f mult=%f cps=%f amp=%f\n", ibase, imul, icps, iamp)

  env:k = linen(amp, 2, dur, 2)
  a1:a = poscil3(env, cps, 999)

  dst:k = linen(amp * 0.07, 4, dur, 4)
  ad1:a = dcblock2(distort(a1, dst, g_tanh))

  a1L:a, a1R:a pan2 (a1 * 0.5) + (ad1 * 0.03), ipan

  outL:a = a1L
  outR:a = a1R

  g_main_out_1 = g_main_out_1 + outL
  g_main_out_2 = g_main_out_2 + outR
endin

instr Ender
  // prints("\nGoodbye\n")
  turnoff2(nstrnum("Tone0"), 8, 1)
  turnoff2(nstrnum("Output"), 8, 1)
endin

instr Output
  xtratim (3)
  a1:a = g_main_out_1
  a2:a = g_main_out_2

  iv1:i = 0.4  // efx level
  iv2:i = 0.6  // clean level
  aL:a, aR:a reverbsc a1, a2, 0.7, sr / 4, sr, 0.1, 0
  outs ((aL * iv1) + (a1 * iv2)) * 8.7, ((aR * iv1) + (a2 * iv2)) * 8.7

  // out(a1, a2)

  g_main_out_1 = 0
  g_main_out_2 = 0
endin
</CsInstruments>
<CsScore>
t 0 60

i "Output" 0 -1
i "Tone0"  0 -1 -18 0.5 240

i "Ender" ^+10 1

e
</CsScore>
</CsoundSynthesizer>
