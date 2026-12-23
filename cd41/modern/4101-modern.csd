<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4101-modern.csd: Voices from a Multiphonic
// Ileana Perez Velazquez. From The Csound Book, CD-ROM chapter 41. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0)  // SINE

instr 1                                       // two voices of five formants, with glissandi
  // p4 fundamental to which all the formants go
  // p5 to p9 frequencies of the formants, p10 to p14 their amplitudes in db
  // p15 to p19 first voice, p20 to p24 second voice: fundamentals from the multiphonic
  // first voice: down to p4, and back
  gliss1:k = linseg:k(p15, p3 / 2, p4, p3 / 3, p15, p3 / 3, p15)
  gliss2:k = linseg:k(p16, p3 / 3, p4, p3 / 3, p16, p3 / 3, p16)
  gliss3:k = linseg:k(p17, p3 / 3, p4, p3 / 3, p17, p3 / 3, p17)
  gliss4:k = linseg:k(p18, p3 / 3, p4, p3 / 4, p18, p3 / 3, p18)
  gliss5:k = linseg:k(p19, p3 / 3, p4, p3 / 4, p19, p3 / 3, p19)
  // second voice: down to p4
  gliss6:k = linseg:k(p20, p3, p4)
  gliss7:k = linseg:k(p21, p3, p4)
  gliss8:k = linseg:k(p22, p3, p4)
  gliss9:k = linseg:k(p23, p3, p4)
  gliss10:k = linseg:k(p24, p3, p4)
  amp:k = linseg:k(0, 0.15 * p3, 0.05, 0.58 * p3, 0.1, 0.27 * p3, 0)
  amp2:k = amp
  krand:k = randh:k(p4 * 0.1, 0.5)
  // vibrato for both voices
  kvib1:k = linseg:k(0.1, p3 * 0.001, p10 * 0.3, p3 * 0.06, p10 * 0.01, p3 * 0.3, 0)
  kvib2:k = linseg:k(0.1, p3 * 0.001, p11 * 0.3, p3 * 0.06, p11 * 0.01, p3 * 0.3, 0)
  kvib3:k = linseg:k(0.1, p3 * 0.001, p12 * 0.3, p3 * 0.06, p12 * 0.01, p3 * 0.3, 0)
  kvib4:k = linseg:k(0.1, p3 * 0.001, p13 * 0.3, p3 * 0.06, p13 * 0.01, p3 * 0.3, 0)
  kvib5:k = linseg:k(0.1, p3 * 0.001, p14 * 0.3, p3 * 0.06, p14 * 0.01, p3 * 0.3, 0)
  avib1:a = oscil:a(kvib1, p4 / 50 + krand, 1)
  avib2:a = oscil:a(kvib2, p4 / 50 + krand, 1)
  avib3:a = oscil:a(kvib3, p4 / 50 + krand, 1)
  avib4:a = oscil:a(kvib4, p4 / 50 + krand, 1)
  avib5:a = oscil:a(kvib5, p4 / 50 + krand, 1)
  rise:i = 0.003                              // the grains
  dur:i = 0.02
  dec:i = 0.007
  olaps:i = 500
  band:k = linseg:k(0, p3 / 2, 6, p3 / 2, 0)  // formant bandwidth
  sig1:a = fof(amp * ampdb(p10), gliss1 + avib1, p5, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig2:a = fof(amp * ampdb(p11), gliss2 + avib2, p6, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig3:a = fof(amp * ampdb(p12), gliss3 + avib3, p7, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig4:a = fof(amp2 * ampdb(p13), gliss4 + avib4, p8, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig5:a = fof(amp2 * ampdb(p14), gliss5 + avib5, p9, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig6:a = fof(amp * ampdb(p10), gliss6 + avib1, p5, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig7:a = fof(amp * ampdb(p11), gliss7 + avib2, p6, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig8:a = fof(amp * ampdb(p12), gliss8 + avib3, p7, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig9:a = fof(amp2 * ampdb(p13), gliss9 + avib4, p8, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sig10:a = fof(amp2 * ampdb(p14), gliss10 + avib5, p9, 0, band, rise, dur, dec, olaps, 1, 1, p3)
  sum1:a = sig1 + sig2 + sig3 + sig4 + sig5
  sum2:a = sig6 + sig7 + sig8 + sig9 + sig10
  outall (sum1 + sum2) * 0.7                  // was *2300, for 32768
endin
</CsInstruments>
<CsScore>
// TO 440 HZ
//ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    0     14   440   650   1100  2860  3300  4500  0   -8  -13  -12  -19  426  1305  1380  1583  1653  1870  1904  2093  2184  2372

// TO THE LOWER FORMANT OF THE MULTIPHONIC
//ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    7     7    789   609   1000  2450  2700  3240  0   -6  -12  -25  -34  789  1305  1380  1583  1653  1870  1904  2093  2184  2372

// TO 110 HZ
//ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    14    7    110   609   1000  2450  2700  3240  0   -6  -12  -25  -34  426  1305  1380  1583  1653  1870  1904  2093  2184  2372

// TO THE HIGHER FORMANT
//ins  strt  dur  fund  frm1  frm2  frm3  frm4  frm5  a1  a2  a3   a4   a5   g1   g2    g3    g4    g5    h1    h2    h3    h4    h5
i 1    16    7    2524  609   1000  2450  2700  3240  0   -6  -12  -25  -34  426  1305  1380  1583  1653  1870  1904  2093  2184  2372
</CsScore>
</CsoundSynthesizer>
