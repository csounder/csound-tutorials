<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-golden-recursion-modern.csd: Golden Partials
// Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  dur:i = 20
  amp:i = ampdbfs(p4) / p6
  freq:i = cpsmidinn(p5) * p6
  if freq <= sr / 4 then
  att:i = p6 * 0.005
  ka:k = expseg:k(0.001, att, amp, p3 - att, 0.001)
  kf:k = expseg:k(freq * (1 + birnd(0.3)), p3, freq * (1 + birnd(0.5)))
  sig:a = oscili(ka, kf)
  outall sig
  schedule(1, rnd(0.05), rnd(dur), p4, p5, p6 + (1 + sqrt(5)) / 2)
  endif
endin

schedule(1, 0, 20, -6, 60, 1)
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
