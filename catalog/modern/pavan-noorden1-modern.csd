<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-noorden1-modern.csd: Van Noorden: Interleaved Tones
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 103, 1, 50, 1, 103, 0, 256, 0)
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 256, 0, 103, 1, 50, 1, 103, 0)

instr 1

  iamp:i = ampdbfs(p4)
  freq:i = p5
  rate:i = p6
  fun:i = p7
  kamp:k = oscili:k(iamp, rate, fun)
  sig:a = oscil:a(kamp, freq, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins start dur amp freq rate fun
i 1   0     10  -10 1000 5    2
i 1   0     10  -10 1059 5    3
</CsScore>
</CsoundSynthesizer>
