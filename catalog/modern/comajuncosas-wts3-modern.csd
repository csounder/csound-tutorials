<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-wts3-modern.csd: Wave Terrain with ftgen
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 19, 1, 1, 0, 1)  // a sine wave from 0 to 1

instr 1                                         // surface generator
  p3 = 0.1
  gsize@global:i = 256                          // number and size of the tables
  gfn0@global:i = 301
  row:k init 0

  // FILL isize TABLES OF SIZE isize TO CREATE THE SURFACE
loop:
  ftnum:i = gfn0 + i(row)
  afno:i = ftgen(ftnum, 0, gsize, 9, 1, 1, 90)  // x = cos()

  row = row + 1
  if row >= gsize + 2 goto end
  reinit loop

end:
endin

instr 2                                         // orbit & waveform generator

  note:i = p4
  amp:i = 0.61

  // set a spiral of kradius to index the surface

  radius:k = linseg:k(0.05, p3 / 2, 0.45, p3 / 2, 0.05)
  kx:k = oscili:k(radius, note, 1)              // sine
  ky:k = oscili:k(radius, note, 1, 1 / 4)       // cosine

  // notice that the spiral is centered at (.5,.5)
  // BECAUSE fn1 GOES FROM 0 TO 1
  // map the orbit through the surface
  // table indexes

  fnup:k = int(1 + ky * gsize) + gfn0
  fndown:k = int(ky * gsize) + gfn0
  ndxleft:k = int(kx * gsize)
  ndxright:k = int(1 + kx * gsize)

  // igoto     end                      ; MAYBE YOU´LL NEED IT IN 3.46 ...

  // table     read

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

end:
endin
</CsInstruments>
<CsScore>
i 1 0 1
s
i 2 0 3 100
i 2 3 3 200
i 2 6 6 400
</CsScore>
</CsoundSynthesizer>
