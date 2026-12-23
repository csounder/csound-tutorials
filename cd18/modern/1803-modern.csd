<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1803-modern.csd: Smashing Glass
// Michael A. Casey. From The Csound Book, CD-ROM chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Glass1@global:i = ftgen(1, 0, 8, -2, -3.06993251, 4.28615604, -3.06553255, 0.99720292)  // feature 1: glass, 3204 and 6165 Hz
Glass2@global:i = ftgen(2, 0, 8, -2, -2.03849548, 2.75884341, -2.03471625, 0.99660429)  // feature 2: glass, 4822 and 9274 Hz
Impact@global:i = ftgen(3, 0, 8, -2, -3.89971191, 5.71268313, -3.72584673, 0.91288470)  // feature 3: low-pass impact noise

instr 1                   // one feature of a sound effect
  // excitation signal path 1: poisson noise. p6 = initial lambda, p7 = final lambda, p8 = gain
  pvar:k = expon:k(p6, p3, p7)
  poiss:a = poisson:a(pvar)
  // excitation signal path 2: gaussian noise. p9 = initial variance, p10 = final variance, p11 = gain
  gvar:k = expon:k(p9, p3, p10)
  agauss:a = gauss:a(gvar)
  // excitation signal path 3: iterated impulses
  // p12 = initial time between impulses, p13 = final time, p14 = initial gain, p15 = final gain
  edur:k = expon:k(p12, p3, p13)
  eamp:k = expon:k(p14, p3, p15)
  imp:a = mpulse(eamp, edur)
  excite:a = poiss * p8 + agauss * p11 + imp
  // spectral invariant: a 4th-order all-pole filter
  ia1:i = table:i(0, p4)  // p4 = table with the coefficients
  ia2:i = table:i(1, p4)
  ia3:i = table:i(2, p4)
  ia4:i = table:i(3, p4)
  damp:k = p16            // shear: material, from -1 to 1
  freq:k = p17            // warp: size, from -1 to 1
  sig:a = zfilter2(excite, damp, freq, 1, 4, 1, ia1, ia2, ia3, ia4)
  env:k = linseg:k(1, p3 - 0.05, 1, 0.05, 0)
  sig = sig * env * p5
  outch 1, sig * sqrt(1 - p18), 2, sig * sqrt(p18)
endin
</CsInstruments>
<CsScore>
// A GLASS BREAKS
//ins  strt  dur  tab  gain      poi1   poi2    pgain  gau1  gau2  ggain  dt1  dt2  ig1     ig2     damp  warp   pan
i 1    0     2.5  1    0.011     0.02   .00004  1      .01   .01   0      10   10   .00001  .00001  0     0      .3
i 1    0     2.5  2    0.011     0.02   .00004  1      .01   .01   0      10   10   .00001  .00001  0     0      .7
i 1    0     .5   3    0.000242  .001   .001    0      .3    .001  1      10   10   .00001  .00001  0     0      .5

// A SMALL ONE
//ins  strt  dur  tab  gain      poi1   poi2    pgain  gau1  gau2  ggain  dt1  dt2  ig1     ig2     damp  warp   pan
i 1    3     1.5  1    0.015     0.006  .00004  1      .01   .01   0      10   10   .00001  .00001  0     0.25   .3
i 1    3     1.5  2    0.015     0.006  .00004  1      .01   .01   0      10   10   .00001  .00001  0     0.25   .7
i 1    3     .5   3    0.00033   .001   .001    0      .3    .001  1      10   10   .00001  .00001  0     0      .5

// A LARGE ONE
//ins  strt  dur  tab  gain      poi1   poi2    pgain  gau1  gau2  ggain  dt1  dt2  ig1     ig2     damp  warp   pan
i 1    5     3.5  1    0.0028    0.04   .00004  1      .01   .01   0      10   10   .00001  .00001  0     -0.35  .3
i 1    5     3.5  2    0.0028    0.04   .00004  1      .01   .01   0      10   10   .00001  .00001  0     -0.35  .7
i 1    5     .5   3    6.16e-05  .001   .001    0      .3    .001  1      10   10   .00001  .00001  0     0      .5
</CsScore>
</CsoundSynthesizer>
