<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// costello-space-modern.csd: Space: Granular Study
// Sean Costello. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 20
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 9, .5, 1, 0)
Tab2@global:i = ftgen(2, 0, 65536, -1, "apocalypse.aiff", 0, 4, 0)
Tab3@global:i = ftgen(3, 0, 1024, 19, .5, 1, 270, 1)
Tab4@global:i = ftgen(4, 0, 16384, 10, 1)
Tab5@global:i = ftgen(5, 0, 1024, 1, "angle.aiff", 0, 0, 1)

ga1@global:a init 0
ga2@global:a init 0

instr 1

  windfun:i = 1
  sampfun:i = 2
  beg:i = 0
  windsize:i = 2000
  windrand:i = 1500
  overlap:i = 83
  dur:i = p3
  begtime:i = p4
  endtime:i = p5
  amp:i = p6
  begpitch:i = p7
  endpitch:i = p8
  ichan1:i = sqrt(p9)
  ichan2:i = sqrt(1 - p9)
  ienv:i = p10

  timpnt:k = linseg:k(begtime, dur, endtime)
  resamp:a = linseg:a(begpitch, dur, endpitch)

  sig:a sndwarp 0.1, timpnt, resamp, sampfun, beg, windsize, windrand, overlap, windfun, 1

  kenv:k = linseg:k(0, dur * ienv, amp, dur - (dur * 2 * ienv), amp, dur * ienv, 0)

  aout:a = sig * kenv
  achan1:a = ichan1 * aout
  achan2:a = ichan2 * aout

  outs achan1, achan2

endin

instr 2

  dur:i = p3
  ifreq:i = p4
  amp:i = p5
  wherebeg:i = 0
  whereend:i = 0.55
  speed:a = linseg:a(wherebeg, dur, whereend)
  oct:k = linseg:k(0, dur, 0.5)
  distance:k = linseg:k(1, dur * 0.4, 3, dur * 0.3, 1, dur * 0.3, 2)
  kfreq:k = (ifreq * 340) / (340 + 3 * distance)

  krnd:k = randi:k(2, 15)
  rndw:k = randi:k(0.008, 20)
  osc:k = oscili:k(3, 5, 4)
  sig1:a = fog(0.25, ifreq + krnd + osc, 1, speed, oct, 10, 0.005, 0.028 + rndw, 0.005, 300, 2, 3, p3)

  rnd2:k = randi:k(1.7, 13)
  osc2:k = oscili:k(3.2, 5.7, 4)
  rndw2:k = randi:k(0.01, 15)
  sig2:a = fog(0.25, ifreq + rnd2 + osc2 + 2, 1, speed + 0.011, oct, 10, 0.005, 0.028 + rndw2, 0.005, 300, 2, 3, p3)

  rnd3:k = randi:k(1.6, 17)
  osc3:k = oscili:k(3.4, 4.3, 4)
  rndw3:k = randi:k(0.007, 13)
  sig3:a = fog(0.25, ifreq + rnd3 + osc3 - 1.7, 1, speed + 0.019, oct, 10, 0.005, 0.028 + rndw3, 0.005, 300, 2, 3, p3)

  rnd4:k = randi:k(1.8, 11)
  osc4:k = oscili:k(3.1, 4.83, 4)
  rndw4:k = randi:k(0.009, 14)
  sig4:a = fog(0.25, ifreq + rnd4 + osc4 + 0.8, 1, speed + 0.0273, oct, 10, 0.005, 0.028 + rndw4, 0.005, 300, 2, 3, p3)

  env:k = linseg:k(0, 2, amp, dur - 5, amp, 3, 0)

  asum:a = (sig1 + sig2 + sig3 + sig4) * env

  rndist:k = randi:k(40, ifreq * 0.0019)
  degree:k = linseg:k(0, dur * 0.6, 90, dur * 0.4, 22)

  a2:a, a1:a locsig asum, degree + rndist, distance, 0.1
  ar2:a, ar1:a locsend

  ga1 = ga1 + ar1
  ga2 = ga2 + ar2

  outs a1, a2

endin

instr 3

  dur:i = p3
  ifreq:i = p4
  amp:i = p5
  vibbeg:i = p6
  vibend:i = p7
  wherebeg:i = 0.16
  whereend:i = 0.223
  begdist:i = p8
  middist1:i = p9
  middist2:i = p10
  enddist:i = p11

  speed:a = linseg:a(wherebeg, dur, whereend)
  oct:k = linseg:k(0, dur, 0.5)
  kfreq:k = linseg:k(vibbeg, dur, vibend)
  depth:k = linseg:k(25, dur, 100)
  osc1:k = oscili:k(depth, kfreq, 5)
  osc2:k = oscili:k(osc1, 15, 4)
  distance:k = linseg:k(begdist, dur * 0.4, middist1, dur * 0.3, middist2, dur * 0.3, enddist)
  kfreq = (ifreq * 340) / (340 + distance)

  sig1:a = fog(0.25, kfreq + osc2, 1, speed, oct, 10, 0.005, 0.028, 0.005, 300, 2, 3, p3)

  sig2:a = fog(0.25, kfreq + 1.7 + osc2, 1, speed, oct, 10, 0.005, 0.028, 0.005, 300, 2, 3, p3)

  sig3:a = fog(0.25, kfreq - 1.3 + osc2, 1, speed, oct, 10, 0.005, 0.028, 0.005, 300, 2, 3, p3)

  env:k = linseg:k(0, dur * 0.1, amp, dur - (dur * 0.4), amp, dur * 0.3, 0)

  asum:a = (sig1 + sig2 + sig3) * env * 0.8

  fc1:k = linseg:k(ifreq, dur * 0.5, 3500 * amp, dur * 0.5, ifreq)
  fq1:k = expseg:k(100, dur * 0.3, 1000, dur * 0.7, 5000)
  fq2:k = expseg:k(50, dur * 0.6, 10000, dur * 0.4, 2000)
  filt1:a = reson(asum, fc1, fq1, 1)
  filt2:a = reson(asum, ifreq, fq2, 1)

  sum2:a = filt1 + filt2

  rndist:k = randi:k(25, ifreq * 0.0007)
  kline:k = linseg:k(p12, dur * 0.6, p13, dur * 0.4, p14)
  degree:k = rndist + kline

  a1:a, a2:a locsig sum2, degree, distance, 0.1
  ar1:a, ar2:a locsend

  ga1 = ga1 + ar1
  ga2 = ga2 + ar2

  outs a1, a2

endin

instr 99  // reverb instrument

  a1:a = reverb2(ga1, 3.2, 0.5)
  a2:a = reverb2(ga2, 3.33, 0.5)

  outs a1, a2

  ga1 = 0
  ga2 = 0

endin
</CsInstruments>
<CsScore>
i 1 3  20 .1  .13 5 1   .8   .3  .37
i 1 4  20 .04 .14 5 .7  1    .7  .36
i 1 10 20 .36 .39 2 1   .8   .1  .4
i 1 13 18 .38 .36 2 .9  1.03 .9  .42
i 1 20 40 .13 .04 3 .2  .6   .44 .35
i 1 25 34 .05 .12 3 1.4 1.7  .63 .31
i 1 30 29 .12 .04 3 .25 .7   .63 .33

i 2 14   45 82.5  1.3
i 2 15   44 137.5 1
i 2 17   40 165   1.2
i 2 16   44 198   1
i 2 20.1 39 275   1
i 2 25.5 34 247.5 1
i 2 30   30 137.5 1
i 2 18   42 330   1
i 2 35   24 82.5  1.5
i 2 37   22 138   1.1
i 2 42   18 248   1.7
i 2 42.3 17 309   1.7

i 3 0  7  660 1.7 1.3 4.2  9  1 1  8  90 0  90
i 3 5  20 618 1.3 4.1 1.98 1  9 1  10 0  90 37
i 3 11 17 330 1.2 1.8 3.1  10 1 10 1  22 87 0
i 3 15 18 275 1   3.9 2.3  10 5 1  10 77 11 90
i 3 21 15 550 1.2 6.4 2.1  1  3 10 1  45 90 0
i 3 25 33 396 1.3 2.3 3.2  10 1 1  8  45 0  90
i 3 40 20 495 1.5 4.5 1.3  1  8 1  10 90 0  90

i 99 0 64
e
</CsScore>
</CsoundSynthesizer>
