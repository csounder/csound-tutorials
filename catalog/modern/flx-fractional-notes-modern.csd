<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-fractional-notes-modern.csd: Notes with a Name
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

giArr@global:i[] = fillarray:i(60, 68, 67, 66, 65, 64, 63)

instr 1
  MidiNote:i = p4
  Freq:i = mtof:i(MidiNote)
  aPluck:a = pluck(0.1, Freq, Freq, 0, 1)
  aOut:a = linenr:a(aPluck, 0, 1, 0.01)
  outs aOut * 7, aOut * 7
endin

instr Trigger
  ndex:i = 0
  while ndex < lenarray(giArr) do
  iInstrNum:i = nstrnum("Play") + ndex / 10
  schedule(iInstrNum, ndex + random:i(0, 0.5), 5)
  ndex += 1
  od
endin

instr Play
  Indx:i = frac(p1) * 10  // index is fractional part of instr number
  Freq:i = mtof:i(giArr[round(Indx)])
  aPluck:a = pluck(0.1, Freq, Freq, 0, 1)
  aOut:a = linenr:a(aPluck, 0, 1, 0.01)
  outs aOut * 7, aOut * 7
endin
</CsInstruments>
<CsScore>
//traditional score
t 0 90
i 1.0 0 -1 60
i 1.1 1 -1 65
i 1.2 2 -1 55
i 1.3 3 -1 70
i 1.4 4 -1 50
i 1.5 5 -1 75

i -1.4 7 1 0
i -1.1 8 1 0
i -1.5 9 1 0
i -1.0 10 1 0
i -1.3 11 1 0
i -1.2 12 1 0

//event generating instrument
i "Trigger" 15 10
</CsScore>
</CsoundSynthesizer>
