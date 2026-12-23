<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 2111-modern.csd: A Dense Drone
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8193, 10, 1)  // sine wave from -1 to 1, for the index
Unisine@global:i = ftgen(2, 0, 8193, 19, 1, 1, 0, 1)  // sine wave from 0 to 1, for the table number

gsize@global:i = 256                        // number and size of the tables
gfn0@global:i = 301                         // the first table of the surface
instr 1                          // surface generator
  tab3:i = ftgen(3, 0, gsize + 1, 9, 1, 1, 270)
  row:i = 0
  while row < gsize + 2 do     // one table for each row
    mult:i = tablei:i(row, tab3)
    fno:i = ftgen(gfn0 + row, 0, gsize + 1, 11, 30, 1, mult * 1.15)
    row = row + 1
  od
endin

instr 2                                     // orbit and waveform generator
  note:i = cpspch(p4)
  iamp:i = 0.3
  xcenter:i = p5
  ycenter:i = p6
  // set a spiral of kradius and center (p5,p6) to index the surface
  kamp:k = linen:k(1, p3 / 3, p3, p3 / 3)
  radius:k = oscil:k(0.3, 0.2, 2)
  kx:k = oscili:k(radius, note * 0.999, 1)  // sine
  ky:k = oscili:k(radius, note * 1.001, 2, 1 / 4) // cosine
  ky = ky + (1 - 2 * radius) / 2 + (ycenter - 0.5)
  // map the orbit through the surface
  // table indexes
  fndown:k = int(ky * gsize) + gfn0
  fnup:k = int(1 + ky * gsize) + gfn0
  ndx:k = kx                                // normalized 0 to 1
  // table read
  zdown:a = tableikt:a(ndx, fndown, 1, xcenter, 1)
  zup:a = tableikt:a(ndx, fnup, 1, xcenter, 1)
  // linear interpolation
  ay:a = upsamp(frac(ky * gsize))
  az:a = (1 - ay) * zdown + ay * zup
  // final output & endin
  outall iamp * az * kamp
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     .01
//ins  strt  dur  pch   xcenter  ycenter
i 2    .1    2    5.07  .5       .5
i 2    2.1   4    6.01  .5       .5

// THE SAME SURFACE WITH SIX DIFFERENT ORBITS
//ins  strt  dur  pch   xcenter  ycenter
i 2    6.5   18   6.00  0.5      0.5
i 2    8     18   5.00  0.45     0.48
i 2    8.9   18   6.00  0.63     0.6
i 2    9.8   18   5.00  0.21     0.59
i 2    11.3  18   6.00  0.12     0.64
i 2    11.5  18   6.00  0.94     0.4
</CsScore>
</CsoundSynthesizer>
