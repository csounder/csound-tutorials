<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-scoreless-3-modern.csd: Scoreless Csound: Five Pitches, Four Accents
// Victor Lazzarini. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

schedule 2.1, 0, -1, 1
gkpch@global:k[] = fillarray:k(8.01, 8.03, 8.06, 8.08, 8.10)
gkamp@global:k[] = fillarray:k(0.5, 0.05, 0.6, 0.9)
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 2
  dur:i = 0.1
  cnt:k init 0
  i1:i = lenarray:i(gkpch)
  i2:i = lenarray:i(gkamp)
  if metro(1 / dur) == 1 then
  event "i", 1, 0, dur, gkamp[cnt % i2], gkpch[cnt % i1] * p4
  cnt = (cnt == i1 * i2 - 1 ? 0 : cnt + 1)
  endif
endin

instr 1
  ctrl:k = linen:k(p4 * 0dbfs, 0.01, p3, 0.1)
  sig:a = oscili:a(ctrl, cpspch(p5))
  outall sig
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
