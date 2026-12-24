<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-adsr-with-ktrig-modern.csd: An ADSR Written as an Opcode
// Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode ADSR(kmax:k, att:i, dec:i, sus:k, rel:i, trig:k):k
  xtratim rel
  time:k init 0
  kv:k init 0
  per:i = 1 / kr
  if (trig == 1) then
  time = time + per
  if time < att then
  kt:k = att
  kv = kmax
  else
  kt = dec
  kv = sus
  endif
  else
  kt = rel / 8
  kv = 0
  time = 0
  endif
  env:k = portk(kv, kt)
  xout env
endop
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  trig:k = (release() == 1 ? 0 : 1)
  att1:i = 0.01
  dec1:i = 0.1
  sus1:i = 0.8
  rel1:i = 0.1
  env1:k = ADSR(p4, att1, dec1, sus1, rel1, trig)
  att2:i = 0.1
  dec2:i = 0.2
  sus2:i = 0.4
  rel2:i = 0.05
  env2:k = ADSR(1, att2, dec2, sus2, rel2, trig)
  a1:a = vco2(0dbfs / 3, p5)
  a2:a = vco2(0dbfs / 3, p5 * 1.005)
  a3:a = vco2(0dbfs / 3, p5 * 0.995)
  a4:a = moogladder(a1 + a2 + a3, p5 * 6 * (1 + env2), 0.7)
  outall (a4 * env1) * 2.4
endin

i1:i = 0
while i1 < 12 do
schedule(1, i1, 1, i1 / 12, cpspch(8 + i1 / 100))
i1 += 1
od
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
