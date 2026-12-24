<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-spectral-scan-3-modern.csd: Scans in Space
// Reginald Bain. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab6@global:i = ftgen(6, 0, 1025, 7, 0, 128, 1, 128, .8, 256, .3, 257, 0)
Tab41@global:i = ftgen(41, 0, 4096, 9, 13, .89, 0, 21, .55, 0, 34, .34, 0, 55, .21, 0, 89, .13, 0, 144, .08, 0, 233, .05, 0)
Tab42@global:i = ftgen(42, 0, 4096, 9, 11, .89, 0, 18, .55, 0, 29, .34, 0, 47, .21, 0, 76, .13, 0, 123, .08, 0, 199, .05, 0)

instr 2

  dur:i = p3
  ifreq:i = 2 * (p4 * 0.1)  // For GEN09 partial
  // specification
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
// Fibonacci amplitude envelope

// Inharmonic source spectra (Fibonacci and Lucas)

//             1.3       2.1       3.4       5.5       8.9       14.4       23.3

//             1.1       1.8       2.9       4.7       7.6       12.3       19.9

// Inharmonic tone examples (Fibonacci and Lucas)
// Bain 2011, 2:58-3:08

//  st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 0  10   60    .444 6    .01     41  1.0    .99   .01  // L->R

//  st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 10 10   60    .444 6    .01     42  1.0    .01   .99  // R->L

// Inharmonic glissando tone examples (Fibonacci and Lucas)

//  st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 20 10   60    .444 6    .01     41  2.0    .99   .01  // L->R

//  st idur ifreq iamp ienv ideltaf iwf igldst ipani ipanf
i 2 30 10   60    .444 6    .01     42  .5     .01   .99  // R->L

// Spiral canons
// Bain 2011, 4:10-5:09

//    st   idur  ifreq   iamp    ienv   ideltaf   iwf    igldst   ipani   ipanf

//    st   idur  ifreq   iamp    ienv   ideltaf   iwf    igldst   ipani   ipanf

//    st   idur  ifreq   iamp    ienv   ideltaf   iwf    igldst   ipani   ipanf
</CsScore>
</CsoundSynthesizer>
