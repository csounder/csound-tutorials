<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-glide-voices-modern.csd: Voices that Glide One by One
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  ivoice:i = frac(p1) * 100
  Schan:S = sprintf("frq.%d", ivoice)

  frq:k = chnget:k(Schan)
  sig:a = vco2(0.1, frq * 1.00, 2, 0.5)
  sig += vco2(0.1, frq * 1.002, 2, 0.51)
  sig += vco2(0.1, frq * 0.997, 2, 0.49)

  sig *= linsegr(0, 0.01, 1, 0.01, 0)

  outs sig, sig
endin

instr 2
  ivoice:i = frac(p1) * 100
  glide:i = abs(p3)
  Schan:S = sprintf("frq.%d", ivoice)

  frqstart:i = chnget:i(Schan)
  ifrq:i = cpsmidinn(p4)

  kfrq:k = linseg:k(frqstart, glide, ifrq, 1, ifrq)
  chnset(kfrq, Schan)
endin
</CsInstruments>
<CsScore>
i 1.1 0 4
i 1.2 0 4
i 1.3 0 4

//pitch control instrument calls
i 2.1   0       -1         48
i 2.2   0       -1         52
i 2.3   0       -1         55
// transition here is legato, as expected from neg p3 above
i 2.1 1 -1.1 53
i 2.2 1 -1.1 57
i 2.3 1 -1.1 60
// transition here is not legato what have I forgotten??? :-(
// I thought the use of numbered instances plus overlapping durs would make it so
i 2.1 2 -1 48
i 2.2 2 -1 52
i 2.3 2 -1 55
</CsScore>
</CsoundSynthesizer>
