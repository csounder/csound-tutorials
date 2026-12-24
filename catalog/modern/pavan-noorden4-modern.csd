<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-noorden4-modern.csd: Van Noorden: Two Speeds
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 0, 1, 256, 0, 256, 1)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 1, 512, 1)
Tab6@global:i = ftgen(6, 0, 512, 7, 0, 10, 0, 49, 1, 15, 1, 49, 0, 276, 0, 49, 1, 15, 1, 49, 0)
Tab7@global:i = ftgen(7, 0, 512, 7, 0, 133, 0, 93, 1, 60, 1, 93, 0, 133, 0)

instr 1

  iamp:i = ampdbfs(p4)
  freq:i = p5
  rate:i = p6
  fun:i = p7
  fun2:i = p8

  kamp:k = oscili:k(iamp, rate, fun)
  glis:k = oscili:k(1200, 1 / p3, fun2)
  sig:a = oscil:a(kamp, freq + glis, 1)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// "dummy" function
// function for tones A
// function for tones B
//ins start dur amp freq rate fun1 fun2
i 1   0     40  -10 800  5    6    4
i 1   0     40  -10 1000 2.5  7    5
</CsScore>
</CsoundSynthesizer>
