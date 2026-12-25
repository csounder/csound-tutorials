<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-scanned-clouds-modern.csd: Clouds from a Scanned String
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

instr scanUnison
  a0:a init 0
  rate:i = 0.1

  kp:k[] init 128
  kv:k[] init 128

  gTableKP@global:i = ftgen(100, 0, -128, 2, 0)
  gTableKV@global:i = ftgen(101, 0, -128, 2, 0)

  // scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, 1000, 2

  copya2ftab kp, gTableKP
  copya2ftab kv, gTableKV

  a2:a = oscil:a(ampdbfs(p4) * kv[14], cpsmidinn(p5) + kp[14])
  a3:a = oscil:a(ampdbfs(p4) * kv[24], cpsmidinn(p5) + kp[24])
  a4:a = oscil:a(ampdbfs(p4) * kv[34], cpsmidinn(p5) + kp[34])
  a5:a = oscil:a(ampdbfs(p4) * kv[44], cpsmidinn(p5) + kp[44])
  a6:a = oscil:a(ampdbfs(p4) * kv[54], cpsmidinn(p5) + kp[54])
  a7:a = oscil:a(ampdbfs(p4) * kv[64], cpsmidinn(p5) + kp[64])

  a8:a = oscil:a(ampdbfs(p4) * kv[74], cpsmidinn(p5) + kp[74])
  a9:a = oscil:a(ampdbfs(p4) * kv[84], cpsmidinn(p5) + kp[84])
  a10:a = oscil:a(ampdbfs(p4) * kv[94], cpsmidinn(p5) + kp[94])
  a11:a = oscil:a(ampdbfs(p4) * kv[104], cpsmidinn(p5) + kp[104])
  a12:a = oscil:a(ampdbfs(p4) * kv[114], cpsmidinn(p5) + kp[114])
  a13:a = oscil:a(ampdbfs(p4) * kv[124], cpsmidinn(p5) + kp[124])

  mixL:a = sum:a(a2, a3, a4, a5, a6, a7)
  mixR:a = sum:a(a8, a9, a10, a11, a12, a13)

  outs mixL, mixR
endin

instr scanChord1
  a0:a init 0
  rate:i = 0.1

  kp:k[] init 128
  kv:k[] init 128

  gTableKP = ftgen(100, 0, -128, 2, 0)
  gTableKV = ftgen(101, 0, -128, 2, 0)

  // scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, 100, 2

  copya2ftab kp, gTableKP
  copya2ftab kv, gTableKV

  a2:a = oscil:a(ampdbfs(p4) * kv[14], cpsmidinn(p5) + kp[14])
  a3:a = oscil:a(ampdbfs(p4) * kv[24], cpsmidinn(p6) + kp[24])
  a4:a = oscil:a(ampdbfs(p4) * kv[34], cpsmidinn(p7) + kp[34])
  a5:a = oscil:a(ampdbfs(p4) * kv[44], cpsmidinn(p8) + kp[44])
  a6:a = oscil:a(ampdbfs(p4) * kv[54], cpsmidinn(p9) + kp[54])
  a7:a = oscil:a(ampdbfs(p4) * kv[64], cpsmidinn(p10) + kp[64])

  a8:a = oscil:a(ampdbfs(p4) * kv[74], cpsmidinn(p5) + kp[74])
  a9:a = oscil:a(ampdbfs(p4) * kv[84], cpsmidinn(p6) + kp[84])
  a10:a = oscil:a(ampdbfs(p4) * kv[94], cpsmidinn(p7) + kp[94])
  a11:a = oscil:a(ampdbfs(p4) * kv[104], cpsmidinn(p8) + kp[104])
  a12:a = oscil:a(ampdbfs(p4) * kv[114], cpsmidinn(p9) + kp[114])
  a13:a = oscil:a(ampdbfs(p4) * kv[124], cpsmidinn(p10) + kp[124])

  mixL:a = sum:a(a2, a3, a4, a5, a6, a7)
  mixR:a = sum:a(a8, a9, a10, a11, a12, a13)

  outs mixL, mixR
endin

instr scanChord2
  a0:a init 0
  rate:i = 0.04

  kp:k[] init 128
  kv:k[] init 128

  gTableKP = ftgen(100, 0, -128, 2, 0)
  gTableKV = ftgen(101, 0, -128, 2, 0)

  // scanu2 init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, 18, 2

  copya2ftab kp, gTableKP
  copya2ftab kv, gTableKV

  a2:a = oscil:a(ampdbfs(p4) * kv[14], rnd(100) + (cpsmidinn(p5) + kp[14]))
  a3:a = oscil:a(ampdbfs(p4) * kv[24], rnd(200) + (cpsmidinn(p6) + kp[24]))
  a4:a = oscil:a(ampdbfs(p4) * kv[34], rnd(300) + (cpsmidinn(p7) + kp[34]))
  a5:a = oscil:a(ampdbfs(p4) * kv[44], rnd(400) + (cpsmidinn(p8) + kp[44]))
  a6:a = oscil:a(ampdbfs(p4) * kv[54], rnd(500) + (cpsmidinn(p9) + kp[54]))
  a7:a = oscil:a(ampdbfs(p4) * kv[64], rnd(600) + (cpsmidinn(p10) + kp[64]))

  a8:a = oscil:a(ampdbfs(p4) * kv[74], rnd(10) + (cpsmidinn(p5) + kp[74]))
  a9:a = oscil:a(ampdbfs(p4) * kv[84], rnd(20) + (cpsmidinn(p6) + kp[84]))
  a10:a = oscil:a(ampdbfs(p4) * kv[94], rnd(30) + (cpsmidinn(p7) + kp[94]))
  a11:a = oscil:a(ampdbfs(p4) * kv[104], rnd(40) + (cpsmidinn(p8) + kp[104]))
  a12:a = oscil:a(ampdbfs(p4) * kv[114], rnd(50) + (cpsmidinn(p9) + kp[114]))
  a13:a = oscil:a(ampdbfs(p4) * kv[124], rnd(60) + (cpsmidinn(p10) + kp[124]))

  mixL:a = sum:a(a2, a3, a4, a5, a6, a7)
  mixR:a = sum:a(a8, a9, a10, a11, a12, a13)

  Env:k = adsr:k(0.1, 0.01, 0.6, 0.4)

  outs mixL * Env, mixR * Env
endin

instr scanChord3
  a0:a init 0
  rate:i = 0.1

  kp:k[] init 128
  kv:k[] init 128

  gTableKP = ftgen(100, 0, -128, 2, 0)
  gTableKV = ftgen(101, 0, -128, 2, 0)

  // scanu2 init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, 1000, 1

  ir1:i = int(rnd(128))
  ir2:i = int(rnd(128))
  ir3:i = int(rnd(128))
  ir4:i = int(rnd(128))
  ir5:i = int(rnd(128))
  ir6:i = int(rnd(128))
  ir7:i = int(rnd(128))
  ir8:i = int(rnd(128))

  copya2ftab kp, gTableKP
  copya2ftab kv, gTableKV

  a2:a = oscil:a(ampdbfs(p4) * kv[ir1], (cpsmidinn(p5) + kp[ir1]))
  a3:a = oscil:a(ampdbfs(p4) * kv[ir2], (cpsmidinn(p6) + kp[ir2]))
  a4:a = oscil:a(ampdbfs(p4) * kv[ir3], (cpsmidinn(p7) + kp[ir3]))
  a5:a = oscil:a(ampdbfs(p4) * kv[ir4], (cpsmidinn(p8) + kp[ir4]))

  a6:a = oscil:a(ampdbfs(p4) * kv[ir5], (cpsmidinn(p5) + kp[ir5]))
  a7:a = oscil:a(ampdbfs(p4) * kv[ir6], (cpsmidinn(p6) + kp[ir6]))
  a8:a = oscil:a(ampdbfs(p4) * kv[ir7], (cpsmidinn(p7) + kp[ir7]))
  a9:a = oscil:a(ampdbfs(p4) * kv[ir8], (cpsmidinn(p8) + kp[ir8]))

  mixL:a = sum:a(a2, a3, a4, a5)
  mixR:a = sum:a(a6, a7, a8, a9)

  Env:k = adsr:k(0.1, 0.01, 0.6, 0.4)

  outs mixL * Env, mixR * Env
endin

instr scanSweep1
  a0:a init 0
  rate:i = p6

  // kposL line 0, p3, 128
  // kposR line 128, p3, 0
  posL:k = linseg:k(0, p3 / 2, 128, p3 / 2, 0)     // sweep across the nodes
  posR:k = linseg:k(128, p3 / 2, 0, p3 / 2, 128)   // sweep across the nodes
  // kposL randh abs(128), .1; randomly chooses nodes
  // kposR randh abs(128), .11; randomly chooses nodes

  kp:k[] init 128
  kv:k[] init 128

  gTableKP1@global:i = ftgen(101, 0, -128, 2, 0)
  gTableKV1@global:i = ftgen(1011, 0, -128, 2, 0)

  // scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, p7, p8

  copya2ftab kp, gTableKP1
  copya2ftab kv, gTableKV1
  // printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

  a2:a = oscil:a(ampdbfs(p4) * kv[(0 + posL) % 128], cpsmidinn(p5) + kp[(0 + posL) % 128])
  a8:a = oscil:a(ampdbfs(p4) * kv[(10 + posR) % 128], cpsmidinn(p5) + kp[(10 + posR) % 128])

  Env:k = xadsr:k(0.01, 0.01, 0.68, 0.8)

  outs a2 * Env, a8 * Env
endin

instr scanSweep2
  a0:a init 0
  rate:i = p6

  // kposL line 0, p3, 128
  // kposR line 128, p3, 0
  posL:k = linseg:k(64, p3 / 2, 128, p3 / 2, 64)   // sweep across the nodes
  posR:k = linseg:k(128, p3 / 2, 64, p3 / 2, 128)  // sweep across the nodes
  // kposL randh abs(128), .1; randomly chooses nodes
  // kposR randh abs(128), .11; randomly chooses nodes

  kp:k[] init 128
  kv:k[] init 128

  gTableKP2@global:i = ftgen(102, 0, -128, 2, 0)
  gTableKV2@global:i = ftgen(1022, 0, -128, 2, 0)

  // scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 0.5, 6, 0.03, 0.03, 0.2, 0.8, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, p7, p8

  copya2ftab kp, gTableKP2
  copya2ftab kv, gTableKV2
  // printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

  a2:a = oscil:a(ampdbfs(p4) * kv[(14 + posL) % 128], cpsmidinn(p5) + kp[(14 + posL) % 128])
  a8:a = oscil:a(ampdbfs(p4) * kv[(18 + posR) % 128], rnd(100) + cpsmidinn(p5) + kp[(18 + posR) % 128])

  Env:k = xadsr:k(0.01, 0.01, 0.68, 0.8)

  outs a2 * Env, a8 * Env
endin

instr scanSweep3
  a0:a init 0
  rate:i = p6

  // kposL line 0, p3, 128
  // kposR line 128, p3, 0
  posL:k = linseg:k(0, p3 / 2, 64, p3 / 2, 0)      // sweep across the nodes
  posR:k = linseg:k(64, p3 / 2, 0, p3 / 2, 64)     // sweep across the nodes
  // kposL randh abs(128), .1; randomly chooses nodes
  // kposR randh abs(128), .11; randomly chooses nodes

  kp:k[] init 128
  kv:k[] init 128

  gTableKP3@global:i = ftgen(103, 0, -128, 2, 0)
  gTableKV3@global:i = ftgen(1033, 0, -128, 2, 0)

  // scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 3, 7, 0.04, 0.04, 0.3, 0.7, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, p7, p8

  copya2ftab kp, gTableKP3
  copya2ftab kv, gTableKV3
  // printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

  a2:a = oscil:a(ampdbfs(p4) * kv[(24 + posL) % 128], cpsmidinn(p5) + kp[(24 + posL) % 128])
  a8:a = oscil:a(ampdbfs(p4) * kv[(28 + posR) % 128], rnd(100) + cpsmidinn(p5) + kp[(28 + posR) % 128])

  Env:k = xadsr:k(0.01, 0.01, 0.68, 0.8)

  outs a2 * Env, a8 * Env
endin

instr scanSweep4
  a0:a init 0
  rate:i = p6

  // kposL line 0, p3, 128
  // kposR line 128, p3, 0
  posL:k = linseg:k(33, p3 / 2, 100, p3 / 2, 33)   // sweep across the nodes
  posR:k = linseg:k(100, p3 / 2, 33, p3 / 2, 100)  // sweep across the nodes
  // kposL randh abs(128), .1; randomly chooses nodes
  // kposR randh abs(128), .11; randomly chooses nodes

  kp:k[] init 128
  kv:k[] init 128

  gTableKP4@global:i = ftgen(104, 0, -128, 2, 0)
  gTableKV4@global:i = ftgen(1044, 0, -128, 2, 0)

  // scanu init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate, 6, 2, 3, 4, 5, 4, 6, 0.05, 0.05, 0.4, 0.6, 0, 0, a0, 1, 2

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp, kv scanmap 2, p7, p8

  copya2ftab kp, gTableKP4
  copya2ftab kv, gTableKV4
  // printks "kp[64]= %f,kv[14]= %f,kv[44]= %f,kv[74]= %f,kv[104]= %f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

  a2:a = oscil:a(ampdbfs(p4) * kv[(44 + posL) % 128], cpsmidinn(p5) + kp[(44 + posL) % 128])
  a8:a = oscil:a(ampdbfs(p4) * kv[(48 + posR) % 128], rnd(100) + cpsmidinn(p5) + kp[(48 + posR) % 128])

  Env:k = xadsr:k(0.01, 0.01, 0.68, 0.8)

  outs a2 * Env, a8 * Env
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

// Initial velocity - (displacement, vel, and acceleration)
// Acceleration is from stiffness matrix pos effect - increases acceleration

// Trajectories
// The full piece begins and ends with up to twenty scanned strings at once, more than a
//             browser can play live; these are the middle sections.
i "scanChord2" 0       6   -6   48    62    65  71  76     84
s

s
i "scanChord2" 0 3 -6 48 62 65 71 76 84
i "scanChord2" 3 3 -6 48 62 65 71 76 84
i "scanChord2" 6 8 -6 48 62 65 71 36 84
i "scanChord2" 6 8 -6 78 62 65 61 26 64
i "scanChord2" 6 8 -6 78 72 75 71 76 24
s

s  // section 7
i "scanUnison" 0 8 -1 72

s

s
i "scanChord1" 0 8 -6 48 62 65 71 76 84
s

s
i "scanChord2" 0 8 -6 48 62 65 71 76 84
s

s
i "scanChord2" 0 3 -6 48 62 65 71 76 84
i "scanChord2" 3 3 -6 48 62 65 71 76 84
i "scanChord2" 6 8 -6 48 62 65 71 36 84
i "scanChord2" 6 8 -6 78 62 65 61 26 64
i "scanChord2" 6 8 -6 78 72 75 71 76 24

s

s
i "scanChord3" 0 9 -6 48 62 65 71
s

s
i "scanChord3" 0 2 -6 48 62 65 71
i "scanChord3" 2 2 -6 48 62 65 71
i "scanChord3" 4 2 -6 48 62 65 71
i "scanChord3" 6 9 -6 48 62 65 71
i "scanChord3" 6 9 -6 48 62 65 71
i "scanChord3" 6 9 -6 48 62 65 71

s

s
i "scanSweep1" 00.0 19 -4 38 .04 100 4
i "scanSweep2" 03.0 16 -7 44 .06 130 3
i "scanSweep2" 03.3 16 -7 49 .09 140 3
i "scanSweep3" 07.0 12 -8 53 .08 200 2
i "scanSweep3" 07.7 12 -8 57 .06 270 2
i "scanSweep4" 10.0 09 -9 61 .02 300 1
i "scanSweep4" 10.8 09 -9 65 .03 400 1
s

s
i "scanSweep1" 00.0 19 -4 38 .04 1000 4
i "scanSweep2" 03.0 16 -7 44 .06 1300 3
i "scanSweep2" 03.3 16 -7 49 .09 1400 3
i "scanSweep3" 07.0 12 -8 53 .08 2000 2
i "scanSweep3" 07.7 12 -8 57 .06 2700 2
i "scanSweep4" 10.0 09 -9 61 .02 3000 1
i "scanSweep4" 10.8 09 -9 65 .03 4000 1
s

s
i "scanSweep1" 1 18 -14 78 .06 30 5
i "scanSweep2" 2 17 -14 77 .09 40 6
i "scanSweep3" 3 16 -14 76 .08 50 7
i "scanSweep4" 0 19 -08 24 .05 60 8
s

s
i "scanSweep1" 1 18 -14 78 .06 300 5
i "scanSweep2" 2 17 -14 77 .09 400 6
i "scanSweep3" 3 16 -14 76 .08 500 7
i "scanSweep4" 0 19 -08 24 .05 016 8
</CsScore>
</CsoundSynthesizer>
