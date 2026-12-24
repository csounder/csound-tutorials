<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// pavan-pavandechor-modern.csd: Decorrelation
// Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// De-correlation of audio signals in a stereophonic environment
// Luca Pavan - 1999
// Input :  a mono or stereo soundfile
// Output:  a stereo file with de-correlated channels
// http://www.patents.ibm.com/details?pn=US05235646__&language=en

// Orchestra

instr 1
  dur:i = p3
  iamp:i = p4                             // amplitude [1 = original amplitude]
  ipan:i = p5                             // panning (0 = left, .5 = center, 1 = right)
  att:i = p6                              // attack time
  idec:i = p7                             // decay time
  kdec:k = p8                             // de-correlation level (0-1) [1=maximum]

  kamp:k = linen:k(iamp, att, p3, idec)
  lev:i = 0.01                            // feedback level
  id:i = 0                                // no delay
  comp:i = 1.3                            // amplitude compensatory factor

  // ch1
  // asig1  soundin "test.wav", 0        ;use this line for mono input
  // asig2 = asig1                        ;use this line for mono input
  sig1:a, sig1a:a soundin "beat1.aif", 0  // use this line for stereo input
  fil1:a = butterbp(sig1, 50, 60)
  del1:a = alpass(fil1, id, lev)
  fil2:a = butterbp(sig1, 200, 240)
  fil3:a = butterbp(sig1, 800, 960)
  del3:a = alpass(fil3, id, lev)
  fil4:a = butterbp(sig1, 3200, 3840)
  fil5:a = butterbp(sig1, 12800, 15360)
  del5:a = alpass(fil5, id, lev)
  // ch2
  sig2a:a, sig2:a soundin "beat1.aif", 0  // use this line for stereo input
  fil1a:a = butterbp(sig2, 50, 60)
  fil2a:a = butterbp(sig2, 200, 240)
  del2a:a = alpass(fil2a, id, lev)
  fil3a:a = butterbp(sig2, 800, 960)
  fil4a:a = butterbp(sig2, 3200, 3840)
  del4a:a = alpass(fil4a, id, lev)
  fil5a:a = butterbp(sig2, 12800, 15360)
  outch1:a = del1 + fil2 + del3 + fil4 + del5
  outch2:a = fil1a + del2a + fil3a + del4a + fil5a
  outch1m:a = (sig1 * (1 - kdec)) + (outch1 * kdec)
  // aoutch2m = (asig1 * (1 - kdec)) + (aoutch2 * kdec) ;use this line for mono input
  outch2m:a = (sig2 * (1 - kdec)) + (outch2 * kdec) // use this line for stereo
  outs outch1m * sqrt(ipan) * kamp * comp, outch2m * sqrt(1 - ipan) * kamp * comp
endin
</CsInstruments>
<CsScore>
// score
// Decorrelation of signals in a stereophonic environment
// Luca Pavan  1999

// p4 = amplitude [1 = original amplitude]
// p5 = panning (0 = left, .5 = center, 1 = right)
// p6 = attack time [s]
// p7 = decay time [s]
// p8 = de-correlation level (0-1) [1=maximum]
//  start dur amp pan att dec lev
i 1 0     1.8 1   .5  .05 .05 1

// Luca Pavan                              e-mail: pavan@panservice.it
// Latina - Italy                          http://people.panservice.it/pa2278
</CsScore>
</CsoundSynthesizer>
