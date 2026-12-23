<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-4d-modern.csd: Terrain Mapping and Rotation in Four Dimensions
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// orchestra
// terrain mapping
// coded by hans mikelson february 13, 1998

zakinit 50, 50

// 4D
// w       =         sin^2*(sqrt(x^2+y^2+z^2))
instr 4

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)
  rminor:k = linseg:k(0.5, dur / 2, 5, dur / 2, 0.5)
  rmajor:k = rminor + 1

  sin1:a = oscil:a(rminor, fqc, 1)
  cos1:a = oscil:a(rminor, fqc, 1, 0.25)
  sin2:a = oscil:a(rmajor, fqc / 4, 1)
  cos2:a = oscil:a(rmajor, fqc / 4, 1, 0.25)

  ax:a = sin1 + cos2
  ay:a = cos1
  az:a = sin2

  az1:a = sin(sqrt(ax * ax + ay * ay + az * az))  // Compute the surface
  az = az1 * az1 - 0.5

  outs az * dclick, az * dclick

endin

// 4D
// w       =         sin^2*(sqrt(x^2+y^2+z^2))
instr 5

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  outch1:i = p6
  outch2:i = p7
  outch3:i = p8
  outch4:i = p9

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)
  rminor:k = linseg:k(0.5, dur / 2, 5, dur / 2, 0.5)
  rmajor:k = rminor + 1

  sin1:a = oscil:a(rminor, fqc, 1)
  cos1:a = oscil:a(rminor, fqc, 1, 0.25)
  sin2:a = oscil:a(rmajor, fqc / 4, 1)
  cos2:a = oscil:a(rmajor, fqc / 4, 1, 0.25)

  ax:a = sin1 + cos2
  ay:a = cos1
  az:a = sin2

  aw1:a = sin(sqrt(ax * ax + ay * ay + az * az))  // Compute the surface
  aw:a = aw1 * aw1 - 0.5

  zaw ax * dclick, outch1
  zaw ay * dclick, outch2
  zaw az * dclick, outch3
  zaw aw * dclick * 10, outch4

endin

// 3 space planar rotations
instr 50

  fqc:i = p4
  phase:i = p5
  plane:i = p6
  iinx:i = p7
  iny:i = p8
  iinz:i = p9
  outx:i = p10
  outy:i = p11
  ioutz:i = p12

  cost:k = oscil:k(1, fqc, 1, 0.25 + phase)
  sint:k = oscil:k(1, fqc, 1, phase)

  ax:a = zar(iinx)
  ay:a = zar(iny)
  az:a = zar(iinz)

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
  iinx:i = p7
  iny:i = p8
  iinz:i = p9
  inw:i = p10
  outx:i = p11
  outy:i = p12
  ioutz:i = p13
  outw:i = p14

  cost:k = oscil:k(1, fqc, 1, 0.25 + phase)
  sint:k = oscil:k(1, fqc, 1, phase)

  ax:a = zar(iinx)
  ay:a = zar(iny)
  az:a = zar(iinz)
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
  ayr = ay * cost + az * sint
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
  amp:i = p4
  nch1:i = p5
  nch2:i = p6

  in1:a = zar(nch1)
  in2:a = zar(nch2)

  outs in1 * amp, in2 * amp

endin

// clear audio & control channels
instr 110

  zacl 0, 50                                      // clear audio channels 0 to 30
  zkcl 0, 50                                      // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// SCORE

//  Sta Dur Amp Pch
i 4 0   2   .61 9.00

//  Sta Dur Amp  Pch  OutX OutY OutZ OutW
i 5 2   2   .061 9.00 1    2    3    4

// 3 Space Planar Rotation
// 1=X-Y Plane, 2=X-Z Plane, 3=Y-Z Plane
//     Sta  Dur  Fqc  Phase  Plane  InX  InY  InZ  OutX  OutY  OutZ
// I50  0    1.6   1.5  0      2      1    2    3    4     5     6

// 4 Space Planar Rotation
// Plane: 1=X-Y, 2=X-Z, 3=Y-Z, 4=X-W, 5=Y-W, 6=Z-W
//   Sta Dur Fqc Phase Plane InX InY InZ InW OutX OutY OutZ OutW
i 51 2   2   1.5 0     1     1   2   3   4   5    6    7    8
i 51 2   2   1.2 0     6     5   6   7   8   9    10   11   12
i 51 2   2   1.0 0     5     9   10  11  12  13   14   15   16

// Mixer
//    Sta Dur Amp InCh1 InCh2
i 100 2   2   1   14    16

// Clear Zak
//      Sta  Dur
i 110 2 2
</CsScore>
</CsoundSynthesizer>
