<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-thies-immersion-modern.csd: Immersion
// Matthew Thies. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // SIGMOID
Tab3@global:i = ftgen(3, 0, 4096, 8, 0.000000, 1274, 0.190000, 1456, -0.100000, 1366, 0.000000)  // 2 POINT LOW SINUSOID
Tab4@global:i = ftgen(4, 0, 4096, 8, 0.000000, 507, 0.300000, 1092, -0.080000, 2497, 0.000000)  // 2 POINT LEFT
Tab5@global:i = ftgen(5, 0, 4096, 8, 0.000000, 2769, -0.130000, 806, 0.270000, 521, 0.000000)  // 2 POINT RIGHT
Tab6@global:i = ftgen(6, 0, 4096, 8, 0.000000, 507, 1.000000, 2340, 0.110000, 1249, 0.000000)  // LEFT TO CENTER
Tab7@global:i = ftgen(7, 0, 4096, 8, 0.000000, 273, -1.000000, 2600, -0.140000, 1223, 0.000000)  // RIGHT TO CENTER
Tab8@global:i = ftgen(8, 0, 4096, 8, 0.000000, 1378, 0.570000, 2561, -0.990000, 157, 0.000000)  // FAKE OUT LEFT
Tab9@global:i = ftgen(9, 0, 4096, 8, 0.000000, 2743, 1.000000, 1353, 0.000000)  // ENVELOPE FOR PANNING OSCIL
Tab10@global:i = ftgen(10, 0, 262144, 1, "whatisit.aif", 0, 4, 0)  // 1.70 sec
Tab12@global:i = ftgen(12, 0, 1025, 20, 2, 1)  // HANNING WINDOW
Tab13@global:i = ftgen(13, 0, 4096, 5, .001, 2048, 1, 2048, .001)  // OSCIL ENVELOPE
Tab20@global:i = ftgen(20, 0, 16, -2, 800, 1150, 2900, 3900, 4950, 0, -6, -32, -20, -50, 80, 90, 120, 130, 140)  // soprano "a"
Tab21@global:i = ftgen(21, 0, 16, -2, 350, 2000, 2800, 3600, 4950, 0, -20, -15, -40, -56, 60, 100, 120, 150, 200)  // soprano "e"
Tab22@global:i = ftgen(22, 0, 16, -2, 270, 2140, 2950, 3900, 4950, 0, -12, -26, -26, -44, 60, 90, 100, 120, 120)  // soprano "i"
Tab23@global:i = ftgen(23, 0, 16, -2, 450, 800, 2830, 3800, 4950, 0, -11, -22, -22, -50, 70, 80, 100, 130, 135)  // soprano "o"
Tab24@global:i = ftgen(24, 0, 16, -2, 325, 700, 2700, 3800, 4950, 0, -16, -35, -40, -60, 50, 60, 170, 180, 200)  // soprano "u"
Tab25@global:i = ftgen(25, 0, 16, -2, 800, 1150, 2800, 3500, 4950, 0, -4, -20, -36, -60, 80, 90, 120, 130, 140)  // alto "a"
Tab26@global:i = ftgen(26, 0, 16, -2, 400, 1600, 2700, 3300, 4950, 0, -24, -30, -35, -60, 60, 80, 120, 150, 200)  // alto "e"
Tab27@global:i = ftgen(27, 0, 16, -2, 350, 1700, 2700, 3700, 4950, 0, -20, -30, -36, -60, 50, 100, 120, 150, 200)  // alto "i"
Tab28@global:i = ftgen(28, 0, 16, -2, 450, 800, 2830, 3500, 4950, 0, -9, -16, -28, -55, 70, 80, 100, 130, 135)  // alto "o"
Tab29@global:i = ftgen(29, 0, 16, -2, 325, 700, 2530, 3500, 4950, 0, -12, -30, -40, -64, 50, 60, 170, 180, 200)  // alto "u"
Tab30@global:i = ftgen(30, 0, 16, -2, 660, 1120, 2750, 3000, 3350, 0, -6, -23, -24, -38, 80, 90, 120, 130, 140)  // countertenor "a"
Tab31@global:i = ftgen(31, 0, 16, -2, 440, 1800, 2700, 3000, 3300, 0, -14, -18, -20, -20, 70, 80, 100, 120, 120)  // countertenor "e"
Tab32@global:i = ftgen(32, 0, 16, -2, 270, 1850, 2900, 3350, 3590, 0, -24, -24, -36, -36, 40, 90, 100, 120, 120)  // countertenor "i"
Tab33@global:i = ftgen(33, 0, 16, -2, 430, 820, 2700, 3000, 3300, 0, -10, -26, -22, -34, 40, 80, 100, 120, 120)  // countertenor "o"
Tab34@global:i = ftgen(34, 0, 16, -2, 370, 630, 2750, 3000, 3400, 0, -20, -23, -30, -34, 40, 60, 100, 120, 120)  // countertenor "u"
Tab35@global:i = ftgen(35, 0, 16, -2, 650, 1080, 2650, 2900, 3250, 0, -6, -7, -8, -22, 80, 90, 120, 130, 140)  // tenor "a"
Tab36@global:i = ftgen(36, 0, 16, -2, 400, 1700, 2600, 3200, 3580, 0, -14, -12, -14, -20, 70, 80, 100, 120, 120)  // tenor "e"
Tab37@global:i = ftgen(37, 0, 16, -2, 290, 1870, 2800, 3250, 3540, 0, -15, -18, -20, -30, 40, 90, 100, 120, 120)  // tenor "i"
Tab38@global:i = ftgen(38, 0, 16, -2, 400, 800, 2600, 2800, 3000, 0, -10, -12, -12, -26, 40, 80, 100, 120, 120)  // tenor "o"
Tab39@global:i = ftgen(39, 0, 16, -2, 350, 600, 2700, 2900, 3300, 0, -20, -17, -14, -26, 40, 60, 100, 120, 120)  // tenor "u"
Tab40@global:i = ftgen(40, 0, 16, -2, 600, 1040, 2250, 2450, 2750, 0, -7, -9, -9, -20, 60, 70, 110, 120, 130)  // bass "a"
Tab41@global:i = ftgen(41, 0, 16, -2, 400, 1620, 2400, 2800, 3100, 0, -12, -9, -12, -18, 40, 80, 100, 120, 120)  // bass "e"
Tab42@global:i = ftgen(42, 0, 16, -2, 250, 1750, 2600, 3050, 3340, 0, -30, -16, -22, -28, 60, 90, 100, 120, 120)  // bass "i"
Tab43@global:i = ftgen(43, 0, 16, -2, 400, 750, 2400, 2600, 2900, 0, -11, -21, -20, -40, 40, 80, 100, 120, 120)  // bass "o"
Tab44@global:i = ftgen(44, 0, 16, -2, 350, 600, 2400, 2675, 2950, 0, -20, -32, -28, -36, 40, 80, 100, 120, 120)  // bass "u"

// Immersion
// matthew j thies - October 2000

gcmb@global:a init 0
grvb@global:a init 0

instr 1                                         // granular sample processor
  amp:k = ampdb(p4)
  ivoice:i = p5
  ratio:i = p6
  imode:i = p7
  thd:i = p8
  ifn:i = p9
  pshift:i = p10
  gskip:i = p11
  gskipos:i = p12
  length:i = p13
  gap:k = p14
  gapos:i = p15
  gsize:k = p16
  gsizeos:i = p17
  att:i = p18
  dec:i = p19
  iseed:i = p20
  pch1:i = p21
  pch2:i = p22
  pch3:i = p23
  pch4:i = p24
  fnenv:i = p25
  cmbsnd:i = p26
  gpstrt:i = p27
  gpend:i = p28
  fcost:i = p29
  fcoend:i = p30
  rvbsnd:i = p31

  gpenv:k = linseg:k(gpstrt, p3, gpend)
  k1:k = linseg:k(0, 0.2 * p3, 1, 0.5 * p3, 1, 0.3 * p3, 0)
  fco1:k = expseg:k(fcost, p3, fcoend)
  fco2:k = expseg:k(fcost, p3, fcoend)
  res1:k = linseg:k(3, p3, 1)
  res2:k = linseg:k(3, p3, 1)

  // ar  granule xamp, ivoice, iratio, imode, ithd, ifn, ipshift, igskip, igskip_os, ilength,
  // kgap, igap_os, kgsize, igsize_os, iatt, idec [,iseed] [,ipitch1] [,ipitch2] [,ipitch3] [,ipitch4] [,ifnenv]

  a1:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed, pch1, pch2, pch3, pch4, fnenv)
  a2:a = granule(amp * k1, ivoice, ratio, imode, thd, ifn, pshift, gskip, gskipos, length, gpenv, gapos, gsize, gsizeos, att, dec, iseed + 0.13, pch1, pch2, pch3, pch4, fnenv)

  // ar     rezzy   asig, xfco, xres[, imode]
  a3:a = rezzy(a1, fco1, res1, 0)
  a4:a = rezzy(a2, fco2, res2, 0)

  outs (a3 / 43691)*0.891, (a4 / 43691)*0.891

  grvb = grvb + (a1 * rvbsnd)

endin

instr 2                                         // FOF w/envelopes, vowel instr

  // ir         table   indx, ifn[, ixmode[, ixoff[, iwrap]]]

  form1:i = table:i(0, p18)
  form2:i = table:i(1, p18)
  form3:i = table:i(2, p18)
  form4:i = table:i(3, p18)
  form5:i = table:i(4, p18)
  amp1:i = table:i(5, p18)
  amp2:i = table:i(6, p18)
  amp3:i = table:i(7, p18)
  amp4:i = table:i(8, p18)
  amp5:i = table:i(9, p18)
  bw1:i = table:i(10, p18)
  bw2:i = table:i(11, p18)
  bw3:i = table:i(12, p18)
  bw4:i = table:i(13, p18)
  bw5:i = table:i(14, p18)
  mp1:i = ampdb(amp1)
  mp2:i = ampdb(amp2)
  mp3:i = ampdb(amp3)
  mp4:i = ampdb(amp4)
  mp5:i = ampdb(amp5)

  env1:k = linseg:k(1, p3, 1)
  env2:k = linseg:k(0, p3 * 0.2, 1)
  env3:k = linseg:k(0, p3 * 0.4, 1)
  env4:k = linseg:k(0, p3 * 0.6, 1)
  env5:k = linseg:k(0, p3 * 0.8, 1)

  amp:i = ampdb(p4)
  fund1:i = p5
  fund2:i = p6

  oct1:i = p7
  oct2:i = p8

  ris:i = p9
  dur:i = p10
  dec:i = p11
  olaps:i = p12                                 // roughly --> kfund * kdur
  fna:i = 1
  fnb:i = 2
  iphs:i = p13
  fmode:i = p14
  kpan:k = p15
  rvbsnd:i = p16                                // reverb send range 0-1
  icmbsnd:i = p17
  totdur:i = p3
  panfn:i = p19
  panrt1:i = p20
  panrt2:i = p21
  ampenv:k = expseg:k(0.01, p3 * 0.2, 1, p3 * 0.6, 0.6, p3 * 0.2, 0.01) // amplitude envelope
  fundenv:k = expseg:k(fund1, p3, fund2)        // fundamental envelope
  octenv:k = linseg:k(oct1, p3, oct2)           // octaviation envelope
  kcmbsnd:k = linseg:k(0.1, p3, icmbsnd)        // delay send envelope
  panrt:k = linseg:k(panrt1, p3, panrt2)
  pnoscenv:k = oscil:k(1, 1 / p3, 9)            // panning oscil envelope
  panenv:k = oscil:k(1, 1 / p3 * panrt, panfn)  // panning oscil
  // ar       fof     xamp, xfund, xform, koct, kband, kris, kdur, kdec,iolaps, ifna, ifnb, itotdur[, iphs][, ifmode]
  sig1:a = fof(amp1 * env1, fundenv, form1, octenv, bw1, ris, dur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  sig2:a = fof(amp2 * env2, fundenv, form2, octenv, bw2, ris, dur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  sig3:a = fof(amp3 * env3, fundenv, form3, octenv, bw3, ris, dur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  sig4:a = fof(amp4 * env4, fundenv, form4, octenv, bw4, ris, dur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  sig5:a = fof(amp5 * env5, fundenv, form5, octenv, bw5, ris, dur, dec, olaps, fna, fnb, totdur, iphs, fmode)
  sig:a = (sig1 + sig2 + sig3 + sig4 + sig5) / 5
  sigsc:a = sig * amp
  a1:a = sigsc * ampenv
  outs ((a1 * panenv) / 43691)*0.891, ((a1 * (1 - panenv)) / 43691)*0.891

  grvb = grvb + (a1 * rvbsnd)
  gcmb = gcmb + (a1 * icmbsnd)
endin

instr 3                                         // FM bell
  amp:k = ampdb(p4)
  freq:k = cpspch(p5)
  kc1:k = p6
  kc2:k = p7
  vdepth:k = p8
  vrate:k = p9
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 1
  vfn:i = 1
  atk:i = p10
  rvbsnd:i = 0.1

  env:k = linseg:k(0, p3 * atk, 1)
  // ar     fmbell  kamp, kfreq, kc1, kc2, kvdepth, kvrate, ifn1, ifn2, ifn3, ifn4, ivfn
  sig:a = fmbell(amp * env, freq, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  outs (sig / 43691)*0.891, (sig / 43691)*0.891
  grvb = grvb + (sig * rvbsnd)
endin

instr 198                                       // global comb
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.1, dur, 0.1)
  acomb:a = comb(gcmb, time, loop, 0)
  outs ((acomb * env) / 43691)*0.891, ((acomb * env) / 43691)*0.891
  gcmb = 0
endin

instr 199                                       // global reverb
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs (rvb / 43691)*0.891, (rvb / 43691)*0.891
  grvb = 0
endin
</CsInstruments>
<CsScore>
// PAN FUNCTIONS

// FORMANT TABLES

// Tempo Statement
// t=time
// T=new tempo
//  t1 T1  t2  T2  t3  T3  t4  T4  t5  T5
t 0 60 70 60 80 58 100 56 130 58

s

// GRANULE SAMPLE PROCESSING INSTRUMENT
// in st     dur  amp V  R       M  TH FN PS  GS  GSO L     GP  GPO SZ  SZO AT  DC  SD   PS1  PS2  PS3  PS4 FNENV CMB  GP1  GP2  FC1  FC2  RVB
//p1 p2  p3   p4 p5 p6     p7 p8 p9 p10 p11 p12 p13  p14 p15 p16 p17 p18 p19 p20 p21 p22 p23  p24 p25 p26 p27 p28 p29  p30  p31
i 1  15  27.2 60 12 .0625  0  0  10 2   0   0   1.70 0   0   .5  50  40  40  0   .5  .25 0    0   0
    0   0   0   100  5000 .05
i 1  41  3.4  54 .  1      .  .  .  3   .   .   1.70 .   .   .   <   .   .   .1  1   .5  .25  .   .
    .   .   .   250  5000 <
i 1  40  27.2 60 .  .0625  .  .  .  3   .   .   1.70 .   .   .   .   .   .   .25 .5  .25 1    .   .
    .   .   .   500  5000 .
i 1  66  54.4 61 .  .03125 .  .  .  3   .   .   1.70 .   .   .   .   .   .   <   .5  .25 .125 .   .
    .   .   .   1000 5000 .
i 1  96  27.2 59 .  .03125 .  .  .  2   .   5   1.70 .   .   .   .   .   .   .   .5  .25 .125 .   .
    .   .   .   1000 5000 .
i 1  120 27.2 63 .  .0625  .  .  .  4   .   0   1.70 .   .   .   75  .   .   .70 .5  .25 .125 1   .
    .   .   .   2500 5000 .
i 1  130 13.6 61 .  .0625  .  .  .  3   .   10  1.70 .   .   .   75  .   .   .70 .5  .25 .125 1   .
    .   .   .   2500 5000 .
i 1  151 13.6 62 .  .25    .  .  .  2   .   0   1.70 .   .   .   25  .   20  .5  1   .5  0    .   .
    .   .   .   5000 5000 .1
i 1  164 3.4  54 .  .25    .  .  .  1   .   .   1.70 .   .   .   25  20  40  <   1   0   0    .   .
    .   .   .   5000 5000 <
i 1  166 5.1  54 .  .25    .  .  .  1   .   .   1.70 .   .   .   25  20  40  .   1   0   0    .   .
    .   .   .   5000 5000 .
i 1  168 3.6  53 .  .5     .  .  .  1   .   .   1.70 .   .   .   25  20  40  .1  1   0   0    .   .
    .   .   .   5000 5000 .2
i 1  170 5.1  54 .  .25    .  .  .  1   .   7   1.70 .   .   .   25  20  40  .05 1   0   0    .   .
    .   .   .   5000 5000 .075
i 1  172 1.7  55 .  1      .  .  .  1   .   0   1.70 .   .   .   25  20  40  0   1   0   0    .   .
    .   .   .   5000 5000 .08

// FOF VOWEL CLICKS
// P1      p2    p3    p4    p5   p6     p7     p8    p9    p10    p11   p12   p13   p14    p15   p16      p17   p18   p19   p20    p21
//instr st dur amp fund1 fund2 oct1 oct2 ris  dur1 dec  olaps phs fmode pan rvbsnd cmbsnd table panfn panrt1 panrt2
i 2     10 160  62  2     2     1    0    .003 .02  .007 50    0   1     1   .1     .9     35    3
    1      5
i 2     50 122  52  2     5     0    .    .    .    .    50    0   .     0   .      .      25    7
    120    60
i 2     80 92  50  6     5     .    .    .    .    .    50    0   .     0   .      .      20    8
    160    90

// BELL
// P1   p2    p3  p4  p5    p6  p7  p8    p9    p10
//inst st  dur amp frq  c1 c2 vdpth vrate atk
i 3    0   6   70  8.02 1  5  .5    5     .5
i 3    .5  .   .   7.02 .  .  .     .     .
i 3    1.5 .   .   7.05 .  .  .     .     .

i 3 7   . . 8.02 2 8 .4 4 .3
i 3 7.5 . . 7.02 . . .  . .
i 3 8.5 . . 7.05 . . .  . .

i 3 14   . . 8.02 4 9 .3 3 .2
i 3 14.5 . . 7.02 . . .  . .
i 3 15.5 . . 7.05 . . .  . .

i 3 16 . 66 6.02 2 . . . .5

i 3 21   . 70 8.02 5 8 .2 4 .2
i 3 21.5 . .  7.02 . . .  . .
i 3 22.5 . .  7.05 . . .  . .

i 3 28   5 . 8.02 7 10 .2 5 .3
i 3 28.5 . . 7.02 . .  .  . .
i 3 29.5 . . 7.05 . .  .  . .

i 3 35   . . 8.02 5 9 .2 6 .4
i 3 35.5 . . 7.02 . . .  . .
i 3 36.5 . . 7.05 . . .  . .

i 3 42   . . 8.02  3 10 .3 4 .5
i 3 42.5 . . 7.02  . .  .  . .
i 3 43.5 . . 7.065 . .  .  . .
i 3 44   . . 7.05  . .  .  . .

i 3 49   . . 8.02  1 9 .5 2 .3
i 3 49.5 . . 7.02  . . .  . .
i 3 50.5 . . 7.065 . . .  . .
i 3 51   . . 7.05  . . .  . .

i 3 56   . . 8.02  2 8 .7 2 .2
i 3 56.5 . . 7.02  . . .  . .
i 3 57.5 . . 7.065 . . .  . .
i 3 58   . . 7.05  . . .  . .

i 3 58 . . 6.02 . . . . .5

i 3 63   . . 8.02  1 7 .5 3 .2
i 3 63.5 . . 7.02  . . .  . .
i 3 64.5 . . 7.065 . . .  . .
i 3 65   . . 7.05  . . .  . .

i 3 70   . . 8.02  3 8 .2 4 .2
i 3 70.5 . . 7.02  . . .  . .
i 3 71.5 . . 7.065 . . .  . .
i 3 72   . . 7.05  . . .  . .

i 3 77   . 72 8.02  4 8 .2 4 .3
i 3 77.5 . .  7.02  . . .  . .
i 3 78.5 . .  7.065 . . .  . .
i 3 79   . .  7.05  . . .  . .

i 3 79 . . 6.02 . . . . .

i 3 84   7 . 8.02  5 8 .2 4 .4
i 3 84.5 . . 7.02  . . .  . .
i 3 85.5 . . 7.065 . . .  . .
i 3 86   . . 7.05  . . .  . .

i 3 86 . . 6.02 . . . . .5

i 3 91   . . 8.02  6 8 .2 4 .5
i 3 91.5 . . 7.02  . . .  . .
i 3 92.5 . . 7.065 . . .  . .
i 3 93   . . 7.05  . . .  . .

i 3 93 . . 6.02 . . . 3 .4

i 3 99    . . 8.02  7 8 .2 4 .4
i 3 99.5  . . 7.02  . . .  . .
i 3 100.5 . . 7.065 . . .  . .
i 3 101   . . 7.05  . . .  . .

i 3 100 . . 6.02 . . . 3 .4

i 3 107   . . 8.02  8 8 .2 4 .3
i 3 107.5 . . 7.09  . . .  . .
i 3 108.5 . . 7.02  . . .  . .
i 3 109   . . 7.065 . . .  . .
i 3 110.5 . . 7.05  . . .  . .

i 3 110 . . 6.02 . . . 2 .4

i 3 115   . . 8.02  7 7 .2 4 .2
i 3 115.5 . . 7.02  . . .  . .
i 3 116   . . 7.065 . . .  . .
i 3 116.5 . . 7.05  . . .  . .

i 3 116 . . 6.02 4 10 . 2 .4

i 3 123   . . 8.02  6 7 .2 4 .2
i 3 123.5 . . 7.09  . . .  . .
i 3 124.5 . . 7.02  . . .  . .
i 3 125   . . 7.065 . . .  . .
i 3 126.5 . . 7.05  . . .  . .

i 3 126   . . 6.02  . 7 .  2 .4
i 3 131   . . 8.02  9 5 .2 4 .3
i 3 131.5 . . 7.09  . . .  . .
i 3 132.5 . . 7.02  . . .  . .
i 3 133   . . 7.065 . . .  . .
i 3 134.5 . . 7.05  . . .  . .

i 3 133 . . 6.02 . . . 2 .4

i 3 138   . . 8.02  10 5 .2 4 .2
i 3 138.5 . . 7.09  .  . .  . .
i 3 139.5 . . 7.02  .  . .  . .
i 3 140   . . 7.065 .  . .  . .
i 3 141.5 . . 7.05  .  . .  . .

i 3 140 . . 6.02 . . . 2 .4

i 3 145   . . 8.02  8 6 .2 4 .3
i 3 145.5 . . 7.02  . . .  . .
i 3 146   . . 7.065 . . .  . .
i 3 146.5 . . 7.05  . . .  . .

i 3 146 . . 6.02 . . . 2 .4

i 3 152   . . 8.02 7 7 .2 4 .3
i 3 152.5 . . 7.02 . . .  . .
i 3 153.5 . . 7.05 . . .  . .

i 3 153   . .  6.02  . . .  2 .4
i 3 131   . 66 9.02  5 5 .2 4 .3
i 3 131.5 . .  8.09  . . .  . .
i 3 132.5 . .  8.02  . . .  . .
i 3 133   . .  8.065 . . .  . .
i 3 134.5 . .  8.05  . . .  . .

i 3 138   . . 9.02  4 6 .2 4 .3
i 3 138.5 . . 8.09  . . .  . .
i 3 139.5 . . 8.02  . . .  . .
i 3 140   . . 8.065 . . .  . .
i 3 141.5 . . 8.05  . . .  . .

i 3 145   . . 9.02  5 7 .2 4 .2
i 3 145.5 . . 8.02  . . .  . .
i 3 146   . . 8.065 . . .  . .
i 3 146.5 . . 8.05  . . .  . .

i 3 159   . 69 8.02 6 7 .2 4 .3
i 3 159.5 . .  7.02 . . .  . .
i 3 160.5 . .  7.05 . . .  . .

i 3 159 . 67 6.02 5 8 .1 4 .2

i 3 162 . 68 6.02 4 9 .2 3 .05

i 3 165 . . 6.02 3 . .3 2 .1

i 3 168 . . 6.02 3 . .4 2 .2

i 3 171 . . 6.02 3 . .5 2 .2

// GLOBAL COMB
// p1     p2      p3      p4      p5
//ins strt dur time loop
i 198 0    174  20   .5

// GLOBAL REVERB
// p1        p2       p3    p4      p5
//instr St Dur rvbtim hiatn
i 199   0  200  1      .5
e
</CsScore>
</CsoundSynthesizer>
