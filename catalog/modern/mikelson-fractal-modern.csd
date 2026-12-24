<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-fractal-modern.csd: Four Attractors
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// An assortment of chaotic, fractal and related instruments
// Coded by Hans Mikelson  March 9, 1997

// 1. The Lorenz Attractor  : Borrowed from the Csound mailing list
// 2. Duffings System or Cubic Oscillator
// 3. Planet Orbiting in a Binary Star System
// 4. The Rossler Attractor
// 5. K A Oscillator

instr 1

  // lorenz equations system at a-rate with all parameters time-variable

  ipi:i = 6.283184
  mix:a init 0

  // p4 p5 i p6 = initial values for control parameters
  // p7       = time differential (not less than 0.02 - may be improved using Runge-Kutta
  // integration methode but it is very time consuming )
  // p8 amplitude
  // p9 zoom factor (a kind of temporal window applied to trajectories, values of
  // aprox. 5 are equivalent-almost- to downing p7 at the price of
  // a bit slowing down computing time...)
  // p10 p11 p12 = deviation value for p6 p7 p8
  // (It is implemented with a simple line statement, but
  // improving it is straightforward)

  contzoom:k init 0
  zoom:k init p9

  prof:i = p8
  idt:i = p7

  // newton integration methode

  adx:a init 0   // diferentials
  ady:a init 0
  adz:a init 0
  ax:a init 0.6  // values
  ay:a init 0.6
  az:a init 0.6

  // aa, ab AND ac HOLDS FOR THE VALUES OF CONTROL PARAMETERS

  aa:a = line:a(p4, p3, p4 + p10)
  ab:a = line:a(p5, p3, p5 + p11)
  ac:a = line:a(p6, p3, p6 + p12)

  aa init p4
  ab init p5
  ac init p6

loop1:
  adx = aa * (ay - ax)
  ady = ax * (ab - az) - ay
  adz = ax * ay - ac * az
  ax = ax + (idt * adx)
  ay = ay + (idt * ady)
  az = az + (idt * adz)

  contzoom = contzoom + 1

  if contzoom >= zoom kgoto sortida
  if contzoom != zoom kgoto loop1

sortida:
  mixx:a = ax * prof
  mixy:a = ay * prof

  outs mixx, mixy

  contzoom = 0

endin

instr 2          // duffings system or cubic oscillator
  // i can't seem to get this one to work
  // dx = y
  // dy = Ax^3-By+C cos(t)

  ax:a init 0
  ay:a init 0

  ka:k init p6
  kb:k init p7
  kc:k init p8
  kh:k init p5

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  xnew:a = ay
  cos1:a = oscil:a(kc, kh, 1, 0.25)
  ay = ay + kh * (ka * ax * ax * ax - kb * ay + cos1)
  ax = xnew

  outs ampenv * ax, ampenv * ay

endin

instr 3
  // this simulates a planet orbiting in a multiple star system.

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

instr 4          // rossler's attractor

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

instr 5          // k a oscillator

  ax:a init p5
  ib:i = p6

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  ax = ax * ib * (1 - ax)

  outs ampenv * (ax - 0.5), ampenv * (ax - 0.5)

endin
</CsInstruments>
<CsScore>
// An assortment of chaotic, fractal and related instruments
//  Coded by Hans Mikelson  March 9, 1997
// 1. The Lorenz Attractor
// 2. Duffings System or Cubic Oscillator
// 3. Planet Orbiting in a Binary Star System
// 4. The Rossler Attractor
// 5. K A Oscillator

t 0 400

//Start Dur A1 B1 C1 Time  (dT) Amplitude KZoom A2 B2 C2
i 1     0   4  22 28 2.667 .01  .0183     3     5  0  0
i 1     4   4  26 28 2.667 .01  .0183     4     0  10 0

// Planetary orbit in a binary star system
//  Start Dur Amp  Freq Mass1 Mass2 Separation
i 3 8     4   .183 .5   .4    .34   1.1
i 3 +     .   .153 .4   .5    .6    2
i 3 .     .   .183 .3   .5    .5    1

// Rossler Attractor
//  Start Dur Amp  Freq B C
i 4 20    4   .061 .1   2 4
i 4 +     .   .061 .1   3 4
i 4 .     .   .061 .04  4 4

// K A Oscillator
//  Start Dur Amp  X  B
i 5 32    4   .916 .5 3.5
i 5 +     4   .916 .4 3.6
i 5 .     4   .916 .3 3.7
</CsScore>
</CsoundSynthesizer>
