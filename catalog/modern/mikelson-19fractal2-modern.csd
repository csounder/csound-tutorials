<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-19fractal2-modern.csd: Ten Chaotic Systems
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// an assortment of chaotic, fractal and related instruments
// coded by hans mikelson  march 9, 1997

// 1. the lorenz attractor
// 2. duffings system or cubic oscillator
// 3. planet orbiting in a binary star system
// 4. the rossler attractor
// 5. k a oscillator
// 6. feather fractals
// 7. simple chaos 1
// 8. simple chaos 2
// 9. simple chaos 3
// 10. simple chaos 4
// 11. simple chaos 5

// lorenz attractor

instr 1

  ax:a init p5
  ay:a init p6
  az:a init p7
  as:a init p8
  ar:a init p9
  ab:a init p10
  ah:a init p11

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  xnew:a = ax + ah * as * (ay - ax)
  ynew:a = ay + ah * (-ax * az + ar * ax - ay)
  znew:a = az + ah * (ax * ay - ab * az)

  ax = xnew
  ay = ynew
  az = znew

  outs ax * ampenv, ay * ampenv
endin

instr 2   // duffings system or cubic oscillator
  // i can't seem to get this one to work
  // dx = y
  // dy = Ax^3-By+C cos(t) or dy=Ccos(t)-x^3-x-By

  fqc:i = cpspch(p5)

  ax:a init 0
  ay:a init 0

  ka:k init p6
  kb:k init p7
  kc:k init p8
  kh:k init p9

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  adx:a = ay
  cos1:a = oscil:a(kc, fqc, 1, 0.25)
  // ay    =       ay + kh*(-ka*ax*ax*ax+kb*ay+acos1)
  // ay    =       ay + kh*(ka*ax*ax*ax-kb*ay+acos1)
  ay = ay + kh * (-ka * ax * ax * ax - ax - kb * ay + cos1)
  ax = ax + kh * adx

  // outs    kampenv*ax, kampenv*ay

endin

instr 3
  // this simulates a planet orbiting in a multiple star system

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

instr 4   // rossler's attractor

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

instr 5   // k a oscillator

  fqc:i = cpspch(p5)
  ax:a init p6
  ib:i = p7

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

start:
  timout 0, 1 / fqc, resume
  xold:a = ax
  ax = ax * ib * (1 - ax)
  reinit start

resume:
  aout:a = tone(ax, fqc * 4)
  outs ampenv * (aout - 0.5), ampenv * (aout - 0.5)

endin

instr 6   // feather fractal

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  ih:i = p5
  ia:i = -0.48
  ic:i = 2 - 2 * ia
  ib:i = 0.93
  ax:a init 3
  ay:a init 0
  aw:a init ia * 3 + ic * 9 / 10

  az:a = ax
  ax = ib * ay + aw
  au:a = ax * ax
  aw = ia * ax + ic * au / (1 + au)
  ay = aw - az

  outs ax * ampenv, ay * ampenv

endin

instr 7   // simple chaos

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  ax:a init 0.5
  ay:a init 0.6
  az:a init 0.3
  ah:a init cpspch(p5) / 5500

  lfsinth:k = oscil:k(1, 1, 1)
  lfsinph:k = oscil:k(1, 0.5, 1)
  lfcosth:k = oscil:k(1, 1, 1, 0.25)
  lfcosph:k = oscil:k(1, 4, 1, 0.25)

  adx:a = ay
  ady:a = -ax + ay * az
  adz:a = 1 - ay * ay

  ax = ax + ah * adx
  ay = ay + ah * ady
  az = az + ah * adz

  aox:a = -ax * lfsinth + ay * lfcosth
  aoy:a = -ax * lfsinth * lfcosph - ay * lfsinth * lfcosph + az * lfsinph

  outs aox * ampenv, aoy * ampenv
endin

instr 8   // simple chaos 2

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  ax:a init 0.5
  ay:a init 0.3
  az:a init 0.6
  ah:a init cpspch(p5) / 6550

  lfsinth:k = oscil:k(1, 1, 1)
  lfsinph:k = oscil:k(1, 0.5, 1)
  lfcosth:k = oscil:k(1, 1, 1, 0.25)
  lfcosph:k = oscil:k(1, 0.5, 1, 0.25)

  adx:a = ay * az
  ady:a = ax * ax - ay
  adz:a = 1 - 4 * ax

  ax = ax + ah * adx
  ay = ay + ah * ady
  az = az + ah * adz

  aox:a = -ax * lfsinth + ay * lfcosth
  aoy:a = -ax * lfsinth * lfcosph - ay * lfsinth * lfcosph + az * lfsinph

  outs aox * ampenv, aoy * ampenv
endin

instr 9   // simple chaos 3

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  ax:a init 0.5
  ay:a init 0.3
  az:a init 0.6
  ah:a init cpspch(p5) / 6550
  loops:k init p6

  lfsinth:k = oscil:k(1, 1, 1)
  lfsinph:k = oscil:k(1, 0.5, 1)
  lfcosth:k = oscil:k(1, 1, 1, 0.25)
  lfcosph:k = oscil:k(1, 0.5, 1, 0.25)

  kcount:k = 0
loop:

  adx:a = ay + az
  ady:a = -ax + 0.5 * ay
  adz:a = ax * ax - az

  ax = ax + ah * adx
  ay = ay + ah * ady
  az = az + ah * adz

  kcount = kcount + 1
  if (kcount < loops) goto loop

  aox:a = -ax * lfsinth + ay * lfcosth
  aoy:a = -ax * lfsinth * lfcosph - ay * lfsinth * lfcosph + az * lfsinph

  outs aox * ampenv, aoy * ampenv
endin

instr 10  // simple chaos 4. these are all from sprott's fractal gallery simple chaotic flow gif animations

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  ax:a init 0.5
  ay:a init 0.3
  az:a init 0.6
  ah:a init cpspch(p5) / 6550
  loops:k init p6

  lfsinth:k = oscil:k(1, 1, 1)
  lfsinph:k = oscil:k(1, 0.5, 1)
  lfcosth:k = oscil:k(1, 1, 1, 0.25)
  lfcosph:k = oscil:k(1, 0.5, 1, 0.25)

  kcount:k = 0
loop:

  adx:a = 0.4 * ax + az
  ady:a = ax * az - ay
  adz:a = -ax + ay

  ax = ax + ah * adx
  ay = ay + ah * ady
  az = az + ah * adz

  kcount = kcount + 1
  if (kcount < loops) goto loop

  aox:a = -ax * lfsinth + ay * lfcosth
  aoy:a = -ax * lfsinth * lfcosph - ay * lfsinth * lfcosph + az * lfsinph

  outs aox * ampenv, aoy * ampenv
endin

instr 11  // simple chaos 5. these are all from sprott's fractal gallery simple chaotic flow gif animations

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  ax:a init 0.5
  ay:a init 0.3
  az:a init 0.6
  ah:a init cpspch(p5) / 6550
  loops:k init p6

  lfsinth:k = oscil:k(1, 1, 1)
  lfsinph:k = oscil:k(1, 0.5, 1)
  lfcosth:k = oscil:k(1, 1, 1, 0.25)
  lfcosph:k = oscil:k(1, 0.5, 1, 0.25)

  kcount:k = 0
loop:

  adx:a = -ay + az * az
  ady:a = ax + 0.5 * ay
  adz:a = ax - az

  ax = ax + ah * adx
  ay = ay + ah * ady
  az = az + ah * adz

  kcount = kcount + 1
  if (kcount < loops) goto loop

  aox:a = -ax * lfsinth + ay * lfcosth
  aoy:a = -ax * lfsinth * lfcosph - ay * lfsinth * lfcosph + az * lfsinph

  outs aox * ampenv, aoy * ampenv
endin
</CsInstruments>
<CsScore>
// An assortment of chaotic, fractal and related instruments
//  CODED BY HANS MIKELSON  MARCH 9, 1997
// 1. THE LORENZ ATTRACTOR
// 2. DUFFINGS SYSTEM OR CUBIC OSCILLATOR
// 3. planet orbiting in a binary star system
// 4. THE ROSSLER ATTRACTOR
// 5. K A OSCILLATOR
// 6. FEATHER FRACTALS
// 7. SIMPLE CHAOS 1
// 8. SIMPLE CHAOS 2

t 0 400

//  START DUR AMP   X  Y  Z  S  R  B     H
i 1 0     8   .0183 .6 .6 .6 10 28 2.667 .01
i 1 +     .   .0183 .6 .6 .6 22 28 2.667 .01
i 1 .     .   .0183 .6 .6 .6 32 28 2.667 .01
s
f 0 1
s
// PLANETARY ORBIT IN A BINARY STAR SYSTEM
//  START DUR AMP  FREQ MASS1 MASS2 SEPARATION
i 3 0     8   .183 .5   .4    .34   1.1
i 3 +     .   .153 .4   .5    .6    2
i 3 .     .   .183 .3   .5    .5    1
s
f 0 1
s
// ROSSLER ATTRACTOR
//  START DUR AMP   FREQ B C
i 4 0     8   .0916 .1   2 4
i 4 +     .   .122  .1   3 4
i 4 .     .   .244  .04  4 4
s
f 0 1
s
// K A OSCILLATOR
//  START DUR AMP  FREQ X  B
i 5 0     8   .916 7.00 .5 3.5
i 5 +     8   .916 8.00 .4 3.6
i 5 .     8   .916 7.05 .3 3.7
s
f 0 1
s
// FEATHER FRACTAL
i 6 0 8 .0305 .1
s
f 0 1
s
// DUFFINGS SYSTEM OR CUBIC OSCILLATOR
//  START DUR AMP FREQ A B  C  H
i 2 0     1   100 6.00 1 .2 40 .01
i 2 +     1   100 5.08 1 .2 .  .01
i 2 .     1   100 5.04 1 .2 .  .01
i 2 .     1   100 5.00 1 .2 .  .01
i 2 .     1   100 4.08 1 .2 .  .01
s
f 0 1
s
// SIMPLE ATTRACTOR
//  START DUR AMP  FREQ
i 7 0     16  .183 8.00
i 7 +     2   .    8.02
i 7 .     .   .    8.04
i 7 .     .   .    8.05
i 7 .     .   .    8.07
i 7 .     .   .    8.09
i 7 .     .   .    8.11
i 7 .     12  .    9.00
s
f 0 1
s
// SIMPLE ATTRACTOR
//  START DUR AMP  FREQ
i 8 0     8   .122 8.00
i 8 +     2   .    7.00
i 8 .     .   .    7.07
i 8 .     .   .    7.07
i 8 .     .   .    7.09
i 8 .     .   .    7.09
i 8 .     4   .    7.07
i 8 .     2   .    7.05
i 8 .     2   .    7.05
i 8 .     2   .    7.04
i 8 .     2   .    7.04
i 8 .     2   .    7.02
i 8 .     2   .    7.02
i 8 .     4   .    7.00
s
f 0 1
s
// SIMPLE ATTRACTOR
//  START DUR AMP   FREQ LOOPS
i 9 0     4   .0916 6.05 20
i 9 +     2   .     5.00 .
i 9 .     .   .     5.07 .
s
f 0 1
s
// SIMPLE ATTRACTOR
//   START DUR AMP   FREQ LOOPS
i 10 0     4   .0916 6.05 4
i 10 +     2   .     7.00 .
i 10 .     .   .     7.07 .
s
f 0 1
s
// SIMPLE ATTRACTOR
//   START DUR AMP   FREQ LOOPS
i 11 0     4   .0916 6.05 20
i 11 +     2   .     5.00 .
i 11 .     .   .     5.07 .
</CsScore>
</CsoundSynthesizer>
