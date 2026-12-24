<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-samplr-modern.csd: Marimba Drum Kit
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "marimba.aif", 0, 4, 0)
Tab2@global:i = ftgen(2, 0, 0, 1, "marimba.aif", 0, 4, 0)
Tab3@global:i = ftgen(3, 0, 0, 1, "marimba.aif", 0, 4, 0)
Tab4@global:i = ftgen(4, 0, 0, 1, "marimba.aif", 0, 4, 0)
Tab5@global:i = ftgen(5, 0, 0, 1, "marimba.aif", 0, 4, 0)

// single trigger drum samples
instr 3

  dur:i = p3 + p9
  p3 = p3 + p9
  iamp:i = p4
  fqc:i = cpspch(p5)
  base:i = cpspch(8.09)
  wav:i = p6
  atk:i = p7
  dcy:i = p8
  rel:i = p9

  kamp:k = linseg:k(0, atk, 1, dur - atk - dcy, 1, dcy, 0)
  samp1:a loscil iamp, fqc, wav, base

  outs samp1 * kamp, samp1 * kamp

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp  Pitch Wav Atk  Dcy Rel
i 3 0   .2  .381 8.09  1   .002 .1  .1
i 3 +   .   .405 .     2   .    .   .
i 3 .   .   .524 .     3   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .405 .     1   .    .   .
i 3 .   .   .428 .     2   .    .   .
i 3 .   .   .428 .     3   .    .   .
i 3 .   .   .428 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .476 .     1   .    .   .
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .   .476 .     2   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .1  .476 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     5   .    .   .
i 3 .   .2  .381 .     2   .    .   .1
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .1  .476 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     5   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .381 .     3   .    .   .
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .0
i 3 .   .   .381 8.07  1   .002 .1  .1
i 3 .   .1  .333 .     2   .    .   .2
i 3 .   .   .333 .     4   .    .   .
i 3 .   .   .405 .     3   .    .   .
i 3 .   .   .381 .     5   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .333 .     3   .    .   .
i 3 .   .   .333 .     1   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .357 .     4   .    .   .
i 3 .   .2  .357 .     3   .    .   .1
i 3 .   .   .333 .     2   .    .   .0
i 3 .   .   .476 8.09  1   .002 .1  .1
i 3 .   .1  .476 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .   .595 .     3   .    .   .
i 3 .   .   .476 .     5   .    .   .
i 3 .   .   .381 .     2   .    .   .
i 3 .   .   .381 .     3   .    .   .
i 3 .   .   .381 .     1   .    .   .
i 3 .   .1  .381 .     2   .    .   .2
i 3 .   .   .476 .     4   .    .   .
i 3 .   .2  .476 .     3   .    .   .1
i 3 .   .   .381 .     2   .    .   .0
i 3 .   .   .381 8.07  1   .002 .1  .1
i 3 .   .1  .333 .     2   .    .   .2
i 3 .   .   .333 .     4   .    .   .
i 3 .   .   .405 .     3   .    .   .
i 3 .   .   .381 .     5   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .333 .     3   .    .   .
i 3 .   .   .333 .     1   .    .   .
i 3 .   .   .333 .     2   .    .   .
i 3 .   .   .357 .     4   .    .   .
i 3 .   .2  .357 .     3   .    .   .1
i 3 .   .   .333 .     2   .    .   .0
</CsScore>
</CsoundSynthesizer>
