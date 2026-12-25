<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-expressive-dynamics-modern.csd: Expressive Dynamics
// Steven Yi. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// chn_k("dynamics", 3, 0)
// chn_k("dynamics2", 3, 0)
// gkdyn init 0.25

instr 1
  Schan:S = p4
  chnset(p5, Schan)
  // gkdyn init p5
  turnoff
endin

instr 2
  val:k = line(p5, p3, p6)
  Schan:S = p4
  chnset(val, Schan)
  // gkdyn = kval
endin

instr 100

  pch:i = cps2pch(p4, 12)
  articulation:i = p5
  dyn:k = chnget("dynamics")
  // kdyn = gkdyn

  env:a = transegr(0, 0.1, 2, 1, 0.5, -2, 0)

  sig:a = vco2(1.0, pch, 10)
  sig += vco2(0.5, pch * 2)
  sig = moogladder(sig, 500 + (2000 * env * dyn), 0.25)

  sig *= env * dyn * 2 / 3

  outs sig, sig

endin

instr 101

  pch:i = cps2pch(p4, 12)
  articulation:i = p5
  dyn:k = chnget:k("dynamics2")
  // kdyn = gkdyn

  env:a = transegr(0, 0.1, 2, 1, 0.5, -2, 0)

  sig:a = vco2(1.0, pch)
  sig += vco2(0.5, pch * 2)
  sig = moogladder(sig, 1000 + (3000 * env * dyn), 0.25)

  sig *= env * dyn * 2 / 3

  outs sig, sig

endin
</CsInstruments>
<CsScore>
// i1 0 0.1 "dynamics" 0.25

i 100 0 0.25 8.00 0
i 100 + 0.25 8.03 0
i 100 + 0.25 8.00 0
i 100 + 0.25 8.03 0
i 100 + 0.5  8.00 0
i 100 + 0.5  8.03 0
i 100 + 0.5  8.07 0
i 100 + 4.0  9.00 0

i 101 1.0 5.5 7.00 0
i 101 1.5 5.0 7.07 0

i 2 0   1.0 "dynamics" 0.25 0.1
i 2 1.0 1.5 "dynamics" 0.1  0.5
i 2 2.5 4.0 "dynamics" 0.5  0.05

i 2 1.0 2.5 "dynamics2" 0.05 0.25
i 2 3.5 2.0 "dynamics2" 0.25 0.05
</CsScore>
</CsoundSynthesizer>
