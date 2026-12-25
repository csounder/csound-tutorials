<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-filter-chain-modern.csd: A Chain of Filters that Builds Itself
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

instr 1          // master
  num:i = p4     // number of filters
  sig:a = rand:a(0dbfs / 20)
  chnset sig, "filter_0"
  event_i "i", 2, 0, p3, 1, num
endin

instr 2          // filter
  nstnc:i = p4   // instance number
  maxnum:i = p5  // desired number of filters
  Sinchn:S = sprintf("filter_%d", nstnc - 1)
  ain:a = chnget:a(Sinchn)
  filt:a = butbp(ain, 1000, 200)
  aout:a = balance(filt, ain)
  Soutchn:S = sprintf("filter_%d", nstnc)
  chnset aout, Soutchn
  // call next instance of instr 2, or instr 3 if this is the last instance
  if nstnc < maxnum then
  event_i "i", 2, 0, p3, nstnc + 1, maxnum
  else
  event_i "i", 3, 0, p3, maxnum
  endif
endin

instr 3          // collect
  Sinchn:S = sprintf("filter_%d", p4)
  ain:a = chnget:a(Sinchn)
  outall ain * 0.74
endin
</CsInstruments>
<CsScore>
i 1 0 3 2  // 2 filters in a chain
i 1 4 3 4  // 4
i 1 8 3 6  // 6
</CsScore>
</CsoundSynthesizer>
