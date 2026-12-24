<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-fractxt-modern.csd: Lorenz, Rossler and a Planet
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// An assortment of chaotic, fractal and related instruments
// Coded by Hans Mikelson  March 27, 1997
// 1. The Lorenz Attractor
// 2. The Rossler Attractor
// 3. Planet Orbiting in a Binary Star System

// This instrument is based on the Lorenz equations one of the
// first chaotic systems discovered.  I use it here as an
// oscillator.  ah can be used to change the pitch.  Scale
// will change the volume.

instr 1

  ax:a init p5
  ay:a init p6
  az:a init p7
  as:a init p8
  ar:a init p9
  ab:a init p10
  ah:a init p11

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0) // amplitude envelope

  xnew:a = ax + ah * as * (ay - ax)
  ynew:a = ay + ah * (-ax * az + ar * ax - ay)
  znew:a = az + ah * (ax * ay - ab * az)

  ax = xnew
  ay = ynew
  az = znew

  outs ax * ampenv, ay * ampenv
endin

instr 2                                                   // rossler's attractor

  ax:a init 0
  ay:a init 0
  az:a init 0
  ih:i = p5
  aa:a init 0.375
  ib:i = p6
  ic:i = p7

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

  outs ampenv * ax, ampenv * ay

endin

// this simulates a planet orbiting in a multiple star system.
instr 3

  ampenv:k = linseg:k(0, 0.1, p4, p3 - 0.2, p4, 0.1, 0)

  // planet position (x, y, z) & velocity (vx, vy, vz)
  kx:k init 0
  ky:k init 0.1
  kz:k init 0
  kvx:k init 0.5
  kvy:k init 0.6
  kvz:k init -0.1
  ih:i = p5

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

  outx:a = kx * ampenv
  outy:a = ky * ampenv
  outs outx, outy

endin
</CsInstruments>
<CsScore>
// An assortment of chaotic, fractal and related instruments
//  Coded by Hans Mikelson  March 27, 1997
// 1. The Lorenz Attractor
// 2. The Rossler Attractor
// 3. Planet Orbiting in a Binary Star System

t 0 400

//  Start Dur Amp   X  Y  Z  S  R  B     h
i 1 0     8   .0183 .6 .6 .6 10 28 2.667 .01
i 1 +     .   .0183 .6 .6 .6 22 28 2.667 .01
i 1 .     .   .0183 .6 .6 .6 32 28 2.667 .01

// Rossler Attractor
//  Start Dur Amp   Freq B C
i 2 24    8   .0916 .1   2 4
i 2 +     .   .122  .1   3 4
i 2 .     .   .244  .04  4 4

// Planetary orbit in a binary star system
//  Start Dur Amp   h  Mass1 Mass2 Separation
i 3 48    16  .0916 .5 .4    .34   1.1
i 3 60    .   .0763 .2 .5    .6    2
i 3 72    .   .0916 .3 .5    .5    1
</CsScore>
</CsoundSynthesizer>
