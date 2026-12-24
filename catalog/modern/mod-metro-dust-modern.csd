<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-metro-dust-modern.csd: Metro against Dust
// Andrea Strappa. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

instr 1  // with metro
  ciao:i = p4
  num1:k = linseg:k(p5, p3, p6)
  num2:k = linseg:k(p7, p3, p8)
  knot:k = random:k(num1, num2)

  trig:k = metro(2)
  if trig=1 then
  event "i", 3, 0, 0.5, knot
  endif

endin

instr 2  // with dust
  ciao:i = p4
  num1:k = linseg:k(p5, p3, p6)
  num2:k = linseg:k(p7, p3, p8)
  knot:k = random:k(num1, num2)

  trig:k = dust:k(1, 2)
  if trig > 0.001 then
  event "i", 3, 0, 0.5, knot
  endif

endin

instr 3
  inot:i = p4
  env:k = linenr:k(0.3, p3 * 0.5, p3 * 0.5, 0.01)
  Sig:a = vco2(env, cpsmidinn(inot))
  outall Sig
endin
</CsInstruments>
<CsScore>
i 1 0  10 0 84 96 72 84  // metro
i 2 10 10 0 84 96 72 84  // dust
</CsScore>
</CsoundSynthesizer>
