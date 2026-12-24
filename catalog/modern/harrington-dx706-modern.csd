<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// harrington-dx706-modern.csd: DX7 Algorithm 6: Click Ensemble
// Jeff Harrington, Russell Pinkston and others. From The Csound Catalog: Harrington DX7 Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, 7, 0, 10, .003, 10, .013, 10, .031, 10, .079, 10, .188, 10, .446, 5, .690, 5, 1.068, 5, 1.639, 5, 2.512, 5, 3.894, 5, 6.029, 5, 9.263, 4, 13.119, 29, 13.119)
Tab3@global:i = ftgen(3, 0, 128, 7, 0, 128, 1)
Tab5@global:i = ftgen(5, 0, 128, -7, .00001, 31, .00001, 4, .02, 5, .06, 10, .14, 10, .24, 10, .35, 10, .50, 10, .70, 5, .86, 4, 1.0, 29, 1.0)
Tab7@global:i = ftgen(7, 0, 128, -7, .00001, 10, .25, 10, .35, 10, .43, 10, .52, 10, .59, 10, .70, 10, .77, 10, .84, 10, .92, 9, 1.0, 29, 1.0)
Tab8@global:i = ftgen(8, 0, 128, -7, 0, 10, .000477, 10, .002, 10, .00493, 10, .01257, 10, .02992, 10, .07098, 5, .10981, 5, .16997, 5, .260855, 5, .39979, 5, .61974, 5, .95954, 5, 1.47425, 4, 2.08795, 29, 2.08795)
Tab9@global:i = ftgen(9, 0, 129, 9, .25, 1, 0)
Tab10@global:i = ftgen(10, 0, 8, -7, 0, 8, 1)
Tab11@global:i = ftgen(11, 0, 8, -7, 0, 8, 7)
Tab12@global:i = ftgen(12, 0, 32, -2, 99, 0, 85, 31, 10, 35, 96, 99, 85, 0, 0, 0, 2.020000, -7, 1)
Tab13@global:i = ftgen(13, 0, 32, -2, 60, 0, 99, 13, 50, 32, 90, 90, 90, 0, 0, 0, 5.000000, 0, 1)
Tab14@global:i = ftgen(14, 0, 32, -2, 99, 0, 40, 30, 10, 35, 96, 99, 83, 0, 0, 0, 2.020000, 0, 1)
Tab15@global:i = ftgen(15, 0, 32, -2, 93, 0, 49, 99, 15, 32, 66, 90, 85, 0, 0, 0, 0.500000, 0, 0)
Tab16@global:i = ftgen(16, 0, 32, -2, 99, 0, 45, 31, 10, 35, 96, 99, 85, 0, 0, 0, 2.000000, 0, 1)
Tab17@global:i = ftgen(17, 0, 32, -2, 64, 0, 45, 31, 10, 35, 96, 99, 85, 0, 0, 0, 1.000000, 0, 1)

// Yamaha DX7 Emulation Instrument
// Algorithms:
// 1)      6]       2)      6       3)               4)
// 5                5           3   6]           3   6\
// 2   4           [2   4           2   5            2   5 |
// 1   3            1   3           1   4            1   4/
// 5)               6)              7)               8)
// 6]               6
// 2   4   6]       2   4   6\      2   4   5        2  [4   5
// 1   3   5        1   3   5/      1    \3/         1    \3/
// 9)               10)             11)              12)
// 6       [3               3
// [2   4   5        2   5   6       2   5   6]      [2   4 5 6
// 1    \3/         1    \4/        1    \4/         1    \3/
// 13)              14)             15)              16)
// 5   6]          5   6            4   6]
// 2  4 5 6]        2    \4/       [2    \4/         2   3   5
// 1   \3/          1     3         1     3           \--1--/
// 17)              18)         6   19)             20)
// 4   6                5       3
// [2   3   5        2   3]  4       2    /6]\        /[3\  5   6
// \--1--/          \--1--/        1   4    5       1   2  \4/
// 21)              22)             23)             24)
// /3]\   /6\       2   /-6]-\         3   /6]\           /-6]-\
// 1   2  4   5      1  3  4  5      1  2  4   5    1  2  3  4  5
// 25)              26)             27)             28)
// 5]
// /6]\       3  5   6]       3] 5   6      2   4
// 1  2  3  4   5    1  2   \4/      1  2   \4/       1   3   6
// 29)              30)             31)             32)
// 5]
// 4  6]             4                    6]
// 1  2  3  5        1  2  3  6     1  2  3  4  5    1 2 3 4 5 6]
// p02 = start     p03 = dur       p04 = pch       p05 = vel
// p06 = panfac    p07 = vibdel    p08 = vibwth    p09 = vibhz
// p10 = op1fn     p11 = op2fn     p12 = op3fn     p13 = op4fn
// p14 = op5fn     p15 = op6fn     p16 = ampfn     p17 = pkamp
// p18 = rsfn      p19 = devfn     p20 = erisfn    p21 = edecfn
// p22 = vsfn      p23 = velfn     p24 = feedfn    p25 = feedbk
// Credits:
// Original by: Jeff Harrington (idealord@dorsai.org)
// Revised 10-12-93 RFP
// Modified by: Doug Walter (walter.doug@ic.gc.ca) (01-1997)
// Modified by: Sylvain Marchand (sm@labri.u-bordeaux.fr) (04-1997)
// Revised 04-21-97 Sylvain Marchand

instr 1
  ihold                            // turn on note indefinitely
  dur:i = abs(p3)
  base:i = cpspch(p4)              // p4 is keyboard pitch
  roct:i = octpch(p4)
  rbase:i = octpch(4.09)           // base of rate scl table
  rrange:i = octpch(13.06) - rbase
  iveloc:i = p5                    // 0 <= p5 <= 127
  op1fn:i = p10                    // param tables for ops
  op2fn:i = p11
  op3fn:i = p12
  op4fn:i = p13
  op5fn:i = p14
  op6fn:i = p15
  ampfn:i = p16                    // amp/level map function
  pkamp:i = p17                    // scale for converter
  rsfn:i = p18                     // rate scaling function
  devfn:i = p19                    // level/pkdev map func
  risefn:i = p20                   // eg rise rate fn
  decfn:i = p21                    // eg decay rate fn
  vsfn:i = p22                     // vel sensitivity fn
  velfn:i = p23                    // vel/amp fac map fn
  iveloc = table:i(iveloc, velfn)  // map this note's veloc
  feedfn:i = p24
  feed:i = table:i(p25, feedfn)    // 0 <= p25 <= 7 (feedbk)
  feed = feed / (2 * 3.14159)      // dev in radians
  detfac:i = 4                     // max detuning divisor
  map128:i = 127 / 99              // mapping constant 99->127
  rscl:i = table:i((roct - rbase) / rrange * 127, rsfn)
  rscl = rscl * 6
  iop:i = 1                        // start loop with op1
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
  amp:i = lvl / 99                 // rescale to 0 -> 1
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
  kgoto output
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

  // Algorithm 6
  if (k1fin + k3fin + k5fin) > 0 kgoto output // test carrier sigs
  turnoff                          // when carrier oscil(s) done, turn off.
output:
  k1gate:k = tablei:k(k1phs, ampfn) // use iampfn for carriers
  k2gate:k = tablei:k(k2phs, devfn) // use idevfn for modulators
  k3gate:k = tablei:k(k3phs, ampfn)
  k4gate:k = tablei:k(k4phs, devfn)
  k5gate:k = tablei:k(k5phs, ampfn)
  k6gate:k = tablei:k(k6phs, devfn)

  a6sig:a init 0                   // initialize for feedback
  a6phs:a = phasor:a(i6hz)         // ops to be modulated must use phase...
  a6sig = tablei:a(a6phs + a6sig * feed, 1, 1, 0, 1) // ...modulation, not fm!
  // but should be tablei  a6phs+a5sig*ifeed,1,1,0,1
  // with the precedent value of a5sig ... because:
  // a6sig(t) = f1(a5sig(t)) and a5sig(t)=f2(a6sig(t-1)), and not f2(a6sig(t))
  // but this small error is done in all algorithms, so...
  a6sig = a6sig * k6gate

  a5phs:a = phasor:a(i5hz)
  a5sig:a = tablei:a(a5phs + a6sig, 1, 1, 0, 1)
  a5sig = a5sig * k5gate

  a4sig:a = oscili:a(k4gate, i4hz, 1)

  a3phs:a = phasor:a(i3hz)
  a3sig:a = tablei:a(a3phs + a4sig, 1, 1, 0, 1)
  a3sig = a3sig * k3gate

  a2sig:a = oscili:a(k2gate, i2hz, 1)

  a1phs:a = phasor:a(i1hz)
  a1sig:a = tablei:a(a1phs + a2sig, 1, 1, 0, 1)
  a1sig = a1sig * k1gate

  outall (a1sig + a3sig + a5sig) * pkamp
endin
</CsInstruments>
<CsScore>
// test score for DX7 alg 6 orc
//        (imitates the CLICK-ENS  voice...sort of)
// DX72Cscore by Jeff Harrington
// After Models by Russell Pinkston
// operator fpoutput level to amp scale function (data from Chowning/Bristow)
// rate scaling function
// eg rate rise function for lvl change between 0 and 99 (data from Opcode)
f 4 0 128 -7 38 5 22.8 5 12 5 7.5 5 4.8 5 2.7 5 1.8 5 1.3 8 .737 3 .615 3 .505 3 .409 3 .321 6 .080
    6 .055 2 .032 3 .024 3 .018 3 .014 3 .011 3 .008 3 .008 3 .007 3 .005 3 .003 32 .003
// eg rate rise percentage function
// eg rate decay function for lvl change between 0 and 99
f 6 0 128 -7 318 4 181 5 115 5 63 5 39.7 5 20 5 11.2 5 7 8 5.66 3 3.98 6 1.99 3 1.34 3 .99 3 .71 5
    .41 3 .15 3 .081 3 .068 3 .047 3 .037 3 .025 3 .02 3 .013 3 .008 36 .008
// eg rate decay percentage function
// eg level to peak deviation mapping function (index in radians = Index / 2PI)
// velocity to amp factor mapping function (rough guess)
// velocity sensitivity scaling function
// feedback scaling function
t 0 20
i 1 0 2.49 6.00 87 0 49 9 25 12 13 14 15 16 17 2 .1 3 8 4 6 10 9 11 6
// Algorithm = 6
// Patch name is CLICK-ENS

i 1.1 1.00 2.54 6.07 87
i 1.2 2.00 2.16 6.08 75
i 1.3 2.49 2.20 7.03 90
i 1.4 3.01 2.20 7.04 74
i 1.5 3.50 2.18 7.11 90
i 1   4.01 2.15 8.00 75
i 1.1 4.24 2.13 8.07 69
i 1.2 4.50 2.07 8.08 72
i 1.3 4.72 2.09 9.03 90
i 1.4 4.98 2.16 9.00 79
f 0 9  // allow for a 4-beat final decay.
e
</CsScore>
</CsoundSynthesizer>
