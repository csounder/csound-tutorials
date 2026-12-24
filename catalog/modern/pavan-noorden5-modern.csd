<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-noorden5-modern.csd: Van Noorden: Same Pitch, Two Colors
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 5, .001, 103, 1, 50, 1, 103, .001, 256, .001)
Tab3@global:i = ftgen(3, 0, 512, 5, .001, 256, .001, 103, 1, 50, 1, 103, .001)
Tab4@global:i = ftgen(4, 0, 512, 10, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12)

instr 1

  iamp:i = ampdbfs(p4)
  freq:i = p5
  rate:i = p6
  fun:i = p7
  fun2:i = p8

  kamp:k = oscili:k(iamp, rate, fun)
  sig:a = oscil:a(kamp, freq, fun2)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins start dur amp  freq rate fun fun2
i 1   0     10  -1.4 200  5    2   1
i 1   0     10  -1.4 200  5    3   4
</CsScore>
</CsoundSynthesizer>
