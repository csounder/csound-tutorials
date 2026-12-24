<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-noorden8-modern.csd: Van Noorden: Tone in the Gaps of Noise
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 30, 1, 452, 1, 30, 0)
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 512, 1)

instr 1
  iamp:i = ampdb(p4)
  ifreq:i = p5
  irate:i = p6
  fun:i = p7

  krate:k = oscili:k(10, 1 / p3, 3)
  kamp:k = oscili:k(iamp, irate + krate, fun)
  kfreq:k = randh:k(59, p6 + krate)
  sig1:a = oscil:a(kamp, ifreq + kfreq, 1)
  sig:a = butterlp(sig1, 1800)
  outall sig / 11299
endin
</CsInstruments>
<CsScore>
//ins start dur amp freq rate fun
i 1   0     10  80  1000 5    2
</CsScore>
</CsoundSynthesizer>
