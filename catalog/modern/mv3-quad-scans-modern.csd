<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-quad-scans-modern.csd: Four Scans of One String
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "cylinder-128x8")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)
Tab8@global:i = ftgen(8, 0, 128, -7, 0, 128, 128)
Tab9@global:i = ftgen(9, 0, 128, -5, 1, 32, 127, 32, 64, 32, 127, 32, 1)
Tab10@global:i = ftgen(10, 0, 128, -7, 0, 64, 127, 64, 0)

// Esempio Cap.10.9_quadra scans

instr 1

  amp:i = 1 * p5 / 127
  frq:i = cpsmidinn(p4)
  rate:i = 0.01       // controller 1, .01 to .2
  mass:k init 12.5    // controller 2, 5 to 20
  stif:k init 0.505   // controller 3, .01 to 1
  centr:k init 0.5    // controller 4, 0 to 1
  damp:k init -0.495  // controller 5, -1 to .01
  fnvel:i = 6
  fnmass:i = 2
  fnstif:i = 3
  fnctr:i = 4
  fndamp:i = 5
  left:i = 0.5
  right:i = 0.5
  pos:k = 0
  ky:k = 0
  ain:a = a(0)
  disp:i = 1
  id:i = 2

  scanu 1, rate, fnvel, fnmass, fnstif, fnctr, fndamp, mass, stif, centr, damp, left, right, pos, ky, ain, disp, id

  a1:a = scans(amp, frq, 7, id)
  a2:a = scans(amp, frq * 2, 8, id)
  a3:a = scans(amp, frq, 9, id)
  a4:a = scans(amp, frq * 1.5, 10, id)

  sum1:a = sum:a(a2, a3)
  sum2:a = sum:a(a4, a1)

  kadsr:k = mxadsr:k(1, 1, 0.2, 1)
  outs sum1 * kadsr, sum2 * kadsr

endin
</CsInstruments>
<CsScore>
// Initial condition
// f1 0 128 7 0 64 1 64 0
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
