<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-deutsch1-modern.csd: Deutsch's Octave Illusion
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 30, 1, 452, 1, 30, 0)

instr 1

  iamp:i = ampdbfs(p4)
  freq1:i = p5
  freq2:i = p6
  fun:i = p7

  kamp:k = oscili:k(iamp, 1 / p3, fun)
  sig1:a = oscil:a(kamp, freq1, 1)
  sig2:a = oscil:a(kamp, freq2, 1)
  outs sig1, sig2
endin
</CsInstruments>
<CsScore>
//ins start dur amp freq1 freq2 fun
i 1   0     .25 -10 800   400   2
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
</CsScore>
</CsoundSynthesizer>
