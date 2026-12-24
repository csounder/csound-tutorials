<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-plana-modern.csd: A Curve on a Turning Ball
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE

zakinit 30, 30

// spherical lissajous figures
instr 5

  fqc:i = cpspch(p5)
  iu:i = p6
  iv:i = p7
  rt2:i = sqrt(2)
  radius:i = 1
  outx:i = p8
  outy:i = p9
  ioutz:i = p10

  ampenv:k = linseg:k(0, 0.001, p4, p3 - 0.002, p4, 0.001, 0) // declick

  // cosines
  cosu:a = oscil:a(1, iu * fqc, 1, 0.25)
  cosv:a = oscil:a(1, iv * fqc, 1, 0.25)

  // sines
  sinu:a = oscil:a(1, iu * fqc, 1)
  sinv:a = oscil:a(1, iv * fqc, 1)

  // compute x and y for spherical lissajous
  ax:a = radius * sinu * cosv
  ay:a = radius * sinu * sinv
  az:a = radius * cosu

  // output to ZAK channels
  zawm ampenv * ax, outx
  zawm ampenv * ay, outy
  zawm ampenv * az, ioutz

endin

instr 50

  fqc:i = p4
  phase:i = p5
  plane:i = p6
  nxx:i = p7
  iny:i = p8
  nzz:i = p9
  outx:i = p10
  outy:i = p11
  ioutz:i = p12

  cost:k = oscil:k(1, fqc, 1, 0.25 + phase)
  sint:k = oscil:k(1, fqc, 1, phase)

  ax:a = zar(nxx)
  ay:a = zar(iny)
  az:a = zar(nzz)

  // rotation in x-y plane
  if (plane != 1) goto next1
  axr:a = ax * cost + ay * sint
  ayr:a = -ax * sint + ay * cost
  azr:a = az
  goto next3

  // rotation in x-z plane
next1:
  if (plane != 2) goto next2
  axr = ax * cost + az * sint
  ayr = ay
  azr = -ax * sint + az * cost
  goto next3

  // rotation in y-z plane
next2:
  axr = ax
  ayr = ay * cost + az * sint
  azr = -ay * sint + az * cost

  // output to ZAK channels
next3:
  zaw axr, outx
  zaw ayr, outy
  zaw azr, ioutz

endin

// mixer
instr 100

  in1:i = p4
  in2:i = p5

  // read the ZAK channels
  a1:a = zar(in1)
  a2:a = zar(in2)

  // output the results
  outs a1, a2

  // clear the audio channels
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// SPHERICAL LISSAJOUS
//  Sta Dur Amp  Frqc U   V   OutX OutY OutZ
i 5 0   .6  .458 7.04 3   2   1    2    3
i 5 +   .4  .549 5.11 5.6 .4  .    .    .
i 5 .   .4  .    6.07 2   8.5 .    .    .
i 5 .   .2  .412 6.02 4   5   .    .    .

// PLANAR ROTATION
// 1=X-Y PLANE, 2=X-Z PLANE, 3=Y-Z PLANE
//   Sta Dur Fqc Phase Plane InX InY InZ OutX OutY OutZ
i 50 0   1.6 1.5 0     2     1   2   3   4    5    6
i 50 0   1.6 1.8 0     3     4   5   6   7    8    9

// MIXER
//    Sta Dur In1 In2
i 100 0   1.6 4   6
</CsScore>
</CsoundSynthesizer>
