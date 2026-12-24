<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-bbcutm-modern.csd: Beat Cutter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// additions by Menno Knevel 2021

instr 1  // Play an audio file normally.

  source:a = soundin("beats.wav")
  outs source * 0.85, source * 0.85

endin

instr 2  // Cut-up an audio file

  bps:i = 4
  subdiv:i = 8
  barlength:i = 4
  phrasebars:i = 1
  numrepeats:i = p4
  source:a = diskin2:a("beats.wav", 1, 0, 1)
  a1:a = bbcutm(source, bps, subdiv, barlength, phrasebars, numrepeats)
  outs a1 * 0.85, a1 * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 2
// repeats
i 2 3  8 2
i 2 12 8 6
e
</CsScore>
</CsoundSynthesizer>
