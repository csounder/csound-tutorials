<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-midi-layer-modern.csd: Scanned MIDI 7: Two Strings in a Layer
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)
Tab111@global:i = ftgen(111, 0, 128, -7, 0, 32, 1, 32, 0, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 2, 128, 3)
Tab222@global:i = ftgen(222, 0, 128, -7, .99, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "circularstring-128")
Tab333@global:i = ftgen(333, 0, 16384, -23, "grid-128x8")
Tab4@global:i = ftgen(4, 0, 128, -7, 1, 128, .6)
Tab444@global:i = ftgen(444, 0, 128, -7, .1, 128, .2)
Tab5@global:i = ftgen(5, 0, 128, -7, .2, 128, .2)
Tab555@global:i = ftgen(555, 0, 128, -7, -1, 128, .2)
Tab6@global:i = ftgen(6, 0, 128, -7, -.02, 128, .01)
Tab666@global:i = ftgen(666, 0, 128, -7, -.01, 128, .01)
Tab77@global:i = ftgen(77, 0, 128, -23, "spiral-8x16x128x2x1over2")
Tab777@global:i = ftgen(777, 0, 128, -7, 0, 128, 128)

// layered with controllers plus new initial conditions (new ftables)
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = 5000 * p5 / 127
  c16:k init 0.241496  // controller 16, .01 to .5
  c17:k init 2.38346   // controller 17, .1 to 3
  c18:k init 0.679528  // controller 18, -.1 to 1
  c19:k init 0.787402  // controller 19, 0 to 1
  c73:k init 4.3622    // controller 73, 2 to 5
  a0:a = a(0)
  c80:i = 0.368583     // controller 80, .01 to 1
  c81:i = 0.633622     // controller 81, .01 to 1
  c82:i = 0.86748      // controller 82, .01 to 1
  c83:i = 1.51677      // controller 83, .01 to 3

  env:k = mxadsr:k(c80, c81, c82, c83)
  // icondfunc, scnrat,   ivelf,  imasf, ispgmatrxf,  icntrf, idampf, kmas,  kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu 1, 0.04, 6, 2, 3, 4, 5, 3, 0.4, 1, -1, 0.4, 0.5, 0, 0, a0, 0, 1
  a2:a = scans(amp, cps * 2, 77, 1)
  a2 = dcblock(a2)
  scanu -111, 0.09, 666, 222, 333, 444, 555, c73, c16, c17, c18, 0.3, 0.1, c19, 0, a0, 0, 2
  a3:a = scans(amp, cps, 777, 2)
  a3 = dcblock(a3)
  outall ((a3 + a2) * env) / 8856
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Spring matrices
// Centering force
// Damping
// Initial velocity
// Trajectories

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
