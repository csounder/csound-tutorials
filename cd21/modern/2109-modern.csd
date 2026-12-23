<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 2109-modern.csd: A Surface of Waveshaping Tables
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8193, 10, 1)  // sine wave from -1 to 1, for the index
Unisine@global:i = ftgen(2, 0, 8193, 19, 1, 1, 0, 1)  // sine wave from 0 to 1, for the table number

gsize@global:i = 256             // number and size of the tables
gfn0@global:i = 301              // the first table of the surface
instr 1                          // surface generator
  // generate tables to control the strength of partials generated
  // strength for partial 1
  tab3:i = ftgen(3, 0, gsize, 7, 1, gsize / 2, 1, gsize / 4, 0, gsize / 4, 0)
  // strength for partials 3, 5 & 7
  tab4:i = ftgen(4, 0, gsize, 7, 0, gsize / 4, 0, gsize / 4, 1, gsize / 4, 0, gsize / 4, 0)
  // strength for partials 2, 4 & 6
  tab5:i = ftgen(5, 0, gsize, 7, 0, gsize / 2, 0, gsize / 4, 1, gsize / 4, 1)
  row:i = 0
  while row < gsize do     // one table for each row
    ip1:i = tablei:i(row, tab3)
    ip2:i = tablei:i(row, tab4)
    ip3:i = tablei:i(row, tab5)
    fno:i = ftgen(gfn0 + row, 0, gsize + 1, 13, 1, 1, 0, ip1, ip2, ip3, ip2, ip3, ip2, ip3)
    row = row + 1
  od
endin

instr 2                          // orbit and waveform generator
  note:i = p4
  amp:i = 0.5
  // set an ascending ellipse to index the surface
  kx:k = oscili:k(0.5, note, 1)  // sine
  ycosine:k = oscili:k(0.05, note, 2, 1 / 4) // cosine
  yline:k = line:k(0.1, p3, 0.9)
  ky:k = ycosine + yline
  // map the orbit through the surface
  // table indexes
  fndown:k = int(ky * gsize) + gfn0
  fnup:k = int(1 + ky * gsize) + gfn0
  ndx:k = kx                     // normalized 0 to 1
  // table read
  zdown:a = tableikt:a(ndx, fndown, 1, 0.5, 1)
  zup:a = tableikt:a(ndx, fnup, 1, 0.5, 1)
  // linear interpolation
  ay:a = upsamp(frac(ky * gsize))
  az:a = (1 - ay) * zdown + ay * zup
  // final output & endin
  outall amp * az
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     .01
//ins  strt  dur  freq
i 2    .1    5    100
i 2    5.1   5    200
i 2    10.1  5    400
</CsScore>
</CsoundSynthesizer>
