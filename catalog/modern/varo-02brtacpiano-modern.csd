<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varo-02brtacpiano-modern.csd: DX7 Bright Acoustic Piano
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

// Yamaha DX7 Algorithm 03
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
  if (k1fin + k4fin) > 0 kgoto structure
  turnoff

  // structure section - tells ops whether they are carriers or modulators.
structure:
  k1gate:k = tablei:k(k1phs, ampfn)
  k2gate:k = tablei:k(k2phs, devfn)
  k3gate:k = tablei:k(k3phs, devfn)
  k4gate:k = tablei:k(k4phs, ampfn)
  k5gate:k = tablei:k(k5phs, devfn)
  k6gate:k = tablei:k(k6phs, devfn)
  // modulation section- determines what's modulated and what's not.

  a6sig:a init 0
  a6phs:a = phasor:a(i6hz)
  a6sig = tablei:a(a6phs + a6sig * feed, 1, 1, 0, 1)
  a6sig = a6sig * k6gate

  a5phs:a = phasor:a(i5hz)
  a5sig:a = tablei:a(a5phs + a6sig, 1, 1, 0, 1)
  a5sig = a5sig * k5gate

  a4phs:a = phasor:a(i4hz)
  a4sig:a = tablei:a(a4phs + a5sig, 1, 1, 0, 1)
  a4sig = a4sig * k4gate

  a3sig:a = oscili:a(k3gate, i3hz, 1)

  a2phs:a = phasor:a(i2hz)
  a2sig:a = tablei:a(a2phs + a3sig, 1, 1, 0, 1)
  a2sig = a2sig * k2gate

  a1phs:a = phasor:a(i1hz)
  a1sig:a = tablei:a(a1phs + a2sig, 1, 1, 0, 1)
  a1sig = a1sig * k1gate
  outall (a1sig + a4sig) * pkamp
endin
</CsInstruments>
<CsScore>
// BRIGHT ACOUSTIC PIANO - ALGORITHM #3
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
// F08     0       128     6       .001    96      .5      32      1
// F08   0   128   -6    0   64   .0318   0   .0318   64   2.08795
// Velocity to amp factor mapping function (rough guess)
// VELOCITY SENSITIVITY SCALING FUNCTION
// FEEDBACK SCALING FUNCTION

// OPERATOR 1 PARAMETERS:
f 12 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
99 2 99 32 18 50 99 96 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 1 -6 3

// OPERATOR 2 PARAMETERS
f 13 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
80 2 99 30 17 35 99 95 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 1 +1 1

// OPERATOR 3 PARAMETERS
f 14 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
88 3 99 25 22 4 99 91 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 6 -4 3

// OPERATOR 4 PARAMETERS
f 15 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
99 1 99 50 19 50 99 94 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 1 +1 3

// OPERATOR 5 PARAMETERS
f 16 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
99 7 99 55 29 35 99 94 0 0
// AMS      FIXED?   FREQ   DET    RSC
3 0 1 +4 1

// OPERATOR 6 PARAMETERS
f 17 0 32 -2
// Outlvl   keyvel   egr1   egr2   egr3   egr4   egl1   egl2   egl3   egl4
92 3 99 29 22 4 99 95 0 0
// AMS      FIXED?   FREQ   DET    RSC
0 0 5 0 4

// Yamaha DX7 Algorithm 3
//     p02 = start     p03 = dur       p04 = pch       p05 = vel
//     p06 = panfac    p07 = vibdel    p08 = vibwth    p09 = vibhz
//     p10 = op1fn     p11 = op2fn     p12 = op3fn     p13 = op4fn
//     p14 = op5fn     p15 = op6fn     p16 = ampfn     p17 = pkamp
//     p18 = rsfn      p19 = devfn     p20 = erisfn    p21 = edecfn
//     p22 = vsfn      p23 = velfn     p24 = feedfn    p25 = feedbk
// p26 = Algorithm Number (Disabled)
t 0.000 86.000
i 1.01 0.000  2.350 63 68 0 0 0 0 12 13 14 15 16 17 2 .153 3 8 4 6 10 9 11 7
i 1.02 0.250  0.271 67 47
i 1.03 0.500  0.244 70 59
i 1.04 0.744  0.283 75 64
i 1.05 0.994  0.267 79 69
i 1.06 1.244  0.383 75 59
i 1.07 1.494  0.331 70 68
i 1.08 1.744  0.229 67 59
i 1.09 1.994  0.271 80 60
i 1.10 2.244  0.262 67 55
i 1.11 2.487  0.329 70 60
i 1.12 2.737  0.279 75 74
i 1.13 2.987  0.315 79 79
i 1.14 2.987  0.354 63 54
i 1.15 3.237  0.202 67 56
i 1.16 3.487  0.267 77 70
i 1.17 3.737  0.240 79 63
i 1.18 3.987  0.879 62 67
i 1.19 3.987  0.302 77 57
i 1.20 4.238  0.279 68 75
i 1.21 4.488  0.221 72 66
i 1.22 4.738  0.531 77 72
i 1.23 4.988  1.706 62 67
i 1.24 5.238  0.248 68 65
i 1.25 5.488  0.296 72 70
i 1.26 5.738  0.269 77 73
i 1.27 5.988  0.242 79 78
i 1.28 6.238  0.256 68 62
i 1.29 6.488  0.273 72 58
i 1.30 6.738  0.162 77 57
i 1.31 6.988  0.981 55 63
i 1.32 6.988  0.223 75 61
i 1.33 7.231  0.256 67 55
i 1.34 7.481  0.219 74 67
i 1.35 7.731  0.260 67 54
i 1.36 7.981  0.298 75 86
i 1.37 7.981  0.475 60 63
i 1.38 8.231  0.256 67 63
i 1.39 8.481  0.267 72 67
i 1.40 8.731  0.485 75 66
i 1.41 8.981  0.290 48 87
i 1.42 9.231  0.290 67 60
i 1.43 9.481  0.281 72 67
i 1.44 9.731  0.279 75 66
i 1.45 9.981  0.885 36 84
i 1.46 9.981  0.231 77 87
i 1.47 10.231 0.313 75 60
i 1.48 10.481 0.221 72 69
i 1.49 10.731 0.169 67 66
i 1.50 10.981 0.260 63 75
i 1.51 11.231 0.231 62 80
i 1.52 11.481 0.242 60 61
i 1.53 11.731 0.294 58 52
i 1.54 11.981 1.225 32 77
i 1.55 11.981 0.538 56 66
i 1.56 11.981 0.919 44 76
i 1.57 11.981 0.473 60 65
i 1.58 11.981 0.283 51 83
i 1.59 12.475 0.223 51 78
i 1.60 12.719 0.554 56 78
i 1.61 12.719 0.523 60 83
i 1.62 12.719 0.246 51 25
i 1.63 12.969 0.244 44 61
i 1.64 13.219 0.206 51 72
i 1.65 13.469 0.285 56 44
i 1.66 13.719 0.771 58 64
i 1.67 13.969 0.575 62 85
i 1.68 13.969 0.827 46 75
i 1.69 13.969 0.319 53 84
i 1.70 13.969 1.194 34 67
i 1.71 14.469 0.769 53 55
i 1.72 14.719 0.294 63 65
i 1.73 14.969 0.248 46 64
i 1.74 15.462 0.225 62 79
i 1.75 15.462 0.079 34 65
i 1.76 15.962 2.790 63 70
i 1.77 15.962 2.663 27 51
i 1.78 15.962 2.698 55 66
i 1.79 15.962 2.673 39 67
i 1.80 15.962 2.681 53 76
i 1.81 15.962 2.794 58 66
f 0 19
e
</CsScore>
</CsoundSynthesizer>
