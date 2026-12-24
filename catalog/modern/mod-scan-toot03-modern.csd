<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot03-modern.csd: Scanned Toot 3: Strings, Grids, Cylinders
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab11@global:i = ftgen(11, 0, 128, 7, 0, 30, 0, 2, 1, 2, 0, 30, 0, 30, 0, 2, -1, 2, 0, 30, 0)
Tab111@global:i = ftgen(111, 0, 128, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)
Tab1111@global:i = ftgen(1111, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab22@global:i = ftgen(22, 0, 128, -7, 1, 128, .9)
Tab222@global:i = ftgen(222, 0, 128, -7, 1, 128, .8)
Tab2222@global:i = ftgen(2222, 0, 128, -7, 1, 128, .6)
Tab3@global:i = ftgen(3, 0, 16384, -23, "128-string")
Tab33@global:i = ftgen(33, 0, 16384, -23, "128-stringcircular")
Tab333@global:i = ftgen(333, 0, 16384, -23, "128x8-cylinder")
Tab3333@global:i = ftgen(3333, 0, 16384, -23, "128x8-torus")
Tab33333@global:i = ftgen(33333, 0, 16384, -23, "128x8-grid")
Tab4@global:i = ftgen(4, 0, 128, -7, 1, 64, 0, 64, 1)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)
Tab66@global:i = ftgen(66, 0, 128, -7, 0, 128, .02)
Tab666@global:i = ftgen(666, 0, 128, -7, .02, 128, 0)
Tab6666@global:i = ftgen(6666, 0, 128, -7, .01, 128, .01)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab8@global:i = ftgen(8, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)

instr 1
  disp:i = 1
  condfn:i = p7
  masf:i = p8
  velf:i = p9
  spgmtrxf:i = p10
  a0:a = a(0)
  // icondfn, scnrat,  ivelf, imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, idisp, id
  scanu condfn, 0.05, velf, masf, spgmtrxf, 4, 5, 2, 0.2, 0.2, -0.05, 0.1, 0.5, 0.5, 0, a0, disp, 1
  // scans      kamp,      kfreq, itrj, iid
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 1)
  a1 = dcblock(a1)
  outall a1 / 39010
endin
</CsInstruments>
<CsScore>
// Initial Condition/State
// Initial Masses
// Spring matrix
// Centering force
// f4 0 128 -7 1 128 1
// Damping
// Initial velocity
// Trajectory
// Pluck
// Sine wave
// SPRING MATRIX STUDY
i 1 0 2  90 7.00 1 1    2 6 33
i 1 + .  90 7.07 1 1    2 6 333
i 1 + 5  90 8.00 1 1    2 6 33333
i 1 + 2  90 7.00 1 111  2 6 33
i 1 + .  90 7.07 1 111  2 6 333
i 1 + 5  90 8.00 1 111  2 6 33333
i 1 + 2  90 7.00 1 1111 2 6 33
i 1 + .  90 7.07 1 1111 2 6 333
i 1 + 12 90 8.00 1 1111 2 6 33333
e
</CsScore>
</CsoundSynthesizer>
