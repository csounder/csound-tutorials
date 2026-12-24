<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-wts9-modern.csd: Wave Terrain, Partials on a Hill
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // a sine wave from -1 to 1 for table index
Tab2@global:i = ftgen(2, 0, 8193, 19, 1, 1, 0, 1)  // a sine wave from 0 to 1 for table number

instr 1                                       // surface generator
  p3 = 0.1
  gsize@global:i = 256                        // number and size of the tables
  gfn0@global:i = 301
  krow:k init 0

  // FILL isize TABLES OF SIZE isize TO CREATE THE SURFACE

  // generate tables to control the strenght of partials generated
  // strength for partial 1
  afno:i = ftgen(3, 0, gsize, 7, 1, gsize / 2, 1, gsize / 4, 0, gsize / 4, 0)

  // strength for partials 3, 5 & 7
  afno = ftgen(4, 0, gsize, 7, 0, gsize / 4, 0, gsize / 4, 1, gsize / 4, 0, gsize / 4, 0)

  // strength for partials 2, 4 & 6
  afno = ftgen(5, 0, gsize, 7, 0, gsize / 2, 0, gsize / 4, 1, gsize / 4, 1)

loop:
  irow:i = i(krow)
  ip1:i = tablei:i(irow, 3)
  ip2:i = tablei:i(irow, 4)
  ip3:i = tablei:i(irow, 5)

  ftnum:i = gfn0 + i(krow)
  afno = ftgen(ftnum, 0, gsize + 1, 13, 1, 1, 0, ip1, ip2, ip3, ip2, ip3, ip2, ip3)

  krow = krow + 1
  if krow >= gsize goto end
  reinit loop

end:
endin

instr 2                                       // orbit & waveform generator

  note:i = p4
  amp:i = 0.61

  // set an ascending ellipse to index the surface

  kx:k = oscili:k(0.5, note, 1)               // sine
  ycosine:k = oscili:k(0.05, note, 2, 1 / 4)  // cosine
  yline:k = line:k(0.1, p3, 0.9)
  ky:k = ycosine + yline

  // map the orbit through the surface
  // table indexes

  fndown:k = int(ky * gsize) + gfn0
  fnup:k = int(1 + ky * gsize) + gfn0
  ndx:k = kx                                  // normalized 0 to 1

  igoto end

  // table     read

  zdown:a = tableikt:a(ndx, fndown, 1, 0.5, 1)
  zup:a = tableikt:a(ndx, fnup, 1, 0.5, 1)

  // linear interpolation

  ay:a = upsamp(frac(ky * gsize))

  az:a = (1 - ay) * zdown + ay * zup

  // final output & endin
  outall amp * az

end:
endin
</CsInstruments>
<CsScore>
i 1 0 1
s
i 2 0  6 100
i 2 6  6 200
i 2 12 6 400
</CsScore>
</CsoundSynthesizer>
