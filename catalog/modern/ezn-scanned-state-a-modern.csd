<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-scanned-state-a-modern.csd: A State: Scanned Strings
// Matthew J. Thies. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab11@global:i = ftgen(11, 0, 128, 7, 0, 30, 0, 2, 1, 2, 0, 30, 0, 30, 0, 2, -1, 2, 0, 30, 0)
Tab12@global:i = ftgen(12, 0, 128, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)
Tab13@global:i = ftgen(13, 0, 128, 10, 1)
Tab20@global:i = ftgen(20, 0, 128, -7, 1, 128, 1)
Tab21@global:i = ftgen(21, 0, 128, -7, .3, 128, 1)
Tab22@global:i = ftgen(22, 0, 128, -7, 1, 128, .1)
Tab23@global:i = ftgen(23, 0, 128, -7, .5, 128, .5)
Tab24@global:i = ftgen(24, 0, 128, -7, .3, 64, 1, 64, .3)
Tab25@global:i = ftgen(25, 0, 128, -7, .1, 64, 1, 64, .1)
Tab26@global:i = ftgen(26, 0, 128, -7, 1, 64, .3, 64, 1)
Tab30@global:i = ftgen(30, 0, 0, -23, "string-128")
Tab31@global:i = ftgen(31, 0, 16384, -23, "torus-128x8")
Tab32@global:i = ftgen(32, 0, 16384, -23, "full-128")
Tab33@global:i = ftgen(33, 0, 16384, -23, "circularstring-128")
Tab40@global:i = ftgen(40, 0, 128, -7, 0, 64, 1, 64, 0)
Tab41@global:i = ftgen(41, 0, 128, -7, 1, 128, 1)
Tab42@global:i = ftgen(42, 0, 128, -7, 0, 128, 2)
Tab43@global:i = ftgen(43, 0, 128, -7, 1, 64, 2, 64, 1)
Tab50@global:i = ftgen(50, 0, 128, -7, 1, 128, 1)
Tab51@global:i = ftgen(51, 0, 128, -7, 1, 128, .9)
Tab52@global:i = ftgen(52, 0, 128, -7, .01, 64, 1, 64, .01)
Tab53@global:i = ftgen(53, 0, 128, -7, 1, 128, .0001)
Tab54@global:i = ftgen(54, 0, 128, -7, 1, 64, .01, 64, 1)
Tab60@global:i = ftgen(60, 0, 128, -7, 0, 128, 0)
Tab61@global:i = ftgen(61, 0, 128, -7, -.1, 128, .1)
Tab62@global:i = ftgen(62, 0, 128, -7, 0, 128, .02)
Tab63@global:i = ftgen(63, 0, 128, -7, .02, 128, 0)
Tab64@global:i = ftgen(64, 0, 128, -7, .01, 128, .01)
Tab70@global:i = ftgen(70, 0, 128, -7, 0, 128, 127)
Tab71@global:i = ftgen(71, 0, 128, -7, 0, 64, 127, 64, 0)
Tab72@global:i = ftgen(72, 0, 128, -7, 0, 32, 32, 32, 64, 32, 127, 32, 0)
Tab73@global:i = ftgen(73, 0, 128, -5, 1, 32, 64, 32, 1, 32, 127, 32, 1)
Tab74@global:i = ftgen(74, 0, 128, -5, 1, 32, 127, 32, 64, 32, 127, 32, 1)
Tab75@global:i = ftgen(75, 0, 128, -7, 127, 64, 0, 64, 127)
Tab8@global:i = ftgen(8, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)

// a state
// based on the scanned toots by Dr. Richard Boulanger
// matthew j thies 5/4/00
// example of readable orc/sco format

gcmb@global:a init 0

instr 1
  condfn:i = p6
  masf:i = p7
  a0:a = a(0)
  trj:i = p8
  velf:i = p9
  cntrf:i = p10
  dampf:i = p11
  spgmtrxf:i = p14
  scnrat:i = p15
  cmbsnd:i = p16
  rvbsnd:i = 0
  ipan:i = p17

  spgstf:k = linseg:k(p12, p3, p13)
  env:k = expseg:k(0.01, p3 * 0.1, 1, p3 * 0.6, 1, p3 * 0.3, 0.001)
  fcenv:k = linseg:k(5000, p3, 1000)

  // scanu  icondfn, iscnrat, ivelf, imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu condfn, scnrat, velf, masf, spgmtrxf, cntrf, dampf, 2, spgstf, 0.2, -0.05, 0.1, 0.5, 0.5, 0, a0, 0, 1
  // scans   kamp,      kfreq, itrj, iid
  a1:a = scans(ampdb(p4), cpspch(p5), trj, 1)

  // ar   rezzy   asig, xfco, xres[, imode]
  filt:a = rezzy(a1, fcenv, 20)  // resonant filter
  bal:a = balance(filt, a1)      // balance level
  a1 = dcblock(bal)
  sig:a = a1 * env
  outs (sig * ipan) / 32768, (sig * (1 - ipan)) / 32768

  gcmb = gcmb + (a1 * cmbsnd)

endin

instr 198                        // global comb
  dur:i = p3
  itime:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  ktime:k = linseg:k(10, 78, 10, 12, 12, 20, 11, 2, 10)
  acomb:a = comb(gcmb, ktime, loop, 0)
  outs (acomb * env) / 32768, (acomb * env) / 32768
  gcmb = 0
endin
</CsInstruments>
<CsScore>
// Initial Condition/State

// Initial Masses

// Spring matrix

// Centering force

// Damping

// Initial velocity

// Trajectory

// Pluck

// Sine wave

// tempo
//    t1  b1  t2  b2  t3  b3  t4  b4  t5  b5  t6  b6
t 0 90 50 90 78 92 92 93 120 90 128 87

// advance
a 0 0 8

// SCANNED
// P1 p2  p3  p4   p5     p6   p7    p8  p9     p10     p11     p12     p13    p14        p15     p16
//            amp  pch    cond masf  traj  velf  icntrf  idampf  spstf1  spstf2 ispgmtrxf  scnrat  icmbsnd
// I1  0   3   86   7.00   13   20   71    64    41      50      .01     .6     31         .01    0
// I1  1   .   .    7.07   .    20    .     .     .       .       .6      .01    .          .      0
// I1  2   5   .    8.00   .    20    .     .     .       .       .9      .1     .          .      0

// P1 p2  p3  p4   p5     p6   p7    p8  p9     p10     p11     p12     p13    p14        p15     p16      p17
//            amp  pch    cond masf  traj  velf  icntrf  idampf  spstf1  spstf2 ispgmtrxf  scnrat  icmbsnd  pan
i 1 8  5 81 8.00 12 20 71 60 41 50 .01 .1  30 .1 .3 .5
i 1 9  . .  8.04 .  20 .  .  .  .  .01 .06 .  .  .  .
i 1 10 5 .  8.05 .  20 .  .  .  .  .01 .1  .  .  .  .
i 1 15 5 75 7.00 12 20 71 60 41 50 .01 .06 .  .1 .  .
i 1 16 . .  7.02 .  20 .  .  .  .  .01 .1  .  .  .  .
i 1 17 5 .  7.05 .  20 .  .  .  .  .01 .1  .  .  .  .

i 1 22 5 83 8.00 12 20 71 60 41 50 .01 .1  . .1 . .
i 1 23 . .  8.04 .  20 .  .  .  .  .01 .06 . .  . .
i 1 24 5 .  8.05 .  20 .  .  .  .  .01 .1  . .  . .
i 1 29 5 80 7.00 12 20 71 60 41 50 .01 .06 . .1 . .
i 1 30 . .  7.02 .  20 .  .  .  .  .01 .1  . .  . .
i 1 31 5 .  7.05 .  20 .  .  .  .  .01 .1  . .  . .

i 1 36 5 86 8.00 12 20 71 60 41 50 .01 .1  . .01 .3 .
i 1 37 . .  8.04 .  20 .  .  .  .  .01 .06 . .   .  .
i 1 38 5 .  8.05 .  20 .  .  .  .  .01 .1  . .   .  .
i 1 43 5 83 7.00 12 20 71 .  41 50 .01 .06 . .01 .  .
i 1 44 . .  7.02 .  20 .  .  .  .  .01 .1  . .   .  .
i 1 45 5 .  7.05 .  20 .  .  .  .  .01 .1  . .   .  .

i 1 50 5 86 8.00 12 20 71 60 41 50 .01 .1  . .01 .6 .6
i 1 51 . .  8.04 .  20 .  .  .  .  .01 .06 . .   <  .4
i 1 52 5 .  8.05 .  20 .  .  .  .  .01 .1  . .   .  .7
i 1 57 5 83 7.00 12 20 71 .  41 50 .01 .06 . .01 .  .3
i 1 58 . .  7.02 .  20 .  .  .  .  .01 .1  . .   .  .8
i 1 59 5 .  7.05 .  20 .  .  .  .  .01 .1  . .   .8 .2

// GLOBAL COMB
// p1   p2    p3    p4    p5
//ins strt dur time loop
i 198 0    36  10   .5

e
</CsScore>
</CsoundSynthesizer>
