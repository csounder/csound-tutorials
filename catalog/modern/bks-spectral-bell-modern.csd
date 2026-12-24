<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-spectral-bell-modern.csd: A Bell from Ten Partials
// Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Victor Lazzarini

instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  at:a = line:a(0, p3, 1)
  outall (oscili(p4 * table:a(at, p6, 1), p5)) * 2.4
endin

imin:i = 0.001
ifa:i = ftgen(0, 0, 16384, 5, 1, 16384, imin)
idur:i[] = fillarray:i(1, 0.9, 0.7, 0.6, 0.2, 0.1, 0.07, 0.05, 0.03, 0.01)
ifr:i[] = fillarray:i(120, 95, 97, 176, 250, 300, 610, 755, 933, 1020)
iamp:i[] = fillarray:i(1, 0.5, 0.9, 0.3, 0.4, 0.6, 0.2, 0.1, 0.15, 0.05)
tot:i = 20
cnt:i = 0
nsts:i = lenarray(idur)
while cnt < nsts do
schedule(1, 0, idur[cnt] * tot, iamp[cnt] * 0dbfs / nsts, ifr[cnt], ifa)
cnt += 1
od
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
