<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot18-modern.csd: Scanned Toot 18: A Drum Loop in a Torus
// Richard Boulanger, after Paris Smaragdis. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab14@global:i = ftgen(14, 0, 128, -7, 2, 64, 0, 64, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)
Tab77@global:i = ftgen(77, 0, 128, -23, "spiral-8x16x128x2x1over2")
Tab777@global:i = ftgen(777, 0, 128, -23, "128x8-torusX")
Tab3@global:i = ftgen(3, 0, 128, -23, "128-stringX")
Tab33@global:i = ftgen(33, 0, 128, -23, "128-stringcircularX")
Tab333@global:i = ftgen(333, 0, 128, -23, "128-left_rightX")
Tab3333@global:i = ftgen(3333, 0, 128, -23, "128x8-torusX")
Tab33333@global:i = ftgen(33333, 0, 128, -23, "128x8-cylinderX")
Tab333333@global:i = ftgen(333333, 0, 128, -23, "128x8-gridX")
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)
Tab101@global:i = ftgen(101, 0, 1024, -7, -2, 128, -2, 128, -2, 128, -2, 128, -5, 128, -5, 128, -4, 128, -4, 128, -2)
Tab200@global:i = ftgen(200, 0, 1024, 7, 1, 128, 0, 128, 0, 127, 0, 1, 1, 128, 0, 128, 0, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1)
Tab201@global:i = ftgen(201, 0, 1024, 7, 0, 127, 0, 1, 1, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1, 127, 0, 1, 1)
Tab202@global:i = ftgen(202, 0, 1024, 7, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1)
Tab203@global:i = ftgen(203, 0, 1024, 7, 1, 1024, 0)

// xscanu     icondfn, scnrat, ivelf, imasf, ispgmtrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
// asig         xscans   kamp, kfreq, itrj, iid[, iorder] CHECK ORDER 1=lin, 2=quadratic, 3=cubic, 4=quartic (default)
// kpos, kvel   xscanmap   id, kpamp, kvamp[, kwhich]

// Plain scanned syntnesis
instr 1
  a0:a = a(0)
  // icondfn, scnrat,  ivelf, imasf, ispgmtrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  xscanu 1, 0.01, 6, 2, "128x8-gridX", 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 0, 0
  // scans      kamp,   kfreq, itrj, iid
  a1:a = xscans(30000, cpspch(p4), 333, 0, p6)  // note left right trajectory (f333) is clean!
  a1 = dcblock(a1)
  outs a1 / 273067, a1 / 273067                 // Note Also that I am using quadratic interpolation on these.
endin

// Scan synthesis with audio injection and dual scan paths
instr 2
  a0:a = diskin2:a("samp_120_BT_Fast_Satellite.wav", 1, 0, 1)
  a0 = a0 * 32768

  // a0,aa        ins
  a0 = a0 / 30000
  xscanu 1, 0.01, 6, 2, "128x8-torusX", 14, 5, 2, 0.01, 0.05, -0.05, 0.1, 0.5, 0, 0, a0, 0, 0
  a1:a = xscans(1000, cpspch(5.00), 333, 0, 2)  // ; note left right trajectory (f333) is clean!
  a2:a = xscans(1000, cpspch(6.00), 77, 0, 2)
  a1 = dcblock(a1)
  a2 = dcblock(a2)
  outs a1 / 273067, a2 / 273067
endin
</CsInstruments>
<CsScore>
// Initial condition
// f1 0 16 7 0 8 1 8 0

// Masses

// Centering force

// Damping

// Initial velocity

// Trajectories

// Spring matrices

// Sine

// Pitch tables
f 100 0 1024 -7 +3 128 +3 128 -2 128 -2 128 +0 128 +0 128 -4 128 -4 128 +3
f 102 0 1024 -7 +3 128 +3 128 +2 128 +2 128 +0 128 +0 128 +0 128 +0 128 +3
f 103 0 1024 -7 +7 128 +7 128 +5 128 +5 128 +3 128 +3 128 +3 128 +3 128 +7

// Amplitude tables
// f204 0 1024 7 1 512 0 511 0 1 1

// Note list
i 1 0 10 6.00 1 2
s
i 2 0 10
s
e
</CsScore>
</CsoundSynthesizer>
