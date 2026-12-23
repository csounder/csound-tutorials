<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2008-modern.csd: A Struck String with Hammer Action
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Mass@global:i  = ftgen(1, 0, 1025, 7, -1, 1024, 1)  // a linear distribution of the masses
Pulse@global:i = ftgen(2, 0, 256, 11, 50)  // initial pulse to excite the string

gmaxn@global:i = 20         // the maximum number of discrete masses you'll use
// allocate some ZAK space
zakinit 1, 4 * gmaxn        // we should need a 4-dimensional array here
// (actual, previous and next positions, and actual forces)
// strange struck string. 20 masses! (be patient)

instr 1                     // as 2005 with a hammer action link, the last one
  // variables to play with : inm (<=gimaxn), k (0 to 1), z
  inm:i = 20                // 18 effective masses (both grounds act like infinite masses)
  ndx:k init 1
  // set k and z
  ik:i = p4
  iz:i = p5
  // normalize (don't touch this!)
  ik = ik / (sr * sr)
  iz = iz / (1000000000 * sr)
  maxx:i = 0.3
  maxm:i = 40
  mhammer:i = 20
  skip:k init 0
  if skip == 1 kgoto noinitveloc
  // initialize positions with a waveform (F2)
  // initial velocities are set to 0
loop0:
  iprevx:k = table:k(ndx / inm, 2, 1)
  zkw maxx * (iprevx), ndx
  zkw maxx * (iprevx), inm + ndx
  ndx = ndx + 1
  if ndx < inm - 1 goto loop0
  ndx = 0
  skip = 1
noinitveloc:
  // calculate actual forces and positions of masses
  // mass" on the left - ground
  rightx:k = zkr(ndx + 1)
  prevrightx:k = zkr(ndx + inm + 1)
  kf:k = ik * (rightx) + iz * ((rightx - prevrightx))
  zkw kf, ndx + 3 * inm
  ndx = ndx + 1
  // central masses
loop1:
  // initialize masses (F1)
  km:k = tablei:k(ndx / inm, 1, 1)
  km = maxm * (km + 1) / 2  // for a table in (-1,1) - masses must be > 0!
  km = km / 1000000000      // don't touch!
  kx:k = zkr(ndx)
  prevx:k = zkr(ndx + inm)
  rightx = zkr(ndx + 1)
  prevrightx = zkr(ndx + inm + 1)
  leftf:k = zkr(ndx + 3 * inm - 1)
  kf = -leftf + ik * (rightx - kx) + iz * ((rightx - prevrightx) - (kx - prevx))
  nextx:k = kf / km + 2 * kx - prevx
  zkw kf, ndx + 3 * inm
  zkw nextx, ndx + 2 * inm
  ndx = ndx + 1
  if ndx < inm - 2 goto loop1
  // last mass,hammer-type link & ground
  km = tablei:k(ndx / inm, 1, 1)
  km = maxm * (km + 1) / 2  // for a table in (-1,1) - masses must be > 0!
  km = km / 1000000000      // don't touch!
  leftx:k = kx
  kx = rightx
  prevx = zkr(ndx + inm)
  rightx = zkr(ndx + 1)
  prevrightx = zkr(ndx + inm + 1)
  leftf = kf
  if kx > leftx goto nolink
  kf = -leftf + ik * (rightx - kx) + iz * ((rightx - prevrightx) - (kx - prevx))
  flast:k = -kf + ik * (-rightx) + iz * (-(rightx - prevrightx))
  goto next
nolink:
  kf = -leftf
  flast = ik * (-rightx) + iz * (-(rightx - prevrightx))
next:
  nextx = kf / km + 2 * kx - prevx
  lastx:k = flast / mhammer + 2 * rightx - prevrightx
  // update variables for next pass
  ndx = 1
loop2:
  kx = zkr(ndx)
  nextx = zkr(ndx + 2 * inm)
  zkw kx, ndx + inm
  zkw nextx, ndx
  zkw 0, ndx + 2 * inm      // this shouldn't be necessary (?)
  zkw 0, ndx + 3 * inm      // ID. (?)
  ndx = ndx + 1
  if ndx < inm - 1 goto loop2
  kout:k = zkr(int(inm / 2))
  aout:a = upsamp(kout)
  outall aout
  ndx = 0
endin

instr 2                     // clears the ZAK space
  zkcl 0, 4 * gmaxn         // sorry for the trick !
endin
</CsInstruments>
<CsScore>
//ins  strt   dur
i 2    0      .01
//ins  strt   dur  k    damping
i 1    0.02   2    0.4  1000
//ins  strt   dur
i 2    2.02   .01
//ins  strt   dur  k    damping
i 1    2.04   2    0.3  300
//ins  strt   dur
i 2    4.04   .01
//ins  strt   dur  k    damping
i 1    4.06   9    0.5  100
//ins  strt   dur
i 2    13.06  .01
//ins  strt   dur  k    damping
i 1    13.08  8    0.6  200
</CsScore>
</CsoundSynthesizer>
