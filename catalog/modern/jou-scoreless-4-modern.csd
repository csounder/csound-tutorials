<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-scoreless-4-modern.csd: Scoreless Csound: Each Note Calls the Next
// Victor Lazzarini. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

schedule 1, 0, 0.5, 1, 0
gipch@global:i[] = fillarray:i(8.01, 8.03, 8.06, 8.08, 8.10)
giamp@global:i[] = fillarray:i(0.5, 0.05, 0.6, 0.9)
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  cnt:i = p5
  i1:i = lenarray:i(gipch)
  i2:i = lenarray:i(giamp)
  ctrl:k = linen:k(giamp[cnt % i2] * 0dbfs, 0.01, p3, 0.1)
  sig:a = oscili:a(ctrl, cpspch(gipch[cnt % i1] + p4))
  outall sig
  cnt = (cnt == i1 * i2 - 1 ? 0 : cnt + 1)
  schedule 1, p3, p3, p4, cnt
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
