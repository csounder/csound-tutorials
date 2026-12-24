<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot01-modern.csd: Scanned Toot 1: Heavier Masses
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)  // pluck in the middle
Tab11@global:i = ftgen(11, 0, 128, 7, 0, 30, 0, 2, 1, 2, 0, 30, 0, 30, 0, 2, -1, 2, 0, 30, 0)  // pluck up & down
Tab111@global:i = ftgen(111, 0, 128, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)  // pseudo-pulse pluck
Tab1111@global:i = ftgen(1111, 0, 128, 10, 1)  // sine wave pluck
Tab2@global:i = ftgen(2, 0, 128, -7, 3, 128, 3)  // straight line 100%
Tab22@global:i = ftgen(22, 0, 128, -7, 2.3, 128, 3)  // light to heavy
Tab222@global:i = ftgen(222, 0, 128, -7, 5, 128, 4.1)  // heavy to light
Tab3@global:i = ftgen(3, 0, 16384, -23, "128-stringcircular")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 64, 2, 64, 0)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab8@global:i = ftgen(8, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)

instr 1
  condfn:i = p7
  masf:i = p8
  a0:a = a(0)
  // a0 in
  // a0 =    1 - 2 ./ (exp( a0/32000) + 1)
  // icondfn, scnrat,  ivelf, imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu condfn, 0.005, 6, masf, 3, 4, 5, 2, 0.2, 0.2, 0.05, 0.1, 0.5, 0.5, 0, a0, 1, 1
  // scans      kamp,       kfreq, itrj, iid
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 1)
  a1 = dcblock(a1)
  outall a1 / 273067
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
// INITIAL MASS STUDY
i 1 0 3 70 7.00 1 11   2
i 1 + . 70 7.07 1 11   22
i 1 + 5 70 8.00 1 11   222
i 1 + 3 70 7.00 1 111  2
i 1 + . 70 7.07 1 111  22
i 1 + 5 70 8.00 1 111  222
i 1 + 3 70 7.00 1 1111 2
i 1 + . 70 7.07 1 1111 22
i 1 + 7 70 8.00 1 1111 222
e
</CsScore>
</CsoundSynthesizer>
