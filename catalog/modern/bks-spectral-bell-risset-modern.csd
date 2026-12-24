<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-spectral-bell-risset-modern.csd: Risset's Bell with Arrays
// Victor Lazzarini. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Victor Lazzarini

instr 1999     // the end
  event_i "e", 0, 45
endin

instr 1
  at:a = line:a(0, p3, 1)
  outall oscili(p4 * table:a(at, p6, 1), p5)
endin

imin:i = 0.001
ifa:i = ftgen(0, 0, 16384, 5, 1, 16384, imin)
idur:i[] = fillarray:i(20, 18, 13, 11, 6.5, 7, 5, 4, 3, 2, 1, 1.5)
ifr:i[] = fillarray:i(224, 225, 368, 369.7, 476, 680, 800, 1096, 1200, 1504, 1628)
iamp:i[] = fillarray:i(150, 100, 150, 270, 400, 250, 220, 200, 200, 150, 200)
scal:i = 2000  // amp scaling
tot:i = 20
cnt:i = 0
nsts:i = lenarray(ifr)
while cnt < nsts do
schedule(1, 0, idur[cnt], iamp[cnt] * 0dbfs / scal, ifr[cnt], ifa)
cnt += 1
od
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
