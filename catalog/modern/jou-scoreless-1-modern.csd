<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-scoreless-1-modern.csd: Scoreless Csound: a Loop at the Start
// Victor Lazzarini. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

pch:i = 8.01
cnt:i = 0
cnt2:i = 0
dur:i = 0.1
until cnt2 > 4 do
start:
if cnt > 5 igoto end
schedule 1, (cnt2 * 5 + cnt) * dur, dur, 0, pch
pch = (cnt == 1 ? pch + 0.03 : pch + 0.02)
cnt += 1
igoto start
end:
cnt = 0
cnt2 += 1
pch = 8.01 + cnt2 * 0.01
od
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  ctrl:k = linseg:k(0, p3 / 2, 0.305, p3 / 2, 0)
  sig:a = oscili:a(ctrl, cpspch(p5))
  outall sig
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
