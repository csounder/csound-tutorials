<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3307-modern.csd: Three Lines: Pitch, Dynamics, Timbre
// Brian Evans. From The Csound Book, CD-ROM chapter 33. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Pitches@global:i = ftgen(1, 0, 32, -2, 6.07, 6.09, 6.11, 7.00, 7.02, 7.04, 7.06, 7.07, 7.09, 7.11, 8.00, 8.02, 8.04, 8.06, 8.07, 8.09, 8.11, 9.00, 9.02, 9.04, 9.06, 10.07, 10.09, 10.11, 11.00, 11.02, 11.04, 11.06)  // FOUR OCTAVES OF G MAJOR
LineA@global:i   = ftgen(2, 0, 512, -2, 0)  // THREE EMPTY TABLES FOR THE LINES
LineB@global:i   = ftgen(3, 0, 512, -2, 0)
LineC@global:i   = ftgen(4, 0, 512, -2, 0)
Sine@global:i    = ftgen(5, 0, 8192, 10, 1)  // SINE

instr 1                       // calculate a line, and keep it in a table
  icount:i = 0
  while icount < p7 do
  ireal:i = p4 - 0.5 * p6 + icount * p6 / p7
  ix:i = 0
  iy:i = 0
  in:i = 0
  while (in < 255) && (ix * ix + iy * iy < 4) do
  xnew:i = ix * ix - iy * iy + ireal
  iy = 2 * ix * iy + p5
  ix = xnew
  if ix * ix + iy * iy < 4 then
  in = in + 1
  endif
  od
  tablew in, icount, p8
  icount = icount + 1
  od
endin

instr 2                       // play three lines as notes
  icount:i = 0
  previous:i = 1000
  while icount < p4 do
  in table     icount, 2      // the first line: pitch
  dyn:i = table:i(icount, 3)  // the second: dynamics, 18 steps of 1.5 db
  ndx:i = table:i(icount, 4)  // the third: FM index, 0 to 7
  if in != previous then
  event_i "i", 3, icount * p5, 3, p6 - (dyn % 18) * 1.5, in % 28, (ndx % 15) * 0.5, icount / p4
  previous = in
  endif
  icount = icount + 1
  od
endin

instr 3                       // frequency modulation
  ipitch:i = table:i(p5, 1)
  env:k = expseg:k(0.001, 0.01, 1, p3 - 0.01, 0.001)
  indx:k = expseg:k(p6 + 0.01, p3, 0.01)
  sig:a = foscili(ampdb(p4 - 90) * env, cpspch(ipitch + 1), 1, 1.4, indx, 5)
  outch 1, sig * sqrt(1 - p7), 2, sig * sqrt(p7)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  xmid   ypoint  size  points  table
i 1    0     .1   .3515  .42057  .001  360     2
i 1    0     .1   .3515  .42073  .001  360     3
i 1    0     .1   .3515  .42023  .001  360     4
//ins  strt  dur  points  time  db
i 2    .1    1    360     .1    79
f0 40
</CsScore>
</CsoundSynthesizer>
