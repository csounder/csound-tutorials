<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-noorden11-modern.csd: Van Noorden: Wide Pairs of Tones
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 30, 1, 452, 1, 30, 0)

instr 1
  iamp:i = ampdbfs(p4)
  freq:i = p5
  fun:i = p6
  kamp:k = oscili:k(iamp, 1 / p3, fun)
  sig:a = oscil:a(kamp, freq, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins start dur  amp freq fun
i 1   0     .035 -10 3174 2
i 1   +     .    .   1000 .
i 1   1     .    .   440  .
i 1   +     .    .   1396 .
i 1   2     .    .   3809 .
i 1   +     .    .   1200 .
</CsScore>
</CsoundSynthesizer>
