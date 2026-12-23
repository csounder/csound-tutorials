<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-deutsch2-modern.csd: Deutsch's Scale Illusion
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 5, .001, 40, 1, 432, 1, 40, .001)

instr 1
  setksmps 1
  iamp:i = ampdbfs(p4)
  freq1:i = p5
  freq2:i = p6
  fun:i = p7
  kamp:k = oscili:k(iamp, 1 / p3, fun)
  sig1:a = oscil:a(kamp, cpspch(p5), 1)
  sig2:a = oscil:a(kamp, cpspch(p6), 1)
  outs sig1, sig2
endin
</CsInstruments>
<CsScore>
//ins start dur amp freq1 freq2 fun
i 1   0     .25 -10 8.00  9.00  2
i 1   +     .   .   8.11  8.02  .
i 1   +     .   .   8.04  8.09  .
i 1   +     .   .   8.07  8.05  .
i 1   +     .   .   8.05  8.07  .
i 1   +     .   .   8.09  8.04  .
i 1   +     .   .   8.02  8.11  .
i 1   +     .   .   9.00  8.00  .
i 1   +     .   .   8.00  9.00  .
i 1   +     .   .   8.11  8.02  .
i 1   +     .   .   8.04  8.09  .
i 1   +     .   .   8.07  8.05  .
i 1   +     .   .   8.05  8.07  .
i 1   +     .   .   8.09  8.04  .
i 1   +     .   .   8.02  8.11  .
i 1   +     .   .   9.00  8.00  .
</CsScore>
</CsoundSynthesizer>
