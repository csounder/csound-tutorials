<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-pm8-modern.csd: Struck String of 98 Masses
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1025, 7, -1, 1024, 1)  // for a linear mass distribution
Tab2@global:i = ftgen(2, 0, 256, 11, 50)  // initial pulse to excite the string

// pm5.orc

gmaxn@global:i = 20         // the maximum number of discrete masses you´ll use
// ALLOCATE SOME zak SPACE
zakinit 1, 4 * gmaxn        // we should need a 4-dimensional array here
// (actual, previous and next positions, and actual forces)

// """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
// strange strucked string. 20 masses! (be patient)
instr 1                     // AS pm5 WITH A HAMMER ACTION LINK (THE LAST ONE)
  setksmps 1
  // coded by Josep M Comajuncosas / Barcelona - jan.´98
  // gelida@intercom.es
  // variables to play with : inm (<=gimaxn), k (0 to 1), z
  // """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
  inm:i = 20                // 98 effective masses (both grounds act like infinite masses)
  ndx:k init 1

  // set k and z
  ik:i = p4
  iz:i = p5

  // normalize (don't touch this!)
  ik = ik / (sr * sr)
  iz = iz / (1000000000 * sr)

  maxx:i = 1.34
  maxm:i = 40
  mhammer:i = 20

  skip:k init 0
  if skip == 1 kgoto noinitveloc

  // initialize positions with a waveform (f2)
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

  // "mass" on the left - ground

  rightx:k = zkr(ndx + 1)
  prevrightx:k = zkr(ndx + inm + 1)
  kf:k = ik * (rightx) + iz * ((rightx - prevrightx))
  zkw kf, ndx + 3 * inm
  ndx = ndx + 1

  // central masses
loop1:

  // initialize masses (f1)
  km:k = tablei:k(ndx / inm, 1, 1)
  km = maxm * (km + 1) / 2  // for a table in (-1,1) - masses must be > 0!
  // km       =         imaxm*km                 ; FOR A TABLE IN (0,1)
  km = km / 1000000000      // don´t touch!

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
  // km       =         imaxm*km                 ; FOR A TABLE IN (0,1)
  km = km / 1000000000      // don´t touch!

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
  zkw 0, ndx + 2 * inm      // this should´t be necessary (?)
  zkw 0, ndx + 3 * inm      // ID. (?)

  ndx = ndx + 1
  if ndx < inm - 1 goto loop2

  kout:k = zkr(int(inm / 2))
  aout:a = upsamp(kout)
  outall aout

  ndx = 0
endin

instr 2
  setksmps 1
  zkcl 0, 4 * gmaxn         // sorry for the trick !
endin

// i fer turnon 2,0 i a 2 zkcl -> turnoff?
// o bé zkcl turnon 2,p3 turnoff tot a instr 1, amb gip4 gip5
</CsInstruments>
<CsScore>
// f1 0 256 7 -1 1024 21 1; random values...

//          k  damping
// for lower damping values the instruments gets crazy (?)
i 2 0   .01
i 1 .02 2   .4 1000
s
i 2 0   .01
i 1 .02 2   .3 300
s
i 2 0   .01
i 1 .02 15  .5 100
s
i 2 0   .01
i 1 .02 10  .6 200
e
</CsScore>
</CsoundSynthesizer>
