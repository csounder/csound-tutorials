<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-scanned-1024-modern.csd: A Scanned String of 1024 Masses
// Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

giN@global:i = 1024
gnitf@global:i = ftgen(0, 0, giN, 7, 0, giN / 2, 1, giN / 2, 0)
gmass@global:i = ftgen(0, 0, giN, -7, 1, giN, 1)
gmatr@global:i = ftgen(0, 0, giN^2, 7, 0, giN^2, 0)
gcntr@global:i = ftgen(0, 0, giN, -7, 0, giN, 2)
gdmpn@global:i = ftgen(0, 0, giN, -7, 0.7, giN, 0.9)
gvelc@global:i = ftgen(0, 0, giN, -7, 1, giN, 0)
gtrjc@global:i = ftgen(0, 0, giN, -7, 0, giN / 2, giN - 1, giN / 2, 0)
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  ii:i = 0
  while ii < giN - 1 do
  tabw_i 1, ii * giN + ii + 1, gmatr
  tabw_i 1, (ii + 1) * giN + ii, gmatr
  ii += 1
  od
  sig:a init 0
  scanu gnitf, 1 / p6, gvelc, gmass, gmatr, gcntr, gdmpn, 1, 0.1, 0.1, -0.01, 0, 0, 0, 0, sig, 1, 1
  a1:a = scans(p4, p5, gtrjc, 1, 3)
  outall a1 * 0.53
endin

schedule(1, 0, 10, 0dbfs / 20, 220, 100)
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
