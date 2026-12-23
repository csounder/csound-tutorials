<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varo-50strings2-modern.csd: DX7 String Ensemble 2
// Jonathan Varo and Russell Pinkston. From The Csound Catalog: Varo and Pinkston DX7 Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, 7, 0, 10, .003, 10, .013, 10, .031, 10, .079, 10, .188, 10, .446, 5, .690, 5, 1.068, 5, 1.639, 5, 2.512, 5, 3.894, 5, 6.029, 5, 9.263, 4, 13.119, 29, 13.119)
Tab3@global:i = ftgen(3, 0, 128, 7, 0, 128, 1)
Tab5@global:i = ftgen(5, 0, 128, -7, .00001, 31, .00001, 4, .02, 5, .06, 10, .14, 10, .24, 10, .35, 10, .50, 10, .70, 5, .86, 4, 1.0, 29, 1.0)
Tab7@global:i = ftgen(7, 0, 128, -7, .00001, 10, .25, 10, .35, 10, .43, 10, .52, 10, .59, 10, .70, 10, .77, 10, .84, 10, .92, 9, 1.0, 29, 1.0)
Tab8@global:i = ftgen(8, 0, 128, -7, 0, 10, .000477, 10, .002, 10, .00493, 10, .01257, 10, .02992, 10, .07098, 5, .10981, 5, .16997, 5, .260855, 5, .39979, 5, .61974, 5, .95954, 5, 1.47425, 4, 2.08795, 29, 2.08795)
Tab9@global:i = ftgen(9, 0, 129, 9, .25, 1, 0)
Tab10@global:i = ftgen(10, 0, 8, -7, 0, 8, 1)
Tab11@global:i = ftgen(11, 0, 8, -6, 0, 8, 6)

// Yamaha DX7 Algorithm 09
instr 1
  ihold
  dur:i = abs(p3)
  base:i = (exp((p4 / 12) * log(2)) / log(2.71828183)) * 8.175
  roct:i = octcps(p4)
  rbase:i = octpch(4.09)
  rrange:i = octpch(13.06) - rbase
  iveloc:i = p5
  op1fn:i = p10
  op2fn:i = p11
  op3fn:i = p12
  op4fn:i = p13
  op5fn:i = p14
  op6fn:i = p15
  ampfn:i = p16
  pkamp:i = p17
  rsfn:i = p18
  devfn:i = p19
  risefn:i = p20
  decfn:i = p21
  vsfn:i = p22
  velfn:i = p23
  iveloc = table:i(iveloc, velfn)
  iveloc = iveloc * 1.10
  feedfn:i = p24
  feed:i = table:i(p25, feedfn)
  feed = feed / (2 * 3.14159)
  detfac:i = 4
  map128:i = 127 / 99
  rscl:i = table:i((roct - rbase) / rrange * 127, rsfn)
  rscl = rscl * 6
  iop:i = 1
  opfn:i = op1fn
loop:
  // read operator parameters
  lvl:i = table:i(0, opfn)
  vel:i = table:i(1, opfn)
  egr1:i = table:i(2, opfn)
  egr2:i = table:i(3, opfn)
  egr3:i = table:i(4, opfn)
  egr4:i = table:i(5, opfn)
  egl1:i = table:i(6, opfn)
  egl2:i = table:i(7, opfn)
  egl3:i = table:i(8, opfn)
  egl4:i = table:i(9, opfn)
  ams:i = table:i(10, opfn)
  imode:i = table:i(11, opfn)
  freq:i = table:i(12, opfn)
  det:i = table:i(13, opfn)
  rss:i = table:i(14, opfn)
  // initialize operator
  ihz:i = (imode > 0 ? freq : base * freq) + det / detfac
  amp:i = lvl / 99
  vfac:i = table:i(vel, vsfn)

  egl1 = amp * egl1
  egl2 = amp * egl2
  egl3 = amp * egl3
  egl4 = amp * egl4

  egl1 = egl1 * (1 - vfac) + egl1 * vfac * iveloc
  egl2 = egl2 * (1 - vfac) + egl2 * vfac * iveloc
  egl3 = egl3 * (1 - vfac) + egl3 * vfac * iveloc
  egl4 = egl4 * (1 - vfac) + egl4 * vfac * iveloc

  irs:i = rscl * rss
  egr1 = (egr1 + irs > 99 ? 99 : egr1 + irs)
  egr2 = (egr2 + irs > 99 ? 99 : egr2 + irs)
  egr3 = (egr3 + irs > 99 ? 99 : egr3 + irs)
  egr4 = (egr4 + irs > 99 ? 99 : egr4 + irs)

  rfn:i = (egl1 > egl4 ? risefn : decfn)
  egd1:i = table:i(egr1, rfn)      // convert rate->dur
  pct1:i = table:i(egl4, rfn + 1)  // pct fn is next one
  pct2:i = table:i(egl1, rfn + 1)
  egd1 = abs(egd1 * pct1 - egd1 * pct2)
  egd1 = (egd1 == 0 ? 0.001 : egd1)

  rfn = (egl2 > egl1 ? risefn : decfn)
  egd2:i = table:i(egr2, rfn)
  pct1 = table:i(egl1, rfn + 1)
  pct2 = table:i(egl2, rfn + 1)
  egd2 = abs(egd2 * pct1 - egd2 * pct2)
  egd2 = (egd2 == 0 ? 0.001 : egd2)

  rfn = (egl3 > egl2 ? risefn : decfn)
  egd3:i = table:i(egr3, rfn)
  pct1 = table:i(egl2, rfn + 1)
  pct2 = table:i(egl3, rfn + 1)
  egd3 = abs(egd3 * pct1 - egd3 * pct2)
  egd3 = (egd3 == 0 ? 0.001 : egd3)

  egd4:i = table:i(egr4, decfn)
  if (egl3 <= egl4) igoto resume
  pct1 = table:i(egl3, rfn + 1)
  pct2 = table:i(egl4, rfn + 1)
  egd4 = abs(egd4 * pct1 - egd4 * pct2)
  egd4 = (egd4 == 0 ? 0.001 : egd4)

resume:
  if (iop > 1) igoto op2
op1:
  i1egd1:i = egd1
  i1egd2:i = egd2
  i1egd3:i = egd3
  i1egd4:i = egd4
  i1egl1:i = egl1
  i1egl2:i = egl2
  i1egl3:i = egl3
  i1egl4:i = egl4
  i1ams:i = ams
  i1hz:i = ihz
  iop = iop + 1
  opfn = op2fn
  igoto loop

op2:
  if (iop > 2) igoto op3
  i2egd1:i = egd1
  i2egd2:i = egd2
  i2egd3:i = egd3
  i2egd4:i = egd4
  i2egl1:i = egl1
  i2egl2:i = egl2
  i2egl3:i = egl3
  i2egl4:i = egl4
  i2ams:i = ams
  i2hz:i = ihz
  iop = iop + 1
  opfn = op3fn
  igoto loop

op3:
  if (iop > 3) igoto op4
  i3egd1:i = egd1
  i3egd2:i = egd2
  i3egd3:i = egd3
  i3egd4:i = egd4
  i3egl1:i = egl1
  i3egl2:i = egl2
  i3egl3:i = egl3
  i3egl4:i = egl4
  i3ams:i = ams
  i3hz:i = ihz
  iop = iop + 1
  opfn = op4fn
  igoto loop

op4:
  if (iop > 4) igoto op5
  i4egd1:i = egd1
  i4egd2:i = egd2
  i4egd3:i = egd3
  i4egd4:i = egd4
  i4egl1:i = egl1
  i4egl2:i = egl2
  i4egl3:i = egl3
  i4egl4:i = egl4
  i4ams:i = ams
  i4hz:i = ihz
  iop = iop + 1
  opfn = op5fn
  igoto loop

op5:
  if (iop > 5) igoto op6
  i5egd1:i = egd1
  i5egd2:i = egd2
  i5egd3:i = egd3
  i5egd4:i = egd4
  i5egl1:i = egl1
  i5egl2:i = egl2
  i5egl3:i = egl3
  i5egl4:i = egl4
  i5ams:i = ams
  i5hz:i = ihz
  iop = iop + 1
  opfn = op6fn
  igoto loop

op6:
  i6egd1:i = egd1
  i6egd2:i = egd2
  i6egd3:i = egd3
  i6egd4:i = egd4
  i6egl1:i = egl1
  i6egl2:i = egl2
  i6egl3:i = egl3
  i6egl4:i = egl4
  i6ams:i = ams
  i6hz:i = ihz

  timout dur, 999, final           // skip during final decay
  k1sus:k = linseg:k(i1egl4, i1egd1, i1egl1, i1egd2, i1egl2, i1egd3, i1egl3, 1, i1egl3)
  k2sus:k = linseg:k(i2egl4, i2egd1, i2egl1, i2egd2, i2egl2, i2egd3, i2egl3, 1, i2egl3)
  k3sus:k = linseg:k(i3egl4, i3egd1, i3egl1, i3egd2, i3egl2, i3egd3, i3egl3, 1, i3egl3)
  k4sus:k = linseg:k(i4egl4, i4egd1, i4egl1, i4egd2, i4egl2, i4egd3, i4egl3, 1, i4egl3)
  k5sus:k = linseg:k(i5egl4, i5egd1, i5egl1, i5egd2, i5egl2, i5egd3, i5egl3, 1, i5egl3)
  k6sus:k = linseg:k(i6egl4, i6egd1, i6egl1, i6egd2, i6egl2, i6egd3, i6egl3, 1, i6egl3)
  k1phs:k = k1sus
  k2phs:k = k2sus
  k3phs:k = k3sus
  k4phs:k = k4sus
  k5phs:k = k5sus
  k6phs:k = k6sus
  kgoto structure

final:
  k1fin:k = linseg:k(1, i1egd4, 0, 1, 0)
  k1phs = i1egl4 + (k1sus - i1egl4) * k1fin
  k2fin:k = linseg:k(1, i2egd4, 0, 1, 0)
  k2phs = i2egl4 + (k2sus - i2egl4) * k2fin
  k3fin:k = linseg:k(1, i3egd4, 0, 1, 0)
  k3phs = i3egl4 + (k3sus - i3egl4) * k3fin
  k4fin:k = linseg:k(1, i4egd4, 0, 1, 0)
  k4phs = i4egl4 + (k4sus - i4egl4) * k4fin
  k5fin:k = linseg:k(1, i5egd4, 0, 1, 0)
  k5phs = i5egl4 + (k5sus - i5egl4) * k5fin
  k6fin:k = linseg:k(1, i6egd4, 0, 1, 0)
  k6phs = i6egl4 + (k6sus - i6egl4) * k6fin
  kgoto carrier
  // determine algorithm pathway!!!!!!!!!!!!!!!!!!!!!!!!
carrier:
  if (k1fin + k3fin) > 0 kgoto structure
  turnoff
  // structure section - tells ops whether they are carriers or modulators.
structure:
  k1gate:k = tablei:k(k1phs, ampfn)
  k2gate:k = tablei:k(k2phs, devfn)
  k3gate:k = tablei:k(k3phs, ampfn)
  k4gate:k = tablei:k(k4phs, devfn)
  k5gate:k = tablei:k(k5phs, devfn)
  k6gate:k = tablei:k(k6phs, devfn)

  a6sig:a = oscili:a(k6gate, i6hz, 1)

  a5phs:a = phasor:a(i5hz)
  a5sig:a = tablei:a(a5phs + a6sig, 1, 1, 0, 1)
  a5sig = a5sig * k5gate

  a4sig:a = oscili:a(k4gate, i4hz, 1)

  a3phs:a = phasor:a(i3hz)
  a3sig:a = tablei:a(a3phs + a4sig + a5sig, 1, 1, 0, 1)
  a3sig = a3sig * k3gate

  a2sig:a init 0
  a2phs:a = phasor:a(i2hz)
  a2sig = tablei:a(a2phs + a2sig * feed, 1, 1, 0, 1)
  a2sig = a2sig * k2gate

  a1phs:a = phasor:a(i1hz)
  a1sig:a = tablei:a(a1phs + a2sig, 1, 1, 0, 1)
  a1sig = a1sig * k1gate

  outall (a1sig + a3sig) * pkamp * 0.5
endin
</CsInstruments>
<CsScore>
// STRING ENSEMBLE 2 - ALGORITHM #9
// SIMPLE SINE FUNCTION
// Operator output level to amp scale function (data from chowning/bristow)
// RATE SCALING FUNCTION
// Eg rate rise function for lvl change between 0 and 99 (data from opcode)
f 4 0 128 -7 38 5 22.8 5 12 5 7.5 5 4.8 5 2.7 5 1.8 5 1.3 8 .737 3 .615 3 .505 3 .409 3 .321 6 .080
    6 .055 2 .032 3 .024 3 .018 3 .014 3 .011 3 .008 3 .008 3 .007 3 .005 3 .003 32 .003
// EG RATE RISE PERCENTAGE FUNCTION
// Eg rate decay function for lvl change between 0 and 99
f 6 0 128 -7 318 4 181 5 115 5 63 5 39.7 5 20 5 11.2 5 7 8 5.66 3 3.98 6 1.99 3 1.34 3 .99 3 .71 5
    .41 3 .15 3 .081 3 .068 3 .047 3 .037 3 .025 3 .02 3 .013 3 .008 36 .008
// EG RATE DECAY PERCENTAGE FUNCTION
// Eg level to amp factor mapping function (index in radians = index / 2pi)
// F08     0       128     6      .001    96      .5      32      1
// F08   0   128   -6    0   64   .0318   0       .0318   64      2.08795
// Velocity to amp factor mapping function (rough guess)
// VELOCITY SENSITIVITY SCALING FUNCTION
// FEEDBACK SCALING FUNCTION
// OPERATOR 1 PARAMETERS:
f 12 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
98 2 48 56 10 52 98 98 76 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 2 0 0

// OPERATOR 2 PARAMETERS
f 13 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
77 1 81 13 7 25 99 92 28 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 2 -6 0

// OPERATOR 3 PARAMETERS
f 14 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
99 1 51 15 10 55 99 92 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 2 +7 0

// OPERATOR 4 PARAMETERS
f 15 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
78 2 49 74 10 32 98 98 36 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 2 +2 0

// OPERATOR 5 PARAMETERS
f 16 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
71 4 76 73 10 28 99 92 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 2 -2 0

// OPERATOR 6 PARAMETERS
f 17 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
70 3 72 76 10 32 99 92 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 8 0 0

// Yamaha DX7 Algorithm 9
//     p02 = start     p03 = dur       p04 = pch       p05 = vel
//     p06 = panfac    p07 = vibdel    p08 = vibwth    p09 = vibhz
//     p10 = op1fn     p11 = op2fn     p12 = op3fn     p13 = op4fn
//     p14 = op5fn     p15 = op6fn     p16 = ampfn     p17 = pkamp
//     p18 = rsfn      p19 = devfn     p20 = erisfn    p21 = edecfn
//     p22 = vsfn      p23 = velfn     p24 = feedfn    p25 = feedbk
// p26 = Algorithm Number (Disabled)
t 0.000 98.000
i 1.00 0.000  2.754 44 44 0 0 0 0 12 13 14 15 16 17 2 .458 3 8 4 6 10 9 11 7
i 1.01 0.452  0.510 51 44
i 1.02 0.938  0.629 56 34
i 1.03 1.498  0.629 51 60
i 1.04 1.987  0.521 58 53
i 1.05 2.438  0.802 51 64
i 1.06 2.944  0.527 60 51
i 1.07 3.508  0.742 51 62
i 1.08 4.015  1.948 44 43
i 1.09 4.458  0.569 51 40
i 1.10 4.992  0.579 56 42
i 1.11 5.529  0.673 51 70
i 1.12 6.012  0.650 61 56
i 1.13 6.508  0.542 51 69
i 1.14 7.000  0.396 60 59
i 1.15 7.488  0.460 51 74
i 1.16 7.983  3.748 41 75
i 1.17 8.573  0.587 48 29
i 1.18 8.598  0.083 47 18
i 1.19 9.094  0.435 53 70
i 1.20 9.538  0.604 48 66
i 1.21 10.004 0.427 55 64
i 1.22 10.429 0.633 48 57
i 1.23 10.915 0.431 56 52
i 1.24 11.444 0.554 55 63
i 1.25 11.940 1.937 41 41
i 1.26 12.415 0.529 48 61
i 1.27 12.946 0.460 53 56
i 1.28 13.460 0.673 48 64
i 1.29 13.983 0.500 58 55
i 1.30 14.131 1.235 41 2
i 1.31 14.467 0.508 48 62
i 1.32 14.940 0.577 56 46
i 1.33 15.425 0.223 48 68
i 1.34 15.863 3.073 44 66
i 1.35 15.898 2.227 63 44
i 1.36 16.421 0.535 51 52
i 1.37 16.944 0.483 56 40
i 1.38 17.458 0.581 51 57
i 1.39 17.990 0.394 58 41
i 1.40 18.433 0.740 51 71
i 1.41 18.440 0.542 68 66
i 1.42 18.462 0.081 60 38
i 1.43 18.900 0.502 70 58
i 1.44 18.900 0.210 61 45
i 1.45 18.919 0.469 60 63
i 1.46 19.371 0.571 51 43
i 1.47 19.400 0.473 63 38
i 1.48 19.431 0.421 72 50
i 1.49 19.917 1.696 44 66
i 1.50 19.962 1.415 72 79
i 1.51 19.994 1.165 63 55
i 1.52 20.398 0.550 51 59
i 1.53 20.933 0.481 56 44
i 1.54 21.415 1.027 73 61
i 1.55 21.419 0.658 51 66
i 1.56 21.429 0.523 65 57
i 1.57 21.954 0.552 61 55
i 1.58 22.421 1.052 63 43
i 1.59 22.427 0.875 72 62
i 1.60 22.435 0.531 51 72
i 1.61 22.942 0.346 60 61
i 1.62 23.402 0.642 70 61
i 1.63 23.410 0.319 51 72
i 1.64 23.931 9.931 61 17
i 1.65 23.933 3.127 37 73
i 1.66 23.954 9.900 68 68
i 1.67 23.969 9.898 63 43
i 1.68 24.438 0.575 44 48
i 1.69 24.923 0.446 49 42
i 1.70 25.408 0.671 44 57
i 1.71 25.994 0.510 51 50
i 1.72 26.485 0.656 44 60
i 1.73 26.985 0.702 53 59
i 1.74 27.533 0.771 44 66
i 1.75 28.083 5.823 37 72
i 1.76 28.735 0.740 44 56
i 1.77 29.381 4.435 51 58
i 1.78 30.427 3.450 44 25
f 0 35
e
</CsScore>
</CsoundSynthesizer>
