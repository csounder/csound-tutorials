<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-slidflut-modern.csd: Perry Cook's Slide Flute
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// physical models
// coded:  1/22/97 hans mikelson

// perry cook's slide flute

instr 2
  setksmps 1
  flute1:a init 0

  // flow setup

  env1:k = linseg:k(0, 0.05, 1.1 * p4, 0.1, 0.98 * p4, p3 - 0.15, 0.95 * p4)
  env2:k = linseg:k(1, p3 - 0.01, 1, 0.01, 0)
  flow1:a = rand:a(env1)
  flow1 = flow1 / p4
  sum1:a = flow1 * 0.0356 + env1 / p4
  sum2:a = sum1 + flute1 * 0.4

  // embouchure

  ax:a delayr 1 / p5 / 4
  delayw sum2
  poly:a = ax - ax * ax * ax
  sum3:a = poly + flute1 * 0.4

  value:a = tone(sum3, 8 * p5)

  // bore

  flute1 delayr 1 / p5 / 2
  delayw value

  outall value * p4 * env2
endin
</CsInstruments>
<CsScore>
//  START DUR AMPLITUDE PITCH
i 2 0     .4  .488      220
i 2 .4    .2  .366      258.3
i 2 .6    .   .397      289.5
i 2 .8    .   .427      328.9
i 2 1     .   .458      440
i 2 1.2   .   .488      289.5
i 2 1.4   .   .427      328.9
i 2 1.6   .4  .488      258.3
i 2 2     .2  .519      516.6
i 2 2.2   .   .458      440
i 2 2.4   .   .519      386.4
i 2 2.6   .   .458      440
i 2 2.8   .   .427      289.5
i 2 3.    .4  .519      328.9
</CsScore>
</CsoundSynthesizer>
