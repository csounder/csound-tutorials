<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1804.csd: One Bouncing Object, Five Materials and Sizes
; Michael A. Casey. From The Csound Book, CD-ROM chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; ONE FEATURE OF A SOUND EFFECT
; EXCITATION SIGNAL PATH 1: POISSON NOISE. P6 = INITIAL LAMBDA, P7 = FINAL LAMBDA, P8 = GAIN
kpvar     expon     p6, p3, p7
apoiss    poisson   kpvar
; EXCITATION SIGNAL PATH 2: GAUSSIAN NOISE. P9 = INITIAL VARIANCE, P10 = FINAL VARIANCE, P11 = GAIN
kgvar     expon     p9, p3, p10
agauss    gauss     kgvar
; EXCITATION SIGNAL PATH 3: ITERATED IMPULSES
; P12 = INITIAL TIME BETWEEN IMPULSES, P13 = FINAL TIME, P14 = INITIAL GAIN, P15 = FINAL GAIN
kedur     expon     p12, p3, p13
keamp     expon     p14, p3, p15
aimp      mpulse    keamp, kedur
aexcite   =         apoiss*p8+agauss*p11+aimp
; SPECTRAL INVARIANT: A 4TH-ORDER ALL-POLE FILTER
ia1       table     0, p4             ; P4 = TABLE WITH THE COEFFICIENTS
ia2       table     1, p4
ia3       table     2, p4
ia4       table     3, p4
kdamp     =         p16               ; SHEAR: MATERIAL, FROM -1 TO 1
kfreq     =         p17               ; WARP: SIZE, FROM -1 TO 1
asig      zfilter2  aexcite, kdamp, kfreq, 1, 4, 1, ia1, ia2, ia3, ia4
kenv      linseg    1, p3-.05, 1, .05, 0
asig      =         asig*kenv*p5
          outch     1, asig*sqrt(1-p18), 2, asig*sqrt(p18)
          endin
</CsInstruments>
<CsScore>
f1   0  8     -2 -3.06993251 4.28615604 -3.06553255 0.99720292 ; feature 1: glass, 3204 and 6165 Hz
f2   0  8     -2 -2.03849548 2.75884341 -2.03471625 0.99660429 ; feature 2: glass, 4822 and 9274 Hz
f3   0  8     -2 -3.89971191 5.71268313 -3.72584673 0.91288470 ; feature 3: low-pass impact noise

; GLASS
; ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    0     2    1    0.0144    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .4
i 1    0     2    2    0.0096    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .6
i 1    0     2    3    0.0004    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

; METAL: THE POLES MOVE TOWARDS THE UNIT CIRCLE
; ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    2.5   2    1    0.0135    .001  .001  0      .01   .01   0      .42  .02  1    .02  0.8     0      .4
i 1    2.5   2    2    0.009     .001  .001  0      .01   .01   0      .42  .02  1    .02  0.8     0      .6
i 1    2.5   2    3    0.000375  .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

; PLASTIC: THE POLES MOVE AWAY FROM IT
; ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    5     2    1    0.0144    .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  0      .4
i 1    5     2    2    0.0096    .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  0      .6
i 1    5     2    3    0.0004    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

; A LARGE GLASS: THE POLES MOVE DOWN IN FREQUENCY
; ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    7.5   2    1    0.00495   .001  .001  0      .01   .01   0      .42  .02  1    .02  0       -0.6   .4
i 1    7.5   2    2    0.0033    .001  .001  0      .01   .01   0      .42  .02  1    .02  0       -0.6   .6
i 1    7.5   2    3    0.000138  .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5

; WOOD: AWAY FROM THE CIRCLE, AND DOWN
; ins  strt  dur  tab  gain      poi1  poi2  pgain  gau1  gau2  ggain  dt1  dt2  ig1  ig2  damp    warp   pan
i 1    10    2    1    0.00297   .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  -0.75  .4
i 1    10    2    2    0.00198   .001  .001  0      .01   .01   0      .42  .02  1    .02  -0.012  -0.75  .6
i 1    10    2    3    8.25e-05  .001  .001  0      .01   .01   0      .42  .02  1    .02  0       0      .5
</CsScore>
</CsoundSynthesizer>
