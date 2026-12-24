<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-scoreless-2-modern.csd: Scoreless Csound: Two Canons
// Victor Lazzarini. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

schedule 2.1, 0, -1, 8.01
schedule 2.2, 0.05, -1, 8.07
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 2
  dur:i = 0.1
  cnt:k init 0
  pch:k init p4

  if metro(1 / dur) == 1 then
  event "i", 1, 0, dur, 0, pch
  if cnt > 5 then
  pch = p4
  cnt = 0
  else
  pch = (cnt == 1 ? pch + 0.03 : pch + 0.02)
  cnt += 1
  endif
  endif
endin

instr 1
  ctrl:k = linseg:k(0, p3 * 0.5, 0.824, p3 * 0.5, 0)
  sig:a = oscili:a(ctrl, cpspch(p5))
  outall sig
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
