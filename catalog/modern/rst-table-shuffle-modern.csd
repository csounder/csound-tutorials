<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-table-shuffle-modern.csd: Shuffle the Melody
// Stefano Cucchi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, -2, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750, 800, 850, 900, 950)

instr 1
  Index:k = phasor:k(1 / p3)
  Index = Index * 16

  if Index >= 15.99 then
  tableshuffle 1  // shuffle table 1
  endif

  Freq:k = table:k(Index, 1, 0)
  sound:a = oscili:a(0.3, Freq)
  outch 1, sound
  outch 2, sound

endin
</CsInstruments>
<CsScore>
i 1 0 4
i 1 5 4
e
</CsScore>
</CsoundSynthesizer>
