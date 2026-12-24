<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot00-modern.csd: Scanned Toot 0: Four Ways to Pluck
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)  // pluck in center
Tab11@global:i = ftgen(11, 0, 128, 7, 0, 30, 0, 2, 1, 2, 0, 30, 0, 30, 0, 2, -1, 2, 0, 30, 0)  // pluck up and down on both sides
Tab111@global:i = ftgen(111, 0, 128, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)  // pulse-wave
Tab1111@global:i = ftgen(1111, 0, 128, 10, 1)  // sinewave
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "128-stringcircular")
Tab4@global:i = ftgen(4, 0, 128, -7, 10, 64, 1, 64, 40)
Tab5@global:i = ftgen(5, 0, 128, -7, .01, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab8@global:i = ftgen(8, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)

instr 1
  condfn:i = p7
  spgmtrxf:i = p8
  a0:a = a(0)
  // icondfn,scnrat,  ivelf, imasf, ispgmtrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu condfn, 0.015, 6, 2, 3, 4, 5, 2, 0.2, 0.15, -0.05, 0.1, 0.5, 0.5, 0, a0, 0, 1
  // scans      kamp,      kfreq, itrj, iid
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 1, 3)
  a1 = dcblock(a1)
  outall a1 / 65536
endin
</CsInstruments>
<CsScore>
// Initial Condition/State
// Initial Masses
// Spring matrix
// Centering force
// Damping
// Initial velocity
// Trajectory
// Pluck
// Sine wave
// initial conditions
i 1 0 2  90 7.00 1 1    2
i 1 + .  90 7.07 1 1    2
i 1 + 5  90 8.00 1 1    2
i 1 + 2  90 7.00 1 11   2
i 1 + .  90 7.07 1 11   2
i 1 + 5  90 8.00 1 11   2
i 1 + 2  90 7.00 1 111  2
i 1 + .  90 7.07 1 111  2
i 1 + 5  90 8.00 1 111  2
i 1 + 2  90 7.00 1 1111 2
i 1 + .  90 7.07 1 1111 2
i 1 + 12 90 8.00 1 1111 2
e
</CsScore>
</CsoundSynthesizer>
