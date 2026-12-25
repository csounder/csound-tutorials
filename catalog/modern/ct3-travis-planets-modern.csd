<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-travis-planets-modern.csd: One Planet, Three Stars
// Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 14
  setksmps 1

  ampenv:k = linseg:k(0, 0.001, p4, p3 - 0.002, p4, 0.001, 0)
  ifr:i = 1                        // Friction
  ih:i = p5                        // Step

  // Planet 1
  kx:k init p11
  ky:k init p12
  kz:k init p13
  kvx:k init p14
  kvy:k init p15
  kvz:k init p16
  // Star 1
  mass1:i = p6
  s1x:i = 0
  s1y:i = 0
  s1z:i = p9
  // Star 2
  mass2:i = p7
  s2x:i = 0
  s2y:i = 0
  s2z:i = -p9
  // Star 3
  mass3:i = p8
  s3x:i = p10
  s3y:i = p10
  s3z:i = 0

  // Calculate distance to Star 1
  kdx:k = s1x - kx
  kdy:k = s1y - ky
  kdz:k = s1z - kz
  sqradius:k = kdx * kdx + kdy * kdy + kdz * kdz + 1
  radius:k = sqrt(sqradius)
  // Determine Acceleration due to Star 1
  kax:k = mass1 / sqradius * kdx / radius
  kay:k = mass1 / sqradius * kdy / radius
  kaz:k = mass1 / sqradius * kdz / radius
  // Cacl. to Star 2
  kdx = s2x - kx
  kdy = s2y - ky
  kdz = s2z - kz
  sqradius = kdx * kdx + kdy * kdy + kdz * kdz + 1
  radius = sqrt(sqradius)
  // Determine Acceleration due to Star 2
  kax = kax + mass2 / sqradius * kdx / radius
  kay = kay + mass2 / sqradius * kdy / radius
  kaz = kaz + mass2 / sqradius * kdz / radius
  // Cacl. to Star 3
  kdx = s3x - kx
  kdy = s3y - ky
  kdz = s3z - kz
  sqradius = kdx * kdx + kdy * kdy + kdz * kdz + 1
  radius = sqrt(sqradius)
  // Determine Acceleration due to Star 3
  kax = kax + mass3 / sqradius * kdx / radius
  kay = kay + mass3 / sqradius * kdy / radius
  kaz = kaz + mass3 / sqradius * kdz / radius
  // update velocity
  kvx = ifr * kvx + ih * kax
  kvy = ifr * kvy + ih * kay
  kvz = ifr * kvz + ih * kaz
  // update position
  kx = kx + ih * kvx
  ky = ky + ih * kvy
  kz = kz + ih * kvz
  anz:a = rand:a(1000)

  outx:a = butbp(anz * ampenv, kx * 10, 10)
  outy:a = ky * ampenv
  aoutz:a = kz * ampenv

  outs outx / 32768, outy / 32768  // +aoutz
endin
</CsInstruments>
<CsScore>
//p1 sta dur amp h   M1 M2 M3 Sep1 Sep2 x  y  z  vx  vy  vz
i 14 0   10  100 .01 20 10 15 100  50   .1 .1 0  .5  .6  -.1  // Planet 1
i 14 0   10  100 .01 20 10 15 100  50   1  .1 .3 1.5 -.3 -.2  // Planet 2
i 14 0   10  100 .01 20 10 15 100  50   .1 3  .2 .2  .7  .4  // Planet 3
</CsScore>
</CsoundSynthesizer>
