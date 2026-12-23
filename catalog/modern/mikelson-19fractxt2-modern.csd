<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-19fractxt2-modern.csd: Chaotic Oscillators: Lorenz, Rossler and a Planet
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// an assortment of chaotic, fractal and related instruments
// coded by hans mikelson  march 27, 1997
// 1. the lorenz attractor
// 2. the rossler attractor
// 3. planet orbiting in a binary star system

// this instrument is based on the lorenz equations one of the
// first chaotic systems discovered.  i use it here as an
// oscillator.  ah can be used to change the pitch.  scale
// will change the volume.

instr 1

  ax:a init p5
  ay:a init p6
  az:a init p7
  as:a init p8
  ar:a init p9
  ab:a init p10
  ah:a init p11
  panl:i = p12
  panr:i = 1 - panl

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0) // Amplitude Envelope

  xnew:a = ax + ah * as * (ay - ax)
  ynew:a = ay + ah * (-ax * az + ar * ax - ay)
  znew:a = az + ah * (ax * ay - ab * az)

  ax = xnew
  ay = ynew
  az = znew

  outs ax * ampenv * panl, ay * ampenv * panr
endin

instr 2                                                   // rossler's attractor

  ax:a init 0
  ay:a init 0
  az:a init 0
  ih:i = p5
  aa:a init 0.375
  ib:i = p6
  ic:i = p7
  panl:i = p8
  panr:i = 1 - panl

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  aa = oscil:a(1 / 7, 0.5, 1)
  aa = 0.3 + aa

  xnew:a = ax + ih * (-ay - az)
  ynew:a = ay + ih * (ax + aa * ay)
  znew:a = az + ih * (ib + ax * az - ic * az)

  ax = xnew
  ay = ynew
  az = znew

  outs ampenv * ax * panl, ampenv * ay * panr

endin

// this simulates a planet orbiting in a multiple star system
instr 3

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  // planet position (x, y, z) & velocity (vx, vy, vz)
  kx:k init 0
  ky:k init 0.1
  kz:k init 0
  kvx:k init 0.5
  kvy:k init 0.6
  kvz:k init -0.1
  ih:i = p5
  panl:i = p9
  panr:i = 1 - panl

  // star 1 mass & x, y, z
  mass1:i = p6
  s1x:i = 0
  s1y:i = 0
  s1z:i = p8

  // star 2 mass & x, y, z
  mass2:i = p7
  s2x:i = 0
  s2y:i = 0
  s2z:i = -p8

  // calculate distance to star 1
  kdx:k = s1x - kx
  kdy:k = s1y - ky
  kdz:k = s1z - kz
  sqradius:k = kdx * kdx + kdy * kdy + kdz * kdz + 1
  radius:k = sqrt(sqradius)

  // determine acceleration due to star 1 (ax, ay, az)
  kax:k = mass1 / sqradius * kdx / radius
  kay:k = mass1 / sqradius * kdy / radius
  kaz:k = mass1 / sqradius * kdz / radius

  // calculate distance to star 2
  kdx = s2x - kx
  kdy = s2y - ky
  kdz = s2z - kz
  sqradius = kdx * kdx + kdy * kdy + kdz * kdz + 1
  radius = sqrt(sqradius)

  // determine acceleration due to star 2 (ax, ay, az)
  kax = kax + mass2 / sqradius * kdx / radius
  kay = kay + mass2 / sqradius * kdy / radius
  kaz = kaz + mass2 / sqradius * kdz / radius

  // update the velocity
  kvx = kvx + ih * kax
  kvy = kvy + ih * kay
  kvz = kvz + ih * kaz

  // update the position
  kx = kx + ih * kvx
  ky = ky + ih * kvy
  kz = kz + ih * kvz

  outx:a = kx * ampenv * panl
  outy:a = ky * ampenv * panr
  outs outx, outy

endin
</CsInstruments>
<CsScore>
// An assortment of chaotic, fractal and related instruments
//  coded by hans mikelson  september 20, 1997
// 1. THE LORENZ ATTRACTOR
// 2. THE ROSSLER ATTRACTOR
// 3. planet orbiting in a binary star system

t 0 400

// ROSSLER ATTRACTOR
//  START DUR AMP    FREQ B   C   PAN
i 2 0     1   .061   .04  4   4   1
i 2 +     1   <      .06  4   4   <
i 2 .     1   <      .08  4   4   <
i 2 .     1   <      .10  4   4   <
i 2 .     1   <      .12  4   4   <
i 2 .     1   <      .14  4   4   <
i 2 .     1   <      .16  4   4   <
i 2 .     1   .168   .18  4   4   0
i 2 .     1   .061   .14  4   4   1
i 2 .     1   .0763  .16  4   4   <
i 2 .     1   .0916  .18  4   4   <
i 2 .     1   .107   .20  4   4   <
i 2 .     1   .122   .22  4   4   <
i 2 .     1   .137   .24  4   4   <
i 2 .     1   .153   .26  4   4   <
i 2 .     1   .168   .28  4   4   0
i 2 .     1   .0916  .26  4.0 4   .8
i 2 .     1   .0854  .30  4.0 4   .1
i 2 .     1   .0793  .26  3.8 4   .9
i 2 .     1   .0732  .32  4.0 4   .6
i 2 .     1   .0671  .26  3.6 4   .2
i 2 .     1   .061   .30  4.0 3.8 .8
i 2 .     1   .0549  .26  3.4 4   .3
i 2 .     1   .0488  .32  4.0 4   .4
i 2 .     1   .0427  .26  3.2 4   .9
i 2 .     1   .0366  .30  4.0 4   .1
i 2 .     1   .104   .26  3.8 4   1
i 2 .     1   .0977  .20  3.7 4   <
i 2 .     1   .0916  .26  3.6 4   <
i 2 .     1   .0854  .20  3.5 4   <
i 2 .     1   .0793  .26  3.4 4   0
i 2 .     1   .0732  .20  3.2 3.8 <
i 2 .     1   .061   .26  3.1 3.6 <
i 2 .     1   .0488  .20  3.0 4   <
i 2 .     1   .0366  .26  2.9 4   1
i 2 .     1   .0244  .20  3.0 3.9 <
i 2 .     1   .0183  .20  3.0 3.8 <
i 2 .     1   .0122  .20  3.0 3.7 <
i 2 .     1   .0061  .20  3.0 3.6 <
i 2 .     1   .00305 .20  3.0 3.5 .5

// PLANETARY ORBIT IN A BINARY STAR SYSTEM
//  START DUR AMP   H   MASS1 MASS2 SEPARATION PAN
i 3 16    16  .0305 .2  .5    .6    2          .7
i 3 28    48  .0763 .15 .4    .34   1.1        .5
i 3 52    4   .061  .3  .5    .5    1          .2
i 3 +     .   .0763 .3  .5    .48   1.2        <
i 3 .     .   .0916 .3  .5    .46   1.4        <
i 3 .     .   .107  .3  .5    .44   1.6        <
i 3 .     8   .0916 .3  .5    .42   1.8        .8

//  START DUR AMP    X   Y  Z  S  R  B     H    PAN
i 1 80    1.5 .0153  .6  .6 .6 32 28 2.667 .01  1
i 1 +     .   .0107  .6  .6 .6 30 28 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 28 28 2.667 .01  <
i 1 .     .   .00763 .6  .6 .6 26 28 2.667 .01  .5
i 1 .     .   .00916 .6  .6 .6 24 28 2.667 .01  <
i 1 .     .   .00458 .6  .6 .6 22 28 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 20 28 2.667 .01  <
i 1 .     .   .0061  .6  .6 .6 24 28 2.667 .01  .8
i 1 96    1.5 .0153  .6  .6 .6 32 28 2.667 .01  .2
i 1 +     .   .0107  .6  .6 .6 30 27 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 28 26 2.667 .01  <
i 1 .     .   .00763 .6  .6 .6 26 25 2.667 .01  .5
i 1 .     .   .00916 .6  .6 .6 24 24 2.667 .01  <
i 1 .     .   .00458 .6  .6 .6 22 23 2.667 .01  <
i 1 .     .   .0122  .6  .6 .6 20 22 2.667 .01  <
i 1 .     .   .0061  .6  .6 .6 24 21 2.667 .01  .1
i 2 106   1   .061   .04 4  4  0
i 2 +     1   .0763  .06 4  4  <
i 2 .     1   .0916  .08 4  4  <
i 2 .     1   .107   .10 4  4  <
i 2 .     1   .122   .12 4  4  <
i 2 .     1   .137   .14 4  4  <
i 2 .     1   .153   .16 4  4  <
i 2 .     1   .168   .18 4  4  1
i 1 114   1.5 .0153  .6  .6 .6 30 21 2.66  .01  1
i 1 +     .   .0107  .6  .6 .6 30 21 2.64  .01  .6
i 1 .     .   .0122  .6  .6 .6 30 21 2.62  .01  0
i 1 .     .   .00763 .6  .6 .6 30 21 2.60  .01  .8
i 1 .     .   .00916 .6  .6 .6 30 21 2.58  .01  .3
i 1 .     .   .00458 .6  .6 .6 30 21 2.56  .01  .5
i 1 .     .   .0122  .6  .6 .6 30 21 2.54  .01  1
i 1 .     .   .0061  .6  .6 .6 30 21 2.52  .01  .2
i 2 126   1   .061   .14 4  4  1
i 2 +     1   <      .16 4  4  <
i 2 .     1   <      .18 4  4  <
i 2 .     1   <      .20 4  4  <
i 2 .     1   <      .22 4  4  <
i 2 .     1   <      .24 4  4  <
i 2 .     1   <      .26 4  4  <
i 2 .     1   .122   .28 4  4  0
i 3 130   8   .0916  .04 .5 .6 2  .5
i 3 +     .   .0916  <   .5 .6 2  .5
i 3 .     .   .0916  <   .5 .6 2  .5
i 3 .     .   .0916  .16 .5 .6 2  .5
i 1 150   1   .0153  .6  .6 .6 30 21 2.52  .002 0
i 1 +     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   .0366  .6  .6 .6 30 21 2.30  .012 1
i 1 164   1   .0244  .6  .6 .6 30 21 2.00  .012 1
i 1 +     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   <      .6  .6 .6 30 21 <     <    <
i 1 .     .   .061   .6  .6 .6 30 21 2.30  .002 0
</CsScore>
</CsoundSynthesizer>
