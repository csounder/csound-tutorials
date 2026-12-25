<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-scanned-and-mapped-modern.csd: One String, Two Ways to Listen
// Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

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
  rate:i = 0.1

  kp:k[] init 128
  kv:k[] init 128

  gTableKP@global:i = ftgen(100, 0, -128, 2, 0)
  gTableKV@global:i = ftgen(101, 0, -128, 2, 0)

  // scanu init, irate, ifndisplace, ifnmass, ifnmatrix, ifncentr, ifndamp, kmass,
  // kmtrxstiff, kcentr, kdamp, ileft, iright, kpos, kdisplace, ain, idisp, id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 1, 2

  kp, kv scanmap 2, 3000, 20

  copya2ftab kp, gTableKP
  copya2ftab kv, gTableKV

  // ar scans kamp, kfreq, ifntraj, id
  a1:a = scans(ampdbfs(p4), cpsmidinn(p5), 7, 2)
  // a1 oscil ampdbfs(p4)*kv[34], (cpsmidinn(p5))+portk(kp[34],.3)
  a2:a = oscil:a(ampdbfs(p4) * kv[64], (cpsmidinn(p5)) + portk(kp[64], 0.3))

  outs a1 * 3, a2 * 3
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

i "scan" 0 14 -12 60
</CsScore>
</CsoundSynthesizer>
