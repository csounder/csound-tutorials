<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-xscanu-modern.csd: Scanned Synthesis with a Compact Matrix
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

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
Tab77@global:i = ftgen(77, 0, 128, -23, "128-spiral-8x16x128x2x1over2.traj")
Tab777@global:i = ftgen(777, 0, 128, -23, "128x8-torus.XmatrxT")
Tab3@global:i = ftgen(3, 0, 128, -23, "128-string.XmatrxT")
Tab33@global:i = ftgen(33, 0, 128, -23, "128-stringcircular.XmatrxT")
Tab333@global:i = ftgen(333, 0, 128, -23, "128-left_right.XmatrxT")
Tab3333@global:i = ftgen(3333, 0, 128, -23, "128x8-torus.XmatrxT")
Tab33333@global:i = ftgen(33333, 0, 128, -23, "128x8-cylinder.XmatrxT")
Tab333333@global:i = ftgen(333333, 0, 128, -23, "128x8-grid.XmatrxT")
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)
Tab101@global:i = ftgen(101, 0, 1024, -7, -2, 128, -2, 128, -2, 128, -2, 128, -5, 128, -5, 128, -4, 128, -4, 128, -2)
Tab200@global:i = ftgen(200, 0, 1024, 7, 1, 128, 0, 128, 0, 127, 0, 1, 1, 128, 0, 128, 0, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1)
Tab201@global:i = ftgen(201, 0, 1024, 7, 0, 127, 0, 1, 1, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1, 127, 0, 1, 1)
Tab202@global:i = ftgen(202, 0, 1024, 7, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1)
Tab203@global:i = ftgen(203, 0, 1024, 7, 1, 1024, 0)

// the matrices can be found in /manual/examples

instr 1                                        // Plain scanned syntnesis
  // Note Also that I am using quadratic interpolation on these.
  a0:a = a(0)
  xscanu 1, 0.01, 6, 2, "128x8-grid.XmatrxT", 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 0, 0
  a1:a = xscans(0.5, cpspch(p4), 333, 0, p6)   // note left right trajectory (f333) is clean!
  a1 = dcblock(a1)
  outs a1 * 0.12, a1 * 0.12
endin

instr 2                                        // Scan synthesis with audio injection and dual scan paths

  a0:a = diskin2:a("fox.wav", 1, 0, 1)
  // a0,aa     ins
  a0 = a0 / 0.8
  xscanu 1, 0.01, 6, 2, "128x8-torus.XmatrxT", 14, 5, 2, 0.01, 0.05, -0.05, 0.1, 0.5, 0, 0, a0, 0, 0
  a1:a = xscans(0.3, cpspch(7.00), 333, 0, 2)  // note left right trajectory (f333) is clean!
  a2:a = xscans(0.3, cpspch(6.00), 77, 0, 2)
  a1 = dcblock(a1)
  a2 = dcblock(a2)
  outs (a1 * 0.5) * 0.12, (a2 * 0.1) * 0.12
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
i 2 0 15
e
</CsScore>
</CsoundSynthesizer>
