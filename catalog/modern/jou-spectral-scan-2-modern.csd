<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-spectral-scan-2-modern.csd: Scans over a Bass
// Reginald Bain. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, 0, .5, 0, 0, 0, .3)
Tab12@global:i = ftgen(12, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, .5, 0, 0, .3)
Tab13@global:i = ftgen(13, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, .8, .8, .8, .8, .8, .8, 0, .8, .8)
Tab14@global:i = ftgen(14, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, 0, .5, 0, 0, 0, .3)
Tab15@global:i = ftgen(15, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, .5, 0, 0, .3)
Tab16@global:i = ftgen(16, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, 0, .5, 0, 0, 0, .3)
Tab17@global:i = ftgen(17, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, .5, 0, 0, .3)
Tab18@global:i = ftgen(18, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, 0, .5, 0, 0, 0, .5)
Tab19@global:i = ftgen(19, 0, 1024, 10, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, .5, 0, 0, .5)
Tab6@global:i = ftgen(6, 0, 1025, 7, 0, 128, 1, 128, .8, 256, .3, 257, 0)

instr 1

  dur:i = p3
  ifreq:i = p4
  amp:i = p5
  ienv:i = p6

  deltaf:i = p7

  i1:i = deltaf
  i2:i = 2 * deltaf
  i3:i = 3 * deltaf
  i4:i = 5 * deltaf

  iwf:i = p8
  gldst:i = p9

  aenv:a = oscili:a(amp, 1 / dur, ienv)

  kfreq:k = expon:k(ifreq, dur, gldst * ifreq)

  a1:a = oscili:a(aenv, kfreq, iwf)

  a2:a = oscili:a(aenv, kfreq + i1, iwf)
  a3:a = oscili:a(aenv, kfreq - i1, iwf)

  a4:a = oscili:a(aenv, kfreq + i2, iwf)
  a5:a = oscili:a(aenv, kfreq - i2, iwf)

  a6:a = oscili:a(aenv, kfreq + i3, iwf)
  a7:a = oscili:a(aenv, kfreq - i3, iwf)

  a8:a = oscili:a(aenv, kfreq + i4, iwf)
  a9:a = oscili:a(aenv, kfreq - i4, iwf)

  sig1:a = a1 + a3 + a5 + a7 + a9
  sig2:a = a1 + a2 + a4 + a6 + a8

  outs sig1, sig2

endin
</CsInstruments>
<CsScore>
// Reginald bain, strange attractors & logarithmic spirals

// Spectral harmonies
// Bain 2011, 6:53-7:37

// Source spectra

//              1  2  3  4  5  6  7  8  9  10 11 12 13 14 15 16 17 18 19 20

// Fibonacci envelope

//  st idur ifreq iamp ienv ideltaf iwf igldst
i 1 2  5    32.36 .205 6    .02     11  1
i 1 2  5    64.72 .205 6    .01     11  1
i 1 6  5    32.36 .205 6    .03     12  1
i 1 6  5    64.72 .205 6    .02     12  1

i 1 10 5 32.36 .205 6 .03 14 1
i 1 10 5 64.72 .205 6 .02 14 1
i 1 14 5 32.36 .205 6 .05 15 1
i 1 14 5 64.72 .205 6 .03 15 1

i 1 18 8 32.36 .205 6 .03 16 1
i 1 18 8 64.72 .205 6 .02 16 1
i 1 20 5 32.36 .205 6 .05 17 1
i 1 20 5 64.72 .205 6 .03 17 1

i 1 23 8 32.36 .205 6 .05 18 1
i 1 23 8 64.72 .205 6 .03 18 1
i 1 27 5 32.36 .205 6 .08 19 1
i 1 27 5 64.72 .205 6 .05 19 1

// Natural scale

// gliss. up two octaves
i 1 31 8 32.36 .205 6 .09 13 4
// static
i 1 31 8 64.72 .205 6 .09 13 1
// gliss. down two octaves
i 1 31 8 129.44 .205 6 .09 13 .25

e
</CsScore>
</CsoundSynthesizer>
