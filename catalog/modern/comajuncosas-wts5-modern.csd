<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-wts5-modern.csd: Wave Terrain, Spiral
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // a sine wave from -1 to 1 for table index
Tab2@global:i = ftgen(2, 0, 8193, 19, 1, 1, 0, 1)  // a sine wave from 0 to 1 for table number

instr 1                                    // surface generator
  p3 = 0.1
  gsize@global:i = 256                     // number and size of the tables
  gfn0@global:i = 301
  row:k init 0

  // FILL isize TABLES OF SIZE isize TO CREATE THE SURFACE
loop:
  ftnum:i = gfn0 + i(row)
  afno:i = ftgen(ftnum, 0, gsize + 1, 9, 1, 1, 90) // x=cos()

  row = row + 1
  if row >= gsize + 2 goto end
  reinit loop

end:
endin

instr 2                                    // orbit & waveform generator

  note:i = p4
  amp:i = 0.61

  // SET A SPIRAL OF kradius TO INDEX THE SURFACE

  radius:k = linseg:k(0.05, p3 / 2, 0.5, p3 / 2, 0.05)
  kx:k = oscili:k(radius, note, 1)         // sine
  ky:k = oscili:k(radius, note, 2, 1 / 4)  // cosine

  // map the orbit through the surface
  // table indexes

  fndown:k = int(ky * gsize) + gfn0
  fnup:k = int(1 + ky * gsize) + gfn0
  ndx:k = kx                               // normalized 0 to 1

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
i 2 0 3 100
i 2 3 3 200
i 2 6 6 400
</CsScore>
</CsoundSynthesizer>
