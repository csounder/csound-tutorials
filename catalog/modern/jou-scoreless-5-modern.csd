<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-scoreless-5-modern.csd: Scoreless Csound: the Same with Chance
// Victor Lazzarini. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

seed 0
schedule 1, 0, 0.5, 0, 0
// schedule 1,0.075,0.5,1,0
// schedule 1,0.05,0.5,-1,0

gipch@global:i[] = fillarray:i(8.01, 8.03, 8.06, 8.08, 8.10)
giamp@global:i[] = fillarray:i(0.1, 0.02, 0.2, 0.3)
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  ndx:i = p5
  i1:i = lenarray:i(gipch)
  i2:i = lenarray:i(giamp)
  ctrl:k = linen:k(giamp[ndx % i2] * 0dbfs, 0.01, p3, 0.1)
  sig:a = oscili:a(ctrl, cpspch(gipch[ndx % i1] + p4))
  outall sig
  dur:i = gauss(0.05) + 0.25
  schedule 1, dur, dur * 2, p4, int(linrand:i(100))
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
