<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-xscans-modern.csd: A Voice Shakes a Net of Springs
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
Tab777@global:i = ftgen(777, 0, 128, -23, "128-stringcircular")  // ??
Tab77@global:i = ftgen(77, 0, 128, -23, "128-spiral-8x16x128x2x1over2.traj")
Tab9@global:i = ftgen(9, 0, 16384, 10, 1)
Tab101@global:i = ftgen(101, 0, 1024, -7, -2, 128, -2, 128, -2, 128, -2, 128, -5, 128, -5, 128, -4, 128, -4, 128, -2)
Tab200@global:i = ftgen(200, 0, 1024, 7, 1, 128, 0, 128, 0, 127, 0, 1, 1, 128, 0, 128, 0, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1)
Tab201@global:i = ftgen(201, 0, 1024, 7, 0, 127, 0, 1, 1, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1, 127, 0, 1, 1, 128, 0, 127, 0, 1, 1, 127, 0, 1, 1)
Tab202@global:i = ftgen(202, 0, 1024, 7, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1, 1, 127, 0, 1)
Tab203@global:i = ftgen(203, 0, 1024, 7, 1, 1024, 0)

// the matrices can be found in /manual/examples

instr 1                                 // Plain scanned syntnesis

  a0:a = a(0)
  xscanu 1, 0.01, 6, 2, "128x8-cylinder.XmatrxT", 4, 5, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0, 0, a0, 0, 0
  a1:a = xscans(0.7, cpspch(p4), 7, 0, 1)
  outs a1 * 0.002, a1 * 0.002
endin

instr 2                                 // Scan synthesis with audio injection and dual scan paths
  // tap the mic or sing to inject audio into the resonators

  a0:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aa:a = a0
  a0 = a0 / 0.8
  xscanu 1, 0.01, 6, 2, "128x8-grid.XmatrxT", 14, 5, 2, 0.01, 0.05, -0.05, 0.1, 0.5, 0, 0, a0, 0, 0
  a1:a = xscans(0.5, cpspch(7.00), 7, 0, 1)
  a2:a = xscans(0.5, cpspch(7.001), 77, 0, 1)
  outs (a1 + a2) * 0.002, (a1 + a2) * 0.002
endin

instr 3                                 // Vibrating structure with audio injection
  // Tap the MIC - to inject audio into the resonators

  a0:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aa:a = a0
  a0 = a0 / 0.8
  xscanu 1, 0.01, 6, 2, "128-stringcircular.XmatrxT", 14, 5, 2, 0.01, 0.05, -0.05, 0.25, 0.75, 0, 0, a0, 0, 1
endin

instr 4                                 // Modulated scanners

  i1:i = bexprnd:i(5)
  i2:i = bexprnd:i(1)
  ko:k = oscil:k(i1, i2, 9)
  ka1:k = oscili:k(0.5, 0.15 * 8, p7)
  ka2:k = oscili:k(0.5, 0.15 * 8, p8)
  kf:k = oscili:k(1, 0.15, p4)
  kf = 2^(kf / 12) * p6 * 440 + ko
  a1:a = xscans(p9 * ka1, kf + i1, 777, 1, 1)
  a2:a = xscans(p9 * ka2, (kf + i1) * 2.1, 77, 1, 1)
  outs (a1 + a2) * 0.002, (a1 + a2) * 0.002
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Centering force
// Damping
// Initial velocity
// Trajectories
// Sine

// Pitch tables
f 100 0 1024 -7 +3 128 +3 128 -2 128 -2 128 +0 128 +0 128 -4 128 -4 128 +3
f 102 0 1024 -7 +3 128 +3 128 +2 128 +2 128 +0 128 +0 128 +0 128 +0 128 +3
f 103 0 1024 -7 +7 128 +7 128 +5 128 +5 128 +3 128 +3 128 +3 128 +3 128 +7

// Amplitude tables

// Note list
i 1 0 10 6.00
s
i 2 1 10
s
i 3 1 23
i 4 1 23 101 1 .5  200 202 1.5
i 4 . .  102 0 .5  200 201 1
i 4 . .  103 0 .5  200 201 1
i 4 . .  100 0 .25 200 200 2
e
</CsScore>
</CsoundSynthesizer>
