<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 206-modern.csd: Waveshaping with Chebyshev Polynomials
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i          = ftgen(2, 0, 8192, 10, 1)  // sine
Even13@global:i        = ftgen(28, 0, 4097, 13, 1, 1, 1, 0, .8, 0, .5, 0, .2)  // GEN13, DC and even harmonics
Even13Norm@global:i    = ftgen(280, 0, 2049, 4, 28, 1)  // its normalizer
Even14@global:i        = ftgen(29, 0, 4097, 14, 1, 1, 1, 0, .8, 0, .5, 0, .2)  // GEN14, the same harmonics
Even14Norm@global:i    = ftgen(290, 0, 2049, 4, 29, 1)  // its normalizer
Odd14@global:i         = ftgen(30, 0, 4097, 14, 1, 1, 0, 1, 0, .6, 0, .4, 0, .1)  // GEN14, odd harmonics
Odd14Norm@global:i     = ftgen(300, 0, 2049, 4, 30, 1)  // its normalizer
Many13@global:i        = ftgen(31, 0, 4097, 13, 1, 1, 1, .666, .5, .3, 0, 0, .3, 0, .2, .25, .33, 0, 0, .1, 0, .45, .33, .2, .1, .1, .15)  // GEN13, over 20 harmonics
Many13Norm@global:i    = ftgen(310, 0, 2049, 4, 31, 1)  // its normalizer
Signified@global:i     = ftgen(32, 0, 8193, 13, 1, 1, 1, 1, -1, -1, 1, 1, -1, -1, 1, 1, -1, -1, 1, 1, -1, -1)  // GEN13, signification: pairs of harmonics inverted
SignifiedNorm@global:i = ftgen(320, 0, 2049, 4, 32, 1)  // its normalizer

instr 206
  amp:i = p4
  freq:i = p5
  shapeTable:i = p6
  normTable:i = p7

  sweep:k = linseg(0, p3 * 0.5, 0.49, p3 * 0.5, 0)
  index:a = poscil(sweep, freq, Sine)
  shaped:a = tablei(index, shapeTable, 1, 0.5)
  norm:k = limit(tablei:k(sweep * 2, normTable, 1), 0, 200)      // no huge gain at the start
  env:k = linen(amp, 0.01, p3, 0.02)
  outall(shaped * norm * env)
endin
</CsInstruments>
<CsScore>
// GEN13, DC and even harmonics
//ins  strt  dur  amp  frq  wfun  nfun
i 206  0     3    0.6  440  28    280

// GEN14, the same harmonics
//ins  strt  dur  amp  frq  wfun  nfun
i 206  4     .    .    .    29    290

// GEN14, odd harmonics
//ins  strt  dur  amp  frq  wfun  nfun
i 206  8     .    .    .    30    300

// GEN13, over 20 harmonics
//ins  strt  dur  amp  frq  wfun  nfun
i 206  12    .    .    .    31    310

// GEN13, signification
//ins  strt  dur  amp  frq  wfun  nfun
i 206  16    .    0.6  .    32    320
</CsScore>
</CsoundSynthesizer>
