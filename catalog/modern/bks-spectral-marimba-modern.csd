<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-spectral-marimba-modern.csd: Chord for a Bar
// Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Victor Lazzarini

imin:i = 0.001
gifa@global:i = ftgen(0, 0, 16384, 5, 1, 16384, imin)
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  idur:i[] = fillarray:i(1, 0.2, 0.15, 0.05)
  ifr:i[] = fillarray:i(1, 5.1, 6.95, 13.3)
  iamp:i[] = fillarray:i(1, 0.1, 0.05, 0.01)
  tot:i = 800 / p5
  cnt:i = 0
  nsts:i = lenarray(idur)
  while cnt < nsts do
  schedule(2, 0, idur[cnt] * tot, iamp[cnt] * p4, ifr[cnt] * p5, gifa)
  cnt += 1
  od
endin

instr 2
  at:a = line:a(0, p3, 1)
  outall oscili(p4 * table:a(at, p6, 1), p5)
endin

schedule(1, 0, 5, 0.25, cpsmidinn(60))
schedule(1, 0, 5, 0.25, cpsmidinn(63))
schedule(1, 0, 5, 0.25, cpsmidinn(67))
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
