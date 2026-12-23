<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 2103-modern.csd: A Sinusoidal Surface
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Unisine@global:i = ftgen(1, 0, 8193, 19, 1, 1, 0, 1)  // sine wave from 0 to 1

gsize@global:i = 256                       // number and size of the tables
gfn0@global:i = 301                        // the first table of the surface
instr 1                          // surface generator
  row:i = 0
  while row < gsize + 2 do     // one table for each row
    fno:i = ftgen(gfn0 + row, 0, gsize, 9, 1, 1, 90) // x=cos()
    row = row + 1
  od
endin

instr 2                                    // orbit and waveform generator
  note:i = p4
  amp:i = 0.5
  // set a spiral of kradius to index the surface
  radius:k = linseg:k(0.05, p3 / 2, 0.45, p3 / 2, 0.05)
  kx:k = oscili:k(radius, note, 1)         // sine
  ky:k = oscili:k(radius, note, 1, 1 / 4)  // cosine
  // notice that the spiral is centered at (.5,.5)
  // because FN1 goes from 0 to 1
  // map the orbit through the surface
  // table indexes
  fnup:k = int(1 + ky * gsize) + gfn0
  fndown:k = int(ky * gsize) + gfn0
  ndxleft:k = int(kx * gsize)
  ndxright:k = int(1 + kx * gsize)
  // table read
  zuplf:a = tablera(fnup, ndxleft, 0)
  zdownlf:a = tablera(fndown, ndxleft, 0)
  zuprg:a = tablera(fnup, ndxright, 0)
  zdownrg:a = tablera(fndown, ndxright, 0)
  // 2d linear interpolation
  ax:a = upsamp(frac(kx * gsize))
  ay:a = upsamp(frac(ky * gsize))
  az:a = (1 - ax) * ay * zuplf + (1 - ax) * (1 - ay) * zdownlf + ax * ay * zuprg + ax * (1 - ay) * zdownrg
  // final output & endin
  outall amp * az
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     .01
//ins  strt  dur  freq
i 2    .1    2    100
i 2    2.1   2    200
i 2    4.1   4    400
</CsScore>
</CsoundSynthesizer>
