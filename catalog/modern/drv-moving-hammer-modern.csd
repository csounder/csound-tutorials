<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-moving-hammer-modern.csd: A Hammer That Travels
// Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128.matrxB")
Tab4@global:i = ftgen(4, 0, 128, -7, .12, 128, .12)  // uniform initial centering
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)  // uniform damping
Tab6@global:i = ftgen(6, 0, 128, -7, .01, 128, .01)  // uniform initial velocity
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)

instr scan

  a0:a init 0
  rate:i = 0.04

  // kpos init .5 ; static position
  pos:k = linseg:k(1, p3 * 0.8, 128, p3 * 0.2, 1)  // moving position
  // kpos randh abs(128), 3 ; random position

  // scanu init, irate, ifdisplace, ifmass, ifmatrix, ifcentr, ifdamp, kmass, kmtrxstiff, kcentr, kdamp, ileft, iright, kpos, kdisplace-strength, ain, idisplay, id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 3, 0.001, 0.015, 0.2, 0.7, pos, 0.15, a0, 1, 2

  // version using left & right plucks as initial displacement
  // scanu2 -1, irate, 6, 2, 3, 4, 5, 1, 6, .01, .035, .2, .8, kpos, .25, a0, 1, 2

  // ar scans kamp,     kfreq,    ifntraj, id
  a1:a = scans(ampdbfs(p4), cpspch(p5), 7, 2)

  a1 = dcblock(a1)
  env:k = adsr:k(0.1, 0.1, 0.8, 0.4)
  outall (a1 * env) * 2.2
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

// Note: initial displacement condition (sometimes referred to as 'hammer') is a displacement
// Note: pluck shape is a displacement (used when init is negative)
// ... but you need a velocity to set the system in motion
// and so... ifndisplace and kdisplace are velocity and acceleration - the first and second derivative of discplacement)
// Thus... initial velocity = displacement as a measure of velocity and acceleration
// and.. acceleration is calculated from the stiffness matrix (which is a connection matrix, both assigning and weighting the connections)
// Therefore... positive entries in the stiffness matrix increase acceleration

// Trajectory

i "scan" 0 3 -14 6.00
i "scan" + . -14 7.00
i "scan" + . -14 8.00
s
i "scan" 0 5 -17 6.00
i "scan" 1 4 -18 7.09
i "scan" 2 3 -18 8.02
i "scan" 3 2 -17 8.04
</CsScore>
</CsoundSynthesizer>
