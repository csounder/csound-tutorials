<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3305-modern.csd: Score 4: Six Notes, Pythagorean
// Brian Evans. From The Csound Book, CD-ROM chapter 33. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Pitches@global:i = ftgen(1, 0, 32, -2, 98.0, 110.75, 124.03, 147.0, 165.38, 186.05, 196.0, 220.5, 248.06, 294.0, 330.75, 372.1, 392.0, 441.0, 496.13, 588.0, 661.50, 744.19, 784.0, 882.0, 992.25, 1176.0, 1323.0, 1488.38)  // THE PITCHES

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
  sig:a = pluck(ampdb(p4 - 90) * env, ipitch, ipitch, 0, 1)
  outch 1, sig * (1 - p6), 2, sig * p6
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  xmid   ypoint  size  max  points  pitches  time  db  pan
i 1    0     1    .3515  .42073  .001  255  480     24       .125  75  .1
i 1    0     1    .3515  .42057  .001  255  480     24       .125  75  .37
i 1    0     1    .3515  .42023  .001  255  480     24       .125  75  .63
i 1    0     1    .3515  .42007  .001  255  480     24       .125  75  .9
f0 72
</CsScore>
</CsoundSynthesizer>
