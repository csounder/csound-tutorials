<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2004-modern.csd: A String of Twenty Masses
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

gmaxn@global:i = 20
// allocate some ZAK space
zakinit 1, 4 * gmaxn     // we should need a 4-dimensional array here
// (actual, previous and next positions, and actual forces)
// imaxn is the maximum number of discrete masses you'll use

instr 1                  // string with n masses. constant linear density
  inm:i = 20             // 18 effective masses (both grounds act like infinite masses)
  ndx:k init 0
  // set initial position and velocity of the mass
  ziw 0.7, 3 + inm       // initialize one position - here, the previous position of the 4th mass
  ziw 0.7, 3             // initialize one position - here, the actual position of the 4th mass
  // set k, z and m
  ik:i = p4
  iz:i = p5
  im:i = 30
  // normalize (don't touch this!)
  ik = ik / (sr * sr)
  iz = iz / (1000000000 * sr) // z given in n*s/(kg*10e-9)
  im = im / 1000000000   // mass given in kg*10e-9
  // calculate actual forces and positions of masses
  // mass" on the left - ground
  rightx:k = zkr(ndx + 1)
  prevrightx:k = zkr(ndx + inm + 1)
  kf:k = ik * (rightx) + iz * ((rightx - prevrightx))
  zkw kf, ndx + 3 * inm
  ndx = ndx + 1
  // central masses
loop1:
  kx:k = zkr(ndx)
  prevx:k = zkr(ndx + inm)
  rightx = zkr(ndx + 1)
  prevrightx = zkr(ndx + inm + 1)
  leftf:k = zkr(ndx + 3 * inm - 1)
  kf = -leftf + ik * (rightx - kx) + iz * ((rightx - prevrightx) - (kx - prevx))
  nextx:k = kf / im + 2 * kx - prevx
  zkw kf, ndx + 3 * inm
  zkw nextx, ndx + 2 * inm
  ndx = ndx + 1
  if ndx < inm - 1 goto loop1
  // mass" on the right - ground
  kx = zkr(ndx)
  prevx = zkr(ndx + inm)
  leftf = zkr(ndx + 3 * inm - 1)
  kf = -leftf + ik * (-kx) + iz * (-(kx - prevx))
  zkw kf, ndx + 3 * inm
  // update variables for next pass
  ndx = 1
loop2:
  kx = zkr(ndx)
  nextx = zkr(ndx + 2 * inm)
  zkw kx, ndx + inm
  zkw nextx, ndx
  zkw 0, ndx + 2 * inm   // this shouldn't be necessary (?)
  zkw 0, ndx + 3 * inm   // ID. (?)
  ndx = ndx + 1
  if ndx < inm - 1 goto loop2
  kout:k = zkr(3)
  aout:a = upsamp(kout)  // i'm afraid this is the best way to do it...
  outall aout
  ndx = 0
endin

instr 2                  // clears the ZAK space
  zkcl 0, 4 * gmaxn      // sorry for the trick !
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 2    0     .01
//ins  strt   dur  k    damping
i 1    0.02   2    0.4  1300
//ins  strt  dur
i 2    2.02  .01
//ins  strt   dur  k    damping
i 1    2.04   2    0.3  1100
//ins  strt  dur
i 2    4.04  .01
//ins  strt   dur  k    damping
i 1    4.06   2    0.5  1800
//ins  strt  dur
i 2    6.06  .01
//ins  strt   dur  k    damping
i 1    6.08   2    0.6  600
//ins  strt  dur
i 2    8.08  .01
//ins  strt   dur  k    damping
i 1    8.1    4    0.2  500
//ins  strt  dur
i 2    12.1  .01
//ins  strt   dur  k    damping
i 1    12.12  8    0.5  300
</CsScore>
</CsoundSynthesizer>
