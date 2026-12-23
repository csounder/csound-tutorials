<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 2101-modern.csd: An Inclined Plane
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Unisine@global:i = ftgen(1, 0, 8193, 19, 1, 1, 0, 1)  // sine wave from 0 to 1

gsize@global:i = 256                    // number and size of the tables
gfn0@global:i = 301                     // the first table of the surface
instr 1                          // surface generator
  row:i = 0
  while row < gsize + 2 do     // one table for each row
    fno:i = ftgen(gfn0 + row, 0, gsize, 3, 0, 1, 0, 1) // Y=X
    row = row + 1
  od
endin

instr 2                                 // orbit and waveform generator
  note:i = p4
  amp:i = 0.5
  // set a circular orbit to index the surface
  kx:k = oscili:k(0.5, note, 1)         // sine
  ky:k = oscili:k(0.5, note, 1, 1 / 4)  // cosine
  // notice the orbit is centered at (.5,.5)
  // also, the final amplitude must be multiplied by 2
  // map the orbit through the surface
  // table indexes
  kfn:k = int(ky * gsize) + gfn0
  ndx:k = int(kx * gsize)
  // table read
  az:a = tablera(kfn, ndx, 0)
  // final output & endin
  outall 2 * amp * az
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
