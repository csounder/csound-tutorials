<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-orbit-modern.csd: A Planet with Two Suns
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// Orchestra
// Planetary Orbit Instrument
// Coded: 3/6/97 by Hans Mikelson

instr 1

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.1, p4, p3 - 0.2, p4, 0.1, 0)

  // planet position (x, y, z) & velocity (vx, vy, vz)
  kx:k init 0
  ky:k init 0.1
  kz:k init 0
  kvx:k init 0.5
  kvy:k init 0.6
  kvz:k init -0.1

  // star 1 mass & x, y, z
  mass1:i = p5
  s1x:i = 0
  s1y:i = 0
  s1z:i = p7

  // star 2 mass & x, y, z
  mass2:i = p6
  s2x:i = 0
  s2y:i = 0
  s2z:i = -p7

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
  kvx = kvx + kax
  kvy = kvy + kay
  kvz = kvz + kaz

  // update the position
  kx = kx + kvx
  ky = ky + kvy
  kz = kz + kvz

  // pan x & y coordinates to separate channels
  outx:a = kx * ampenv
  outy:a = ky * ampenv
  outs outx, outy

endin
</CsInstruments>
<CsScore>
:***************************************************************
// Score

t 0 400

// Planetary orbit in a binary star system
//  Start Dur Amplitude Mass1 Mass2 Separation
i 1 0     8   .061      .4    .34   1.1
i 1 6     4   .0305     .5    .6    2
i 1 7     4   .183      .5    .5    1
i 1 10    4   .0916     .4    .4    1.2
</CsScore>
</CsoundSynthesizer>
