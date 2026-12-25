<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-table-morph-modern.csd: Morph through Six Waves
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, -2, 3, 13, 4, 14, 5, 15, 6, 16, 7, 17, 8, 18, 9, 17, 10, 16)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)  // contents of f2 dont matter
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 0, 1)
Tab5@global:i = ftgen(5, 0, 1024, 10, 0, 0, 1)
Tab6@global:i = ftgen(6, 0, 1024, 10, 0, 0, 0, 1)
Tab7@global:i = ftgen(7, 0, 1024, 10, 0, 0, 0, 0, 1)
Tab8@global:i = ftgen(8, 0, 1024, 10, 0, 0, 0, 0, 0, 1)
Tab9@global:i = ftgen(9, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 1)
Tab10@global:i = ftgen(10, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 1)

gTab13@global:i = ftgen(13, 0, 1024, 10, 1)

gTab14@global:i = ftgen(14, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)

gTab15@global:i = ftgen(15, 0, 1024, 10, 1, 0.2, 0.3, 0.4, 0.5, 0.6)

gTab16@global:i = ftgen(16, 0, 1024, 10, 0, 0, 1, 0, 10, 1, 2, 12)

gTab17@global:i = ftgen(17, 0, 1024, 10, 1, 0.5, 0.333, 0.25, 0.1, 0.05, 0.02, 0.01, 0.001)

gTab18@global:i = ftgen(18, 0, 1024, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0.44, 0.5, 1)

instr 1

  ndx:k = linseg:k(0, p3 / 2, 15, p3 / 2, 0)
  ftmorf ndx, 1, 2
  sig:a = oscili:a(0.8, 440, 2)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
