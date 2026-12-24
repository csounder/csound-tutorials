<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-midi-path-modern.csd: Scanned MIDI 3: Reading in a Spiral
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab77@global:i = ftgen(77, 0, 128, -23, "spiral-8x16x128x2x1over2")

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = 20000 * p5 / 127
  a0:a = a(0)
  // icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu 1, 0.01, 6, 2, 3, 4, 5, 2, 0.01, 0.4, -0.1, 0.1, 0.5, 0, 0, a0, 0, 0
  a1:a = scans(amp, cps, 77, 0)
  outall a1 / 47490
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Spring matrices
// Centering force
// Damping
// Initial velocity
// Trajectory

// Basic midi instruments with complex scanning trajectory

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
