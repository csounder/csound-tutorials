<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3306-modern.csd: Create a Score
// Brian Evans. From The Csound Book, CD-ROM chapter 33. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
CMajor@global:i = ftgen(1, 0, 32, -2, 6.00, 6.02, 6.04, 6.05, 6.07, 6.09, 6.11, 7.00, 7.02, 7.04, 7.05, 7.07, 7.09, 7.11, 8.00, 8.02, 8.04, 8.05, 8.07, 8.09, 8.11, 9.00, 9.02, 9.04, 9.05, 9.07, 9.09, 9.11)  // FOUR OCTAVES OF C MAJOR

instr 1           // one line through the mandelbrot set
  xmid:i = p4     // the middle of the line
  ypoint:i = p5
  size:i = p6     // its length
  imax:i = p7     // maximum iteration
  res:i = p8      // number of points
  ipcount:i = p9  // pitches in the table
  time:i = p10    // seconds for each point
  previous:i = 1000
  istart:i = 0
  icount:i = 0
  while icount < res do
  ireal:i = xmid - 0.5 * size + icount * size / res
  ix:i = 0
  iy:i = 0
  in:i = 0
  // z = z^2 + lambda, until z escapes
  while (in < imax) && (ix * ix + iy * iy < 4) do
  xnew:i = ix * ix - iy * iy + ireal
  iy = 2 * ix * iy + ypoint
  ix = xnew
  if ix * ix + iy * iy < 4 then
  in = in + 1
  endif
  od
  // a new note only when the number changes
  if in != previous then
  prints "i 2 %7.3f 12 %g %d\n", istart, p11, in % ipcount
  event_i "i", 2, istart, 12, p11, in % ipcount, p12
  previous = in
  endif
  istart = istart + time
  icount = icount + 1
  od
endin

instr 2           // one plucked string
  ipitch:i = table:i(p5, 1) // pitch from the table
  env:k = expseg:k(1, 1, 1, 11.5, 0.0001)
  sig:a = pluck(ampdb(p4 - 90) * env, cpspch(ipitch), cpspch(ipitch), 0, 1)
  outch 1, sig * (1 - p6), 2, sig * p6
endin
</CsInstruments>
<CsScore>
// ACROSS THE WHOLE SET
//ins  strt  dur  xmid    ypoint  size   max  points  pitches  time  db  pan
i 1    0     1    -.5     .3      3      255  100     28       .15   81  .5
i 1    0     1    -.5     -.65    3      255  50      28       .3    81  .2

// A SMALL REGION, NEAR THE VALLEY BETWEEN THE TWO LARGEST PARTS
//ins  strt  dur  xmid    ypoint  size   max  points  pitches  time  db  pan
i 1    22    1    -.7453  .1127   .0065  255  100     28       .15   81  .5
i 1    22    1    -.7453  .1131   .0065  255  50      28       .3    81  .8
f0 50
</CsScore>
</CsoundSynthesizer>
