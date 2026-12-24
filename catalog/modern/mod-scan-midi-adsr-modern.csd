<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-midi-adsr-modern.csd: Scanned MIDI 1: With an Envelope
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab11@global:i = ftgen(11, 0, 128, 7, 0, 32, 1, 32, 0, 32, 1, 32, 0)
Tab111@global:i = ftgen(111, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab22@global:i = ftgen(22, 0, 128, -7, 1, 128, .6)
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab44@global:i = ftgen(44, 0, 128, -7, 2, 64, 0, 64, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab55@global:i = ftgen(55, 0, 128, -7, 1, 128, .9)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab66@global:i = ftgen(66, 0, 128, -7, -.1, 128, .1)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab77@global:i = ftgen(77, 0, 128, -23, "spiral-8x16x128x2x1over2")
Tab777@global:i = ftgen(777, 0, 128, -5, .1, 128, 128)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab33@global:i = ftgen(33, 0, 16384, -23, "circularstring-128")
Tab333@global:i = ftgen(333, 0, 16384, -23, "cylinder-128x8")

instr 1                // controllable scanner with adsr envelope
  cps:i = cpsmidinn(p4)
  amp:i = 30000 * p5 / 127
  c16:k init 0.321811  // controller 20, .01 to 1
  c17:k init 0.551181  // controller 21, 0 to 1
  c18:k init -0.00787402 // controller 22, -1 to .5
  c19:k init 0.503937  // controller 23, 0 to 1
  c73:k init 13.6008   // controller 24, 1.1 to 20
  c80:i = 0.165906     // controller 12, .01 to 1
  c81:i = 0.477717     // controller 10, .01 to 1
  c82:i = 0.711575     // controller 8, .01 to 1
  c83:i = 1.32843      // controller 17, .01 to 3
  env:k = mxadsr:k(c80, c81, c82, c83)
  a0:a = a(0)
  // icondfunc, scnrat, ivelf, imasf, ispgmatrxf, icntrf, idampf, kmas, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, disp, id
  scanu 1, 0.01, 6, 2, 33, 4, 5, c73, c16, c17, c18, 0.1, 0.3, c19, 0, a0, 0, 0
  a1:a = scans(amp, cps, 7, 0, 4)
  a1 = dcblock(a1)
  a1 = butterlp(a1, 1000)
  outall (a1 * env) / 7802
endin
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Centering force
// Damping
// Initial velocity
// Trajectories
// Spring matrices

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
