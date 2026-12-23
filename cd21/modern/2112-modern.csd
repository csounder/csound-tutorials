<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 2112-modern.csd: A Granular Texture
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8193, 10, 1)  // sine wave from -1 to 1, for the index
Unisine@global:i = ftgen(2, 0, 8193, 19, 1, 1, 0, 1)  // sine wave from 0 to 1, for the table number

gsize@global:i = 256                              // number and size of the tables
gfn0@global:i = 301                               // the first table of the surface
instr 1                          // surface generator
  tab3:i = ftgen(3, 0, gsize, 5, 0.1, gsize, 1)
  row:i = 0
  while row < gsize do     // one table for each row
    ip1:i = tablei:i(row, tab3)
    raw:i = ftgen(6, 0, gsize + 1, 21, 10, 1, ip1)  // random values, weibull distribution
    fno:i = ftgen(gfn0 + row, 0, gsize + 1, 18, 6, 1, 0, gsize - 1) // the same, scaled to 1
    row = row + 1
  od
endin

instr 2                                           // orbit and waveform generator
  note:i = cpspch(p4)
  iamp:i = 0.5
  // set an ascending orbit to index the surface
  amp1:k = expseg:k(0.5, 0.5, 0.000001)
  amp2:k = randi:k(0.3, 0.4, p5)
  kamp:k = amp1 + amp2 + 0.3
  radius:k = expon:k(0.4, p3, 0.3)
  kx:k = oscili:k(radius + 0.1 * amp2, note, 1)   // sine
  ky:k = expseg:k(0.99, 0.2, 0.3, p3 - 0.2, 0.01)
  // map the orbit through the surface
  // table indexes
  fndown:k = int(ky * gsize) + gfn0
  fnup:k = int(1 + ky * gsize) + gfn0
  ndx:k = kx                                      // normalized 0 to 1
  // table read
  zdown:a = tableikt:a(ndx, fndown, 1, 0.5)
  zup:a = tableikt:a(ndx, fnup, 1, 0.5)
  // linear interpolation
  ay:a = upsamp(frac(ky * gsize))
  az:a = (1 - ay) * zdown + ay * zup
  az = tone(az, 500)
  // final output & endin
  outall iamp * az * kamp * 3
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     .01
//ins  strt   dur    pch   seed
i 2    0.1    1.667  5.00  0.24
i 2    1.433  1.667  5.00  0.43
i 2    1.767  1.667  5.00  0.23
i 2    2.767  1.667  5.00  0.96
i 2    3.767  1.667  5.00  0.01
i 2    4.1    1.667  5.00  0.27
i 2    4.767  1.667  5.00  0.72
i 2    6.1    10     5.00  0.54
i 2    6.14   10     5.00  0.73
</CsScore>
</CsoundSynthesizer>
