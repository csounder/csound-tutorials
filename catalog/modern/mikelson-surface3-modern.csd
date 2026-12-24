<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-surface3-modern.csd: Terrain Bass
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab3@global:i = ftgen(3, 0, 1024, -7, 0, 1024, 1)  // UPSAW/FADEIN/PANRL
Tab6@global:i = ftgen(6, 0, 1024, -7, 1, 1024, 1)  // CONST1/PANL
Tab7@global:i = ftgen(7, 0, 1024, -7, .5, 1024, .5)  // CONST.5/PANC
Tab8@global:i = ftgen(8, 0, 1024, -7, 0, 1024, 0)  // CONST0/PANR
Tab9@global:i = ftgen(9, 0, 1024, -7, 0, 256, 1, 768, 1)  // VOICE AMP
Tab10@global:i = ftgen(10, 0, 1024, -7, .5, 256, .2, 768, .8)  // VOICE PAN CRL
Tab11@global:i = ftgen(11, 0, 1024, -7, .5, 256, .8, 768, .2)  // VOICE PAN CLR
Tab25@global:i = ftgen(25, 0, 1024, -7, 1, 500, 1, 24, 1.5, 500, 1.5)  // DNSAW/FADEOUT/PANLR

zakinit 50, 50

// radius modulator
instr 3
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = p5
  phase:i = p6
  ioutch:i = p7

  rad1:k = oscili:k(amp, fqc, 1, phase)           // modulation
  kout:k = rad1 + 2 * amp                         // make it positive
  zkw kout, ioutch                                // send it out on the k-channel

endin

// 4D
// w=sin^2*(sqrt(x^2+y^2+z^2))
instr 5
  setksmps 1

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  wamp:i = p6
  outch1:i = p7
  outch2:i = p8
  outch3:i = p9
  outch4:i = p10

  dclick:k = linseg:k(0, 0.02, amp, dur - 0.04, amp, 0.02, 0)
  // krminor       linseg         .5, idur/2, 5, idur/2, .5
  rminor:k = oscil:k(5, 0.2, 1)
  rminor = rminor + 6
  rmajor:k = rminor + 1

  sin1:a = oscil:a(rminor, fqc, 1)
  cos1:a = oscil:a(rminor, fqc, 1, 0.25)
  sin2:a = oscil:a(rmajor, fqc / 4, 1)
  cos2:a = oscil:a(rmajor, fqc / 4, 1, 0.25)

  ax:a = sin1 + cos2
  ay:a = cos1
  az:a = sin2

  aw1:a = sin(sqrt(ax * ax + ay * ay + az * az))  // compute the surface
  aw:a = aw1 * aw1 - 0.5

  zawm ax * dclick, outch1
  zawm ay * dclick, outch2
  zawm az * dclick, outch3
  zawm aw * dclick * wamp, outch4

endin

// terrain mapped bass
// z=sqrt(x^4+y^4-x^2-y^2-x^2Y^2+1)
instr 19
  setksmps 1

  dur:i = p3
  iamp:i = p4
  amp1:a init iamp
  ifqc:i = cpspch(p5)
  kch1:i = p6
  kch2:i = p7
  bndtab:i = p8

  kamp:k = linseg:k(0, 0.01, 2, 0.1, 1.5, dur - 0.21, 1, 0.1, 0)

  rad1:k = zkr(kch1)
  rad2:k = zkr(kch2)

  bend:k = oscil:k(1, 1 / dur, bndtab)
  kfqc:k = bend * ifqc

  sin1:a = oscil:a(rad1, kfqc, 1)
  cos1:a = oscil:a(rad1, kfqc, 1, 0.25)
  sin2:a = oscil:a(rad2, kfqc, 1, 0.5)
  cos2:a = oscil:a(rad2, kfqc, 1, 0.75)

  ax1:a = sin1 + 0.35
  ay1:a = cos1 - 0.80
  ax2:a = sin2 + 0.5
  ay2:a = cos2 - 0.20

  xsq1:a = ax1 * ax1
  ysq1:a = ay1 * ay1
  xsq2:a = ax2 * ax2
  ysq2:a = ay2 * ay2

  // compute the surface
  az1:a = sqrt(xsq1 * xsq1 + ysq1 * ysq1 - xsq1 - ysq1 - xsq1 * ysq1 + 1)
  az2:a = sqrt(xsq2 * xsq2 + ysq2 * ysq2 - xsq2 - ysq2 - xsq2 * ysq2 + 1)

  bal1:a = balance(az1, amp1)
  bal2:a = balance(az2, amp1)

  out1:a = atone(bal1, 10)
  out2:a = atone(bal2, 10)

  outs out1 * kamp, out2 * kamp

endin

// 3 space planar rotations
instr 50
  setksmps 1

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

next3:
  zaw axr, outx
  zaw ayr, outy
  zaw azr, ioutz

endin

// 4 space planar rotations
instr 51
  setksmps 1

  fqc:i = p4
  phase:i = p5
  plane:i = p6
  nxx:i = p7
  iny:i = p8
  nzz:i = p9
  inw:i = p10
  outx:i = p11
  outy:i = p12
  ioutz:i = p13
  outw:i = p14

  cost:k = oscil:k(1, fqc, 1, 0.25 + phase)
  sint:k = oscil:k(1, fqc, 1, phase)

  ax:a = zar(nxx)
  ay:a = zar(iny)
  az:a = zar(nzz)
  aw:a = zar(inw)

  // rotation in x-y plane
  if (plane != 1) goto next1
  axr:a = ax * cost + ay * sint
  ayr:a = -ax * sint + ay * cost
  azr:a = az
  awr:a = aw
  goto nextend

  // rotation in x-z plane
next1:
  if (plane != 2) goto next2
  axr = ax * cost + az * sint
  ayr = ay
  azr = -ax * sint + az * cost
  awr = aw
  goto nextend

  // rotation in y-z plane
next2:
  if (plane != 3) goto next3
  axr = ax
  ayr = ay * cost + az * sint
  azr = -ay * sint + az * cost
  awr = aw
  goto nextend

  // rotation in x-w plane
next3:
  if (plane != 4) goto next4
  axr = ax * cost + aw * sint
  ayr = ay
  azr = az
  awr = -ax * sint + aw * cost
  goto nextend

  // rotation in y-w plane
next4:
  if (plane != 5) goto next5
  axr = ax
  ayr = ay * cost + aw * sint
  azr = az
  awr = -ay * sint + aw * cost
  goto nextend

  // rotation in z-w plane
next5:
  if (plane != 6) goto nextend
  axr = ax
  ayr = ay
  azr = az * cost + aw * sint
  awr = -az * sint + aw * cost

nextend:
  zaw axr, outx
  zaw ayr, outy
  zaw azr, ioutz
  zaw awr, outw

endin

// mixer section
instr 100
  setksmps 1

  dur:i = p3
  iamp:i = p4
  fadtab:i = p5
  nch1:i = p6
  nch2:i = p7

  in1:a = zar(nch1)
  in2:a = zar(nch2)

  kamp:k = oscili:k(iamp, 1 / dur, fadtab)
  outs in1 * kamp, in2 * kamp

endin

// clear audio & control channels
instr 110
  setksmps 1

  zacl 0, 50                                      // clear audio channels 0 to 30
  zkcl 0, 50                                      // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// TERRAIN MAPPING INSTRUMENTS
// Coded by hans mikelson february-april, 1998
// a0 0 16

// MIXER TABLES
// 3=fadein, 5=fadeout, 6=const1, 7=const.5
f 4 0 1024 -7 0 512 1 512 0  // TRI/PAN RLR/FADE IN&OUT
f 5 0 1024 -7 1 1024 0  // DNSAW/FADEOUT/PANLR

f 4 0 1024 -7 .25 128 1.2 128 1 768 1 128 .25
f 5 0 1024 -7 .25 128 1.2 128 1 768 2 128 .25
//   STA DUR AMP  PCH  MODDEPTH MODRATE PBENDTABLE
i 19 0.0 .8  .244 7.00 3        .5      4
i 19 +   .4  .244 8.05 3        .5      5
i 19 .   .4  .244 8.03 3        .5      6
i 19 .   .8  .244 7.07 3        .5      4
i 19 .   4.0 .244 7.00 3        .5      5

//    sta  dur  amp    pch   moddepth  modrate  modphase  pbendtable
// C
// I20  0.0  6.4  1000   6.00  16        .15     .47       25
// I20  .    .    .      7.00  16        .20     .55       .
// I20  .    .    .      7.07  16        .24     .62       .
// I20  .    .    .      8.00  16        .27     .70       .
// I20  .    .    .      8.04  16        .30     .80       .
// F
// I20  0.0  6.4  1000   6.05  16        .15     .47       25
// I20  .    .    .      7.05  16        .20     .55       .
// I20  .    .    .      7.09  16        .24     .62       .
// I20  .    .    .      8.00  16        .27     .70       .
// I20  .    .    .      8.05  16        .30     .80       .
// C
// I10  8.0  4.0  1000   6.00  16        .15     .47       5
// I10  .    .    .      7.00  16        .20     .55       .
// I10  .    .    .      7.07  16        .24     .62       .
// I10  .    .    .      8.00  16        .27     .70       .
// I10  .    .    .      8.03  16        .30     .80       .
// F
// I10 12.0  4.0  1000   6.04  16        .15     .47       5
// I10  .    .    .      7.04  16        .20     .55       .
// I10  .    .    .      7.10  16        .24     .62       .
// I10  .    .    .      8.00  16        .27     .70       .
// I10  .    .    .      8.07  16        .30     .80       .
</CsScore>
</CsoundSynthesizer>
