<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 2113-modern.csd: From Brass to Clarinet
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 8193, 10, 1)  // sine wave from -1 to 1, for the index
Unisine@global:i = ftgen(2, 0, 8193, 19, 1, 1, 0, 1)  // sine wave from 0 to 1, for the table number

gsize@global:i = 256                                      // number and size of the tables
gfn0@global:i = 301                                       // the first table of the surface
instr 1                          // surface generator
  // generate tables to control the strength of partials generated
  // strength for brass partials (all)
  tab4:i = ftgen(4, 0, gsize, 9, 0.25, 1, 90)
  // strength for clarinet partials (1, 3, 5, 7)
  tab3:i = ftgen(3, 0, gsize, 9, 0.25, 1, 0)
  row:i = 0
  while row < gsize do     // one table for each row
    ip1:i = tablei:i(row, tab3)
    ip2:i = tablei:i(row, tab4)
    fno:i = ftgen(gfn0 + row, 0, gsize + 1, 13, 1, 1, 0, 0.6 * ip1 + ip2, -0.7 * ip1, -0.8 * ip1 - 0.7 * ip2, ip1, 0.8 * ip1 + 0.4 * ip2, -0.6 * ip1, -0.4 * ip1 - 0.1 * ip2)
    row = row + 1
  od
endin

instr 2                                                   // orbit and waveform generator
  note:i = cpspch(p4)
  iamp:i = 0.2
  // set an ascending orbit to index the surface
  portamento:k = linseg:k(-1, 0.1, 0.1, 0.1, 0, p3 - 0.2, 0) // add some portamento to the attack
  vibamp:k = oscil1i(0, 0.05, p3, 3)                      // add vibrato to the clarinet
  vib:k = oscili:k(vibamp, 5, 1)
  kamp:k = linseg:k(0, 0.03, 1, p3 - 1.3, 0.8, 1, 0.5, 0.2, 0)
  kx:k = oscili:k(0.5 * kamp * (1 + vib), note * (1 + 0.05 * portamento + 0.02 * vibamp), 1) // sine
  ky:k = expon:k(0.99, p3, 0.01)
  // map the orbit through the surface
  // table indexes
  fndown:k = int(ky * gsize) + gfn0
  fnup:k = int(1 + ky * gsize) + gfn0
  ndx:k = kx                                              // normalized 0 to 1
  // table read
  zdown:a = tableikt:a(ndx, fndown, 1, 0.5, 1)
  zup:a = tableikt:a(ndx, fnup, 1, 0.5, 1)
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
//ins  strt  dur   pch
i 2    0.1   3     7.00
i 2    3.1   0.5   7.03
i 2    3.6   0.5   7.07
i 2    4.1   1     7.11
i 2    5.1   0.25  7.08
i 2    5.1   0.25  7.11
i 2    5.6   3.5   8.00
i 2    0.1   3     7.07
i 2    3.1   0.5   7.11
i 2    3.6   0.5   8.00
i 2    4.1   1.25  8.03
i 2    5.35  3.75  8.07
i 2    5.6   3.5   8.04
</CsScore>
</CsoundSynthesizer>
