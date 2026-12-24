<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-spectral-scan-1-modern.csd: Spectral Arpeggio and Low Sweep
// Reginald Bain. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 4096, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, 0, .5, 0, 0, 0, .3)
Tab12@global:i = ftgen(12, 0, 4096, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .8, 0, 0, .5, 0, 0, .3)
Tab13@global:i = ftgen(13, 0, 4096, 10, 0, 0, 0, 0, 0, 0, 0, .8, .8, .8, .8, .8, .8, 0, .8, .8)
Tab50@global:i = ftgen(50, 0, 4096, 10, 0, .8, .5, 0, .3, 0, 0, .2, 0, 0, 0, 0, .1)
Tab6@global:i = ftgen(6, 0, 1025, 7, 0, 128, 1, 128, .8, 256, .5, 256, .3, 257, 0)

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

instr 3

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

  pani:i = p10
  panf:i = p11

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

  kpan:k = linseg:k(pani, dur, panf)
  angle:k = kpan * 3.141592 * 0.5
  panl:k = sin(angle)
  panr:k = cos(angle)

  sig1:a = a1 + a3 + a5 + a7 + a9
  sig2:a = a1 + a2 + a4 + a6 + a8

  outs panl * sig1, panr * sig2

endin
</CsInstruments>
<CsScore>
// Reginald bain, strange attractors & logarithmic spirals

// Risset sounds
// Bain 2011, 0:40-1:20

// Source spectra

//              1  2  3  4  5  6  7  8  9  10 11 12 13 14 15 16 17 18 19 20

// Fibonacci amplitude envelope

t 0 34 12 89 13 55 32 89

//  st idur ifreq iamp  ienv ideltaf iwf iglsdt
i 1 0  21   20    .0377 6    .02     50  1
i 1 13 8    20    .0377 6    .03     50  1

//  st idur ifreq iamp  ienv ideltaf iwf iglsdt ipani ipanf
i 3 0  4    40    .0377 6    .02     50  1      .99   .01  // L->R
i 3 4  4    30    .0377 6    .03     50  1      .01   .99  // R->L
i 3 8  4    20    .0377 6    .00     50  1      .99   .01  // L->R

//  st idur ifreq iamp  ienv ideltaf iwf iglsdt
i 1 0  8    20    .0609 6    .01     11  1
i 1 0  8    40    .0609 6    .01     11  1
i 1 4  8    20    .0609 6    .02     12  1
i 1 4  8    40    .0609 6    .02     12  1
i 1 11 8    20    .0609 6    .03     11  1
i 1 11 8    40    .0609 6    .03     11  1

//  st idur ifreq iamp  ienv ideltaf iwf iglsdt ipani ipanf
i 3 12 9    40    .0986 6    .09     13  1      .01   .99  // R->L
i 3 12 9    80    .0986 6    .09     13  1      .99   .01  // L->R
i 3 12 9    40.1  .0986 6    .09     13  1      .01   .99  // R->L
i 3 12 9    80.1  .0986 6    .09     13  1      .99   .01  // L->R

//  st idur ifreq iamp  ienv ideltaf iwf igliss ipani ipanf
i 3 13 7    10    .0609 6    .02     50  1      .99   .01  // L->R
i 3 13 7    10    .0609 6    .02     50  1.618  .01   .99  // R->L
i 3 13 7    10    .0609 6    .03     50  1.618  .99   .01  // L->R

//  st idur    ifreq iamp   ienv ideltaf iwf igliss ipani ipanf
i 3 21 1.66667 5     .00339 6    .03     11  1      .99   .01  // L->R
i 3 21 1.66667 10    .00339 6    .05     11  1      .01   .99  // R->L
i 3 21 1.66667 40    .00549 6    .03     11  1      .01   .99  // R->L
i 3 21 1.66667 80    .00549 6    .05     11  1      .99   .01  // L->R
</CsScore>
</CsoundSynthesizer>
