<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varo-27jazzguitar-modern.csd: DX7 Jazz Guitar
// Jonathan Varo and Russell Pinkston. From The Csound Catalog: Varo and Pinkston DX7 Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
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

// Yamaha DX7 Algorithm 12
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

  a5sig:a = oscili:a(k5gate, i5hz, 1)

  a4sig:a = oscili:a(k4gate, i4hz, 1)

  a3phs:a = phasor:a(i3hz)
  a3sig:a = tablei:a(a3phs + a4sig + a5sig + a6sig, 1, 1, 0, 1)
  a3sig = a3sig * k3gate

  a2sig:a init 0
  a2phs:a = phasor:a(i2hz)
  a2sig = tablei:a(a2phs + a2sig * feed, 1, 1, 0, 1)
  a2sig = a2sig * k2gate

  a1phs:a = phasor:a(i1hz)
  a1sig:a = tablei:a(a1phs + a2sig, 1, 1, 0, 1)
  a1sig = a1sig * k1gate

  outall (a1sig + a3sig) * pkamp
endin
</CsInstruments>
<CsScore>
// JAZZ GUITAR - ALGORITHM #12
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
99 3 74 85 27 70 99 86 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 1 0 4

// OPERATOR 2 PARAMETERS
f 13 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
92 5 90 25 40 60 99 86 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 6 0 2

// OPERATOR 3 PARAMETERS
f 14 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
99 5 78 85 22 75 99 92 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 2 0 3

// OPERATOR 4 PARAMETERS
f 15 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
89 4 80 85 22 75 99 92 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 3 0 4

// OPERATOR 5 PARAMETERS
f 16 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
99 4 82 85 22 75 99 92 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 7 0 4

// OPERATOR 6 PARAMETERS
f 17 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
58 5 99 57 99 75 99 0 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 11 0 0

// Yamaha DX7 Algorithm 12
//     p02 = start     p03 = dur       p04 = pch       p05 = vel
//     p06 = panfac    p07 = vibdel    p08 = vibwth    p09 = vibhz
//     p10 = op1fn     p11 = op2fn     p12 = op3fn     p13 = op4fn
//     p14 = op5fn     p15 = op6fn     p16 = ampfn     p17 = pkamp
//     p18 = rsfn      p19 = devfn     p20 = erisfn    p21 = edecfn
//     p22 = vsfn      p23 = velfn     p24 = feedfn    p25 = feedbk
// p26 = Algorithm Number (Disabled)
t 0.000 95.000
i 1.01 0.837  2.229 79 113 0 0 0 0 12 13 14 15 16 17 2 .215 3 8 4 6 10 9 11 0
i 1.02 1.288  0.048 64 89
i 1.03 1.290  0.054 74 98
i 1.04 1.292  0.065 67 91
i 1.05 1.292  0.056 69 93
i 1.06 1.994  0.558 74 92
i 1.07 2.010  0.567 67 76
i 1.08 2.017  0.556 69 70
i 1.09 2.019  0.469 64 41
i 1.10 2.773  0.733 74 98
i 1.11 2.781  0.831 64 78
i 1.12 2.781  0.808 69 79
i 1.13 2.783  0.821 67 78
i 1.14 3.315  0.167 79 90
i 1.15 3.463  0.190 88 101
i 1.16 3.979  0.067 74 92
i 1.17 3.981  0.171 67 86
i 1.18 3.985  0.235 79 98
i 1.19 3.998  0.056 69 69
i 1.20 4.015  0.063 64 41
i 1.21 4.465  0.383 84 98
i 1.22 4.929  0.294 88 83
i 1.23 4.988  0.090 85 29
i 1.24 5.198  3.494 80 76
i 1.25 5.229  0.069 72 83
i 1.26 5.233  0.052 76 70
i 1.27 5.235  0.071 71 90
i 1.28 5.256  0.081 66 33
i 1.29 5.946  0.573 76 90
i 1.30 5.954  0.577 66 70
i 1.31 5.971  0.527 72 81
i 1.32 5.977  0.560 71 81
i 1.33 6.798  0.146 76 100
i 1.34 6.802  0.127 72 94
i 1.35 6.808  0.131 71 100
i 1.36 6.810  0.119 66 72
i 1.37 8.354  0.142 66 85
i 1.38 8.356  0.050 76 88
i 1.39 8.365  0.050 71 102
i 1.40 8.371  0.050 72 78
i 1.41 9.031  1.677 81 96
i 1.42 9.350  0.137 69 98
i 1.43 9.350  0.117 76 97
i 1.44 9.356  0.085 72 93
i 1.45 9.410  0.081 65 29
i 1.46 9.971  0.735 72 92
i 1.47 9.971  0.819 69 85
i 1.48 9.983  0.798 76 87
i 1.49 9.998  0.765 65 60
i 1.50 10.950 1.663 69 85
i 1.51 10.958 1.642 71 100
i 1.52 10.958 1.592 76 97
i 1.53 10.960 0.273 81 101
i 1.54 10.965 1.606 65 79
i 1.55 11.281 0.196 82 63
i 1.56 11.456 0.273 83 95
i 1.57 11.794 0.242 88 53
i 1.58 11.990 0.240 79 88
i 1.59 12.292 0.237 78 69
i 1.60 12.498 0.223 77 101
i 1.61 12.785 0.333 85 89
i 1.62 12.998 0.302 84 83
i 1.63 13.296 0.500 64 98
i 1.64 13.298 0.663 76 105
i 1.65 14.017 0.383 65 89
i 1.66 14.029 0.381 77 95
i 1.67 14.479 0.325 66 84
i 1.68 14.479 0.390 78 83
i 1.69 14.917 0.167 67 78
i 1.70 14.931 0.252 79 78
i 1.71 15.252 0.194 81 75
i 1.72 15.277 0.071 63 76
i 1.73 15.462 0.231 83 97
i 1.74 15.475 0.167 62 96
i 1.75 15.773 0.352 60 97
i 1.76 15.777 0.312 84 94
i 1.77 16.596 4.556 64 86
i 1.78 16.604 4.540 60 81
i 1.79 16.604 4.608 48 91
i 1.80 16.606 4.485 74 74
i 1.81 16.608 4.531 67 75
i 1.82 16.615 4.512 69 86
f 0 22
e
</CsScore>
</CsoundSynthesizer>
