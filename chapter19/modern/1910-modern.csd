<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1910-modern.csd: A Planet Between Two Stars
// Hans Mikelson. From The Csound Book, chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// how hard one star at (0, 0, height) pulls on the planet
opcode pull(mass:i, height:i, x:k, y:k, z:k):(k, k, k)
  dz:k = height - z
  square:k = x * x + y * y + dz * dz + 1     // the 1 avoids dividing by 0 in a close encounter
  radius:k = sqrt(square)
  force:k = mass / square
  xout(force * (0 - x) / radius, force * (0 - y) / radius, force * dz / radius)
endop

instr 1910                                   // a planet in a binary star system
  setksmps(1)
  h:i = p5

  // the place and the speed of the planet
  x:k = init(0)
  y:k = init(0.1)
  z:k = init(0)
  vx:k = init(0.5)
  vy:k = init(0.6)
  vz:k = init(-0.1)

  // one step every ten samples, as on the CD-ROM (ksmps = 10)
  if (timeinstk() - 1) % 10 == 0 then
    ax1:k, ay1:k, az1:k = pull(p6, p8, x, y, z)
    ax2:k, ay2:k, az2:k = pull(p7, -p8, x, y, z)
    vx = vx + h * (ax1 + ax2)
    vy = vy + h * (ay1 + ay2)
    vz = vz + h * (az1 + az2)
    x = x + h * vx
    y = y + h * vy
    z = z + h * vz
  endif

  env:k = linseg(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  outch(1, a(x * env * p9), 2, a(y * env * (1 - p9)))
endin
</CsInstruments>
<CsScore>
t 0 400
//ins   strt  dur  amp    h    mass1  mass2  separation  pan
i 1910  0     16   0.09   .2   .5     .6     2           .7
i 1910  12    48   0.165  .15  .4     .34    1.1         .5
i 1910  36    4    0.15   .3   .5     .5     1           .2
i 1910  +     .    0.165  .3   .5     .48    1.2         <
i 1910  .     .    0.18   .3   .5     .46    1.4         <
i 1910  .     .    0.195  .3   .5     .44    1.6         <
i 1910  .     8    0.18   .3   .5     .42    1.8         .8
s
//ins   strt  dur  amp    h    mass1  mass2  separation  pan
i 1910  0     8    0.18   .04  .5     .6     2           .5
i 1910  +     .    0.18   <    .5     .6     2           .5
i 1910  .     .    0.21   <    .5     .6     2           .5
i 1910  .     .    0.21   .16  .5     .6     2           .5
</CsScore>
</CsoundSynthesizer>
