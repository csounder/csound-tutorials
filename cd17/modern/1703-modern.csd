<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1703-modern.csd: Two Ways to Mix Two Sounds
// Fabio P. Bertolotti. From The Csound Book, CD-ROM chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // plays one het file
  env:k = linseg:k(0, 0.01, 1, p3 - 0.06, 1, 0.05, 0)
  sig:a = adsyn(p6 * env, cpspch(p5) / 261.6, p7 / p3, p4)
  outall sig
endin
</CsInstruments>
<CsScore>
// VIOLIN AND BRASS
//ins  strt  dur  file           pch   amp  length
i 1    0     1.2  "violin.het"   8.00  .8   1.2
i 1    1.5   1    "brass.het"    8.00  1.2  1

// THE AVERAGE
//ins  strt  dur  file           pch   amp  length
i 1    3     1.5  "average.het"  8.00  1    1.2

// EVEN PARTIALS OF THE VIOLIN AND ODD PARTIALS OF THE BRASS
//ins  strt  dur  file           pch   amp  length
i 1    5     1.5  "oddeven.het"  8.00  .8   1.2

// A LITTLE PHRASE
//ins  strt  dur  file           pch   amp  length
i 1    7     .5   "oddeven.het"  8.00  .5   1.2
i 1    7.5   .5   "oddeven.het"  8.03  .5   1.2
i 1    8     .5   "oddeven.het"  8.07  .5   1.2
i 1    8.5   2    "oddeven.het"  8.10  .5   1.2
i 1    8.5   2    "average.het"  7.03  .6   1.2
</CsScore>
</CsoundSynthesizer>
