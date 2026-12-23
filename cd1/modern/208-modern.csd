<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 208-modern.csd: Stretched Octaves
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 208
  oct:i = octpch(p5)                     // convert from PCH to oct format
  stretch:i = 8 + (oct - 8) * p6 / 1200  // multiply by the stretch factor, around middle c
  freq:i = cpsoct(stretch)
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  sig:a = vco2(p4 * env, freq, 12)
  sig = butterlp(sig, freq * 5)
  outall sig
endin
</CsInstruments>
<CsScore>
// OCTAVES OF 1200 CENTS
//ins  strt  dur    amp  pch    cents
i 208  0     0.525  .4   7.00   1200
i 208  0.35  0.525  .4   8.00   1200
i 208  0.7   0.525  .4   9.00   1200
i 208  1.05  0.525  .4   10.00  1200
i 208  1.4   0.525  .4   9.00   1200
i 208  1.75  0.525  .4   8.00   1200

// 1215 CENTS
//ins  strt  dur    amp  pch    cents
i 208  2.6   0.525  .4   7.00   1215
i 208  2.95  0.525  .4   8.00   1215
i 208  3.3   0.525  .4   9.00   1215
i 208  3.65  0.525  .4   10.00  1215
i 208  4     0.525  .4   9.00   1215
i 208  4.35  0.525  .4   8.00   1215

// 1260 CENTS
//ins  strt  dur    amp  pch    cents
i 208  5.2   0.525  .4   7.00   1260
i 208  5.55  0.525  .4   8.00   1260
i 208  5.9   0.525  .4   9.00   1260
i 208  6.25  0.525  .4   10.00  1260
i 208  6.6   0.525  .4   9.00   1260
i 208  6.95  0.525  .4   8.00   1260
</CsScore>
</CsoundSynthesizer>
