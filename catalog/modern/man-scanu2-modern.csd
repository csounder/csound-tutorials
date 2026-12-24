<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-scanu2-modern.csd: Scanned Synthesis, Second Version
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)  // sine hammer
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128.matrxB")
Tab4@global:i = ftgen(4, 0, 128, -7, 1, 128, 1)  // uniform initial centering
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)  // uniform damping
Tab6@global:i = ftgen(6, 0, 128, -7, .01, 128, .01)  // uniform initial velocity
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)

instr scan
  a0:a init 0

  rate:i = 0.01

  pos:k = line:k(0, p3, 128)
  // kpos randh abs(128), 3

  // scanu init, irate, ifndisplace, ifnmass, ifnmatrix, ifncentr, ifndamp, kmass,
  // kmtrxstiff, kcentr, kdamp, ileft, iright, kpos, kdisplace, ain, idisp, id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 2)
  outall a1 / 105703
endin
</CsInstruments>
<CsScore>
// Initial displacement condition
// f1 0 128 -7 0 64 1 64 0 ; ramp
// f1 0 128 -7 0 28 0 2 1 2 0 96 0 ; a pluck that is 10 points wide on the surface

// Masses

// Spring matrices

// Centering force
// f4 0 128 -7 .001 128 1 ; ramped centering

// Damping
// f5 0 128 -7 .1 128 1 ; ramped damping

// Initial velocity - (displacement, vel, and acceleration
// Acceleration is from stiffness matrix pos effect - increases acceleration

// Trajectories

i "scan" 2  12 86 7.00
i "scan" 14 2  86 5.00
i "scan" 16 2  86 6.00
i "scan" 18 2  86 8.00
i "scan" 20 2  98 10.00

e
</CsScore>
</CsoundSynthesizer>
