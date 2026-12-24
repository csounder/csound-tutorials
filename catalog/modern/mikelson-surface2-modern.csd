<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-surface2-modern.csd: Terrain Bass and a Fourth Dimension
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1024, -7, 0, 512, 1, 512, 0)  // FADEIN/OUT/PANRLR
Tab4@global:i = ftgen(4, 0, 1024, -7, 1, 1024, 1)  // CONST 1
Tab5@global:i = ftgen(5, 0, 1024, -7, .5, 24, 1, 1000, 1)  // PITCH BEND

zakinit 50, 50

// radius modulator
instr 3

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

  zacl 0, 50                                      // clear audio channels 0 to 30
  zkcl 0, 50                                      // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// TERRAIN MAPPING
// Composition by hans mikelson february 1998
// All instruments in this composition were based on terrain mapping.

// a0 0 20
// a0 24 32

// TERRAIN BASS
// RADIUS MODULATION
//  STA DUR  AMP FQC PHASE OUTKCH
i 3 0.0 32.0 1.5 .5  0     1
i 3 0.0 32.0 1.5 .5  .25   2
//   STA  DUR AMP  PCH  KCH1 KCH2 PBENDTABLE
i 19 0.0  .5  .122 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 8.0  .5  .122 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 16.0 .5  .122 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 24.0 .5  .122 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 32.0 .5  .122 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 40.0 .5  .122 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  .122 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .

// LEAD 1
//   STA  DUR AMP  PCH  KCH1 KCH2 PBENDTABLE
i 19 8.0  2   .061 8.00 1    2    5
i 19 +    2   .    8.02 .    .    .
i 19 .    2   .    8.03 .    .    .
i 19 .    2   .    8.00 .    .    .
i 19 16.0 2   .061 8.00 1    2    5
i 19 +    2   .    8.02 .    .    .
i 19 .    2   .    8.03 .    .    .
i 19 .    2   .    8.00 .    .    .
i 19 24.0 2   .061 8.07 1    2    5
i 19 +    2   .    8.05 .    .    .
i 19 .    2   .    8.03 .    .    .
i 19 .    2   .    8.02 .    .    .

// DEEP SPACE GROWL
//  STA DUR AMP   PCH  WAMP OUTX OUTY OUTZ OUTW
i 5 12  12  .0214 8.00 10   1    2    3    4
i 5 20  12  .0183 8.07 10   1    2    3    4
// 4 SPACE PLANAR ROTATION
// Plane: 1=x-y, 2=x-z, 3=y-z, 4=x-w, 5=y-w, 6=z-w
//   STA DUR FQC  PHASE PLANE INX INY INZ INW OUTX OUTY OUTZ OUTW
i 51 12  20  0.08 0     1     1   2   3   4   5    6    7    8
i 51 12  20  0.15 0     6     5   6   7   8   9    10   11   12
i 51 12  20  0.05 0     5     9   10  11  12  13   14   15   16
// MIXER
//    STA DUR AMP FADER INCH1 INCH2
i 100 12  20  1   2     14    16

// CLEAR ZAK
//      Sta  Dur
i 110 12 20
</CsScore>
</CsoundSynthesizer>
