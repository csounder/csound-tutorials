<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1803.csd: Smashing Glass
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

; A GLASS BREAKS
; ins  strt  dur  tab  gain      poi1   poi2    pgain  gau1  gau2  ggain  dt1  dt2  ig1     ig2     damp  warp   pan
i 1    0     2.5  1    0.011     0.02   .00004  1      .01   .01   0      10   10   .00001  .00001  0     0      .3
i 1    0     2.5  2    0.011     0.02   .00004  1      .01   .01   0      10   10   .00001  .00001  0     0      .7
i 1    0     .5   3    0.000242  .001   .001    0      .3    .001  1      10   10   .00001  .00001  0     0      .5

; A SMALL ONE
; ins  strt  dur  tab  gain      poi1   poi2    pgain  gau1  gau2  ggain  dt1  dt2  ig1     ig2     damp  warp   pan
i 1    3     1.5  1    0.015     0.006  .00004  1      .01   .01   0      10   10   .00001  .00001  0     0.25   .3
i 1    3     1.5  2    0.015     0.006  .00004  1      .01   .01   0      10   10   .00001  .00001  0     0.25   .7
i 1    3     .5   3    0.00033   .001   .001    0      .3    .001  1      10   10   .00001  .00001  0     0      .5

; A LARGE ONE
; ins  strt  dur  tab  gain      poi1   poi2    pgain  gau1  gau2  ggain  dt1  dt2  ig1     ig2     damp  warp   pan
i 1    5     3.5  1    0.0028    0.04   .00004  1      .01   .01   0      10   10   .00001  .00001  0     -0.35  .3
i 1    5     3.5  2    0.0028    0.04   .00004  1      .01   .01   0      10   10   .00001  .00001  0     -0.35  .7
i 1    5     .5   3    6.16e-05  .001   .001    0      .3    .001  1      10   10   .00001  .00001  0     0      .5
</CsScore>
</CsoundSynthesizer>
