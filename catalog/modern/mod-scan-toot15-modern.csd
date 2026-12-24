<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot15-modern.csd: Scanned Toot 15: Four Paths through the String
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "128-string")
Tab33@global:i = ftgen(33, 0, 16384, -23, "128-stringcircular")
Tab333@global:i = ftgen(333, 0, 16384, -23, "128x8-cylinder")
Tab3333@global:i = ftgen(3333, 0, 16384, -23, "128x8-torus")
Tab33333@global:i = ftgen(33333, 0, 16384, -23, "128x8-grid")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab77@global:i = ftgen(77, 0, 128, -7, 0, 128, 128)
Tab777@global:i = ftgen(777, 0, 128, -23, "128-spiral-8x16x128x2x1over2")
Tab7777@global:i = ftgen(7777, 0, 128, -5, 1, 128, 128)

instr 1
  a0:a = a(0)
  // icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu 1, 0.01, 6, 2, p5, 4, 5, 2, 0.01, 0.4, -0.1, 0.1, 0.5, 0, 0, a0, 0, 0
  a1:a = scans(30000, 220, p4, 0)
  a1 = dcblock(a1)
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Spring matrix
// Centering force
// Damping
// Initial velocity
// Trajectory

i 1 0 4 77   3
i 1 + . 777  3
i 1 . . 7777 3
i 1 . . 77   33
i 1 . . 777  33
i 1 . . 7777 33
i 1 . . 77   333
i 1 . . 777  333
i 1 . . 7777 333
e
</CsScore>
</CsoundSynthesizer>
