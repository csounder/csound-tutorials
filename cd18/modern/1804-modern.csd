<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1804-modern.csd: One Bouncing Object, Five Materials and Sizes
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
// GLASS
//ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    0     2    1    0.0144    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .4
i 1    0     2    2    0.0096    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .6
i 1    0     2    3    0.0004    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

// METAL: THE POLES MOVE TOWARDS THE UNIT CIRCLE
//ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    2.5   2    1    0.0135    .001  .001  0      .01   .01   0      .42  .02  1    .02  0.8     0      .4
i 1    2.5   2    2    0.009     .001  .001  0      .01   .01   0      .42  .02  1    .02  0.8     0      .6
i 1    2.5   2    3    0.000375  .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

// PLASTIC: THE POLES MOVE AWAY FROM IT
//ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    5     2    1    0.0144    .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  0      .4
i 1    5     2    2    0.0096    .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  0      .6
i 1    5     2    3    0.0004    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

// A LARGE GLASS: THE POLES MOVE DOWN IN FREQUENCY
//ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    7.5   2    1    0.00495   .001  .001  0      .01   .01   0      .42  .02  1    .02  0       -0.6   .4
i 1    7.5   2    2    0.0033    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       -0.6   .6
i 1    7.5   2    3    0.000138  .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

// WOOD: AWAY FROM THE CIRCLE, AND DOWN
//ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    10    2    1    0.00297   .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  -0.75  .4
i 1    10    2    2    0.00198   .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  -0.75  .6
i 1    10    2    3    8.25e-05  .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5
</CsScore>
</CsoundSynthesizer>
