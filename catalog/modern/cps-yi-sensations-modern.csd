<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-yi-sensations-modern.csd: On the Sensations of Tone
// Steven Yi. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

g_scanned_initPos@global:i = ftgen(0, 0, 128, 7, 0, 128, 0) // initpos
g_scanned_masses@global:i = ftgen(0, 0, 128, -7, 1, 128, 1) // masses
g_scanned_centeringForce@global:i = ftgen(0, 0, 128, -7, 0, 128, 2) // centering force
g_scanned_damping@global:i = ftgen(0, 0, 128, -7, 1, 128, 1) // damping
g_scanned_initVelocity@global:i = ftgen(0, 0, 128, -7, -0.0, 128, 0) // init velocity
g_scanned_trajectory@global:i = ftgen(0, 0, 128, -7, 0, 128, 128) // trajectory

g_scanned_matrix_string128@global:i = ftgen(0, 0, 16384, -23, "string-128")

g_square@global:i = ftgen(0, 0, 65537, 10, 1, 0, 0.111111, 0, 0.4, 0, 0.020408163, 0, 0.012345679, 0, 0.008264463)

opcode yiEnvelope(envType:i):k
  kout:k init 0

  if envType == 0 kgoto env0                              // adsr
  if envType == 1 kgoto env1                              // pyramid
  if envType == 2 kgoto env2                              // ramp

env0:

  env:k = adsr:k(0.3, 0.2, 0.9, 0.5)

  kgoto endEnvelope

env1:

  env = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)
  // kenv oscil3 1, .5 / p3 , gi_sine

  kgoto endEnvelope

env2:

  env = linseg:k(0, p3 - 0.1, 1, 0.1, 0)

  kgoto endEnvelope

endEnvelope:

  xout env
endop

opcode declick(ain:a):a

  env:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  xout ain * env                                          // apply envelope and write output

endop

instr 1                                                   // feedback scanned - string128
  pch:i = p4
  pch2:i = p5

  pch = (pch < 15 ? cpspch(pch) : pch)
  pch2 = (pch2 < 15 ? cpspch(pch2) : pch2)

  pchline:k = line:k(pch, p3, pch2)

  amp:i = ampdbfs(p6 - 90.309)
  iSpace:i = p7
  envType:i = p8

  env:k = yiEnvelope(envType)

  // iforce = p5 * .0004
  // iforce = iamp * .0004
  iforce:i = (amp / 0dbfs) * 0.5

  // ain linseg 0, p3 * .5, iforce, p3 *.5, 0

  ain:a init 0

  // aforce = kenv * iforce
  aforce:a = iforce

  ain = ain + aforce

  fnmatrix:i = g_scanned_matrix_string128

  iscantable:i = g_scanned_trajectory

  // parameters for scanu
  iInit:i = g_scanned_initPos
  rate:i = 0.02

  fnvel:i = g_scanned_initVelocity
  fnmass:i = g_scanned_masses
  fncenter:i = g_scanned_centeringForce
  fndamp:i = g_scanned_damping

  mass:k = 2
  stiff:k = 0.05
  center:k = 0.1
  damp:k = -0.4

  ileft:i = 0.1
  iright:i = 0.3
  pos:k = 0.2
  strength:k = 0

  disp:i = 0
  id:i = 2

  scanu iInit, rate, fnvel, fnmass, fnmatrix, fncenter, fndamp, mass, stiff, center, damp, ileft, iright, pos, strength, ain, disp, id

  a1:a = scans(1, pchline, iscantable, id)

  ain = a1 * 0.0002

  a1 = dcblock(a1)

  aout:a = a1

  aout = butterlp(aout, pchline * 8 * env)
  aout = butterlp(aout, pchline * 8 * env)

  // aout nreverb aout, .1, .2
  aout = nreverb(aout, 0.05, 0.2)

  // aout balance aout, a1

  // aout = aout * kenv * iamp
  // aout = aout * iamp * .9
  aout = aout * amp

  aout = declick(aout)
  aout = aout * env

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))       // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))       // FROM C.ROADS "CM TUTORIAL" pp460

  aLeft:a = aout * rtl
  aRight:a = aout * rtr

  // outs aLeft, aRight

  ga1 = ga1 + aLeft
  ga2 = ga2 + aRight

endin

instr 2                                                   // design1 - string128
  pch:i = p4
  pch2:i = p5

  pch = (pch < 15 ? cpspch(pch) : pch)
  pch2 = (pch2 < 15 ? cpspch(pch2) : pch2)

  pchline:k = line:k(pch, p3, pch2)

  amp:i = ampdbfs(p6 - 90.309)
  iSpace:i = p7
  envType:i = p8

  env:k = yiEnvelope(envType)

  // iforce = p5 * .0004
  // iforce = iamp * .0004
  force:i = amp / 0dbfs

  // ain linseg 0, p3 * .5, iforce, p3 *.5, 0

  // ain = kenv * iforce
  ain:a = force

  fnmatrix:i = g_scanned_matrix_string128

  iscantable:i = g_scanned_trajectory

  // parameters for scanu
  iInit:i = g_scanned_initPos
  rate:i = 0.02

  fnvel:i = g_scanned_initVelocity
  fnmass:i = g_scanned_masses
  fncenter:i = g_scanned_centeringForce
  fndamp:i = g_scanned_damping

  mass:k = 2
  stiff:k = 0.05
  center:k = 0.1
  damp:k = -0.4

  ileft:i = 0.1
  iright:i = 0.3
  pos:k = 0.2
  strength:k = 0

  disp:i = 0
  id:i = 2

  scanu iInit, rate, fnvel, fnmass, fnmatrix, fncenter, fndamp, mass, stiff, center, damp, ileft, iright, pos, strength, ain, disp, id

  a1:a = scans(1, pchline, iscantable, id)

  a1 = dcblock(a1)

  aout:a = a1

  aout = butterlp(aout, (pchline * 6 * env) + pchline)
  aout = butterlp(aout, (pchline * 6 * env) + pchline)

  // aout nreverb aout, .1, .2
  aout = nreverb(aout, 0.05, 0.2)

  aout = declick(aout)

  // aout = aout * kenv * iamp
  // aout = aout * iamp * .9
  aout = aout * amp * env

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))       // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))       // FROM C.ROADS "CM TUTORIAL" pp460

  aLeft:a = aout * rtl
  aRight:a = aout * rtr

  // outs aLeft, aRight

  ga1 = ga1 + aLeft
  ga2 = ga2 + aRight

endin

instr 3                                                   // feedback scanned - string128
  pch:i = p4
  pch2:i = p5

  pch = (pch < 15 ? cpspch(pch) : pch)
  pch2 = (pch2 < 15 ? cpspch(pch2) : pch2)

  pchline:k = line:k(pch, p3, pch2)

  amp:i = ampdbfs(p6 - 90.309)
  iSpace:i = p7
  envType:i = p8

  env:k = yiEnvelope(envType)

  // iforce = p5 * .0004
  // iforce = iamp * .0004
  iforce:i = (amp / 0dbfs) * 0.5

  // ain linseg 0, p3 * .5, iforce, p3 *.5, 0

  ain:a init 0

  // aforce = kenv * iforce
  aforce:a = iforce

  ain = ain + aforce

  fnmatrix:i = g_scanned_matrix_string128

  iscantable:i = g_scanned_trajectory

  // parameters for scanu
  iInit:i = g_scanned_initPos
  rate:i = 0.02

  fnvel:i = g_scanned_initVelocity
  fnmass:i = g_scanned_masses
  fncenter:i = g_scanned_centeringForce
  fndamp:i = g_scanned_damping

  mass:k = 2
  stiff:k = 0.05
  center:k = 0.1
  damp:k = -0.4

  ileft:i = 0.1
  iright:i = 0.3
  pos:k = 0.2
  strength:k = 0

  disp:i = 0
  id:i = 2

  scanu iInit, rate, fnvel, fnmass, fnmatrix, fncenter, fndamp, mass, stiff, center, damp, ileft, iright, pos, strength, ain, disp, id

  a1:a = scans(1, pchline, iscantable, id)

  ain = a1 * 0.0002

  a1 = dcblock(a1)

  aout:a = a1

  aout = butterlp(aout, pchline * 8 * env)
  aout = butterlp(aout, pchline * 8 * env)

  // aout nreverb aout, .1, .2
  aout = nreverb(aout, 0.05, 0.2)

  // aout balance aout, a1

  // aout = aout * kenv * iamp
  // aout = aout * iamp * .9
  aout = aout * amp

  aout = declick(aout)
  aout = aout * env

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))       // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))       // FROM C.ROADS "CM TUTORIAL" pp460

  aLeft:a = aout * rtl
  aRight:a = aout * rtr

  // outs aLeft, aRight

  ga1 = ga1 + aLeft
  ga2 = ga2 + aRight

endin

instr 4                                                   // design1 - string128
  pch:i = p4
  pch2:i = p5

  pch = (pch < 15 ? cpspch(pch) : pch)
  pch2 = (pch2 < 15 ? cpspch(pch2) : pch2)

  pchline:k = line:k(pch, p3, pch2)

  amp:i = ampdbfs(p6 - 90.309)
  iSpace:i = p7
  envType:i = p8

  env:k = yiEnvelope(envType)

  // iforce = p5 * .0004
  // iforce = iamp * .0004
  force:i = amp / 0dbfs

  // ain linseg 0, p3 * .5, iforce, p3 *.5, 0

  // ain = kenv * iforce
  ain:a = force

  fnmatrix:i = g_scanned_matrix_string128

  iscantable:i = g_scanned_trajectory

  // parameters for scanu
  iInit:i = g_scanned_initPos
  rate:i = 0.02

  fnvel:i = g_scanned_initVelocity
  fnmass:i = g_scanned_masses
  fncenter:i = g_scanned_centeringForce
  fndamp:i = g_scanned_damping

  mass:k = 2
  stiff:k = 0.05
  center:k = 0.1
  damp:k = -0.4

  ileft:i = 0.1
  iright:i = 0.3
  pos:k = 0.2
  strength:k = 0

  disp:i = 0
  id:i = 2

  scanu iInit, rate, fnvel, fnmass, fnmatrix, fncenter, fndamp, mass, stiff, center, damp, ileft, iright, pos, strength, ain, disp, id

  a1:a = scans(1, pchline, iscantable, id)

  a1 = dcblock(a1)

  aout:a = a1

  aout = butterlp(aout, (pchline * 6 * env) + pchline)
  aout = butterlp(aout, (pchline * 6 * env) + pchline)

  // aout nreverb aout, .1, .2
  aout = nreverb(aout, 0.05, 0.2)

  aout = declick(aout)

  // aout = aout * kenv * iamp
  // aout = aout * iamp * .9
  aout = aout * amp * env

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))       // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))       // FROM C.ROADS "CM TUTORIAL" pp460

  aLeft:a = aout * rtl
  aRight:a = aout * rtr

  // outs aLeft, aRight

  ga1 = ga1 + aLeft
  ga2 = ga2 + aRight

endin

instr 5                                                   // feedback scanned - string128
  pch:i = p4
  pch2:i = p5

  pch = (pch < 15 ? cpspch(pch) : pch)
  pch2 = (pch2 < 15 ? cpspch(pch2) : pch2)

  pchline:k = line:k(pch, p3, pch2)

  amp:i = ampdbfs(p6 - 90.309)
  iSpace:i = p7
  envType:i = p8

  env:k = yiEnvelope(envType)

  // iforce = p5 * .0004
  // iforce = iamp * .0004
  iforce:i = (amp / 0dbfs) * 0.5

  // ain linseg 0, p3 * .5, iforce, p3 *.5, 0

  ain:a init 0

  // aforce = kenv * iforce
  aforce:a = iforce

  ain = ain + aforce

  fnmatrix:i = g_scanned_matrix_string128

  iscantable:i = g_scanned_trajectory

  // parameters for scanu
  iInit:i = g_scanned_initPos
  rate:i = 0.02

  fnvel:i = g_scanned_initVelocity
  fnmass:i = g_scanned_masses
  fncenter:i = g_scanned_centeringForce
  fndamp:i = g_scanned_damping

  mass:k = 2
  stiff:k = 0.05
  center:k = 0.1
  damp:k = -0.4

  ileft:i = 0.1
  iright:i = 0.3
  pos:k = 0.2
  strength:k = 0

  disp:i = 0
  id:i = 2

  scanu iInit, rate, fnvel, fnmass, fnmatrix, fncenter, fndamp, mass, stiff, center, damp, ileft, iright, pos, strength, ain, disp, id

  a1:a = scans(1, pchline, iscantable, id)

  ain = a1 * 0.0002

  a1 = dcblock(a1)

  aout:a = a1

  aout = butterlp(aout, pchline * 8 * env)
  aout = butterlp(aout, pchline * 8 * env)

  // aout nreverb aout, .1, .2
  aout = nreverb(aout, 0.05, 0.2)

  // aout balance aout, a1

  // aout = aout * kenv * iamp
  // aout = aout * iamp * .9
  aout = aout * amp

  aout = declick(aout)
  aout = aout * env

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))       // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))       // FROM C.ROADS "CM TUTORIAL" pp460

  aLeft:a = aout * rtl
  aRight:a = aout * rtr

  // outs aLeft, aRight

  ga1 = ga1 + aLeft
  ga2 = ga2 + aRight

endin

instr 6                                                   // triangle
  pch:i = p4
  pch2:i = p5

  pch = (pch < 15 ? cpspch(pch) : pch)
  pch2 = (pch2 < 15 ? cpspch(pch2) : pch2)

  pchline:k = line:k(pch, p3, pch2)

  // print ipch, ipch2

  amp:i = ampdbfs(p6 - 90.309)
  iSpace:i = p7
  envType:i = p8

  itable:i = g_square

  env:k = yiEnvelope(envType)

  // aout oscili iamp * kenv, kpchline, itable
  // aout vco  iamp * kenv, ipch, 3, .5

  aout:a = vco2(1, pchline, 12)
  out2:a = vco2(1, pchline + 0.0009, 12)
  out3:a = vco2(1, pchline + 0.0007, 12)

  aout = sum:a(aout, out2, out3)
  aout = aout * 0.333

  Cut:k = (pchline * 4 * env) + pchline

  Cut = limit:k(Cut, sr * 0.0002, sr * 0.48)

  // if kCut < 20000 kgoto kCutPass
  // kCut = 20000
  // kCutPass:
  // printk2 kCut

  aout = butterlp(aout, Cut)

  aout = aout * amp * env

  iSpace = iSpace * 3.14159265359 * 0.5
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))       // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))       // FROM C.ROADS "CM TUTORIAL" pp460

  Left:a = aout * rtl
  Right:a = aout * rtr

  outs Left, Right

  // ga1 = ga1 + aLeft
  // ga2 = ga2 + aRight
endin

instr 1001                                                // Pass Through
  ga1 = ga1 * 0.3
  ga2 = ga2 * 0.3

  outs ga1, ga2

  ga1 = 0
  ga2 = 0

endin
</CsInstruments>
<CsScore>
i 1001 0 360.33334

i 3 92.5       21.333334  8.0  8.0  62.0 -0.2  1
i 1 92.624756  21.08382   8.02 8.02 64.0 0.2   1
i 5 92.624756  21.08382   7.07 7.07 61.0 0     1
i 2 93.14458   20.044184  8.09 8.09 65.0 0.1   1
i 4 93.248535  19.836258  9.0  9.0  66.0 -0.1  1
i 3 136.16667  21.333334  8.0  8.0  62.0 -0.2  1
i 1 136.29143  21.08382   8.02 8.02 64.0 0.2   1
i 5 136.29143  21.08382   7.07 7.07 61.0 0     1
i 2 136.81125  20.044184  8.09 8.09 65.0 0.1   1
i 4 136.9152   19.836258  9.0  9.0  66.0 -0.1  1
i 3 74.666664  21.333334  7.1  7.1  62.0 -0.2  1
i 1 74.79142   21.08382   8.0  8.0  64.0 0.2   1
i 5 74.79142   21.08382   7.05 7.05 61.0 0     1
i 2 75.31124   20.044184  8.07 8.07 65.0 0.1   1
i 4 75.4152    19.836258  8.1  8.1  66.0 -0.1  1
i 3 114.333336 21.333334  7.1  7.1  62.0 -0.2  1
i 1 114.45809  21.08382   8.0  8.0  64.0 0.2   1
i 5 114.45809  21.08382   7.05 7.05 61.0 0     1
i 2 114.97791  20.044184  8.07 8.07 65.0 0.1   1
i 4 115.08187  19.836258  8.1  8.1  66.0 -0.1  1
i 6 37.333332  10.993614  8.09 8.09 78   0     1
i 6 48.368855  10.964477  8.07 8.07 78   0     1
i 6 102.32203  11.011305  8.09 8.09 78   0     1
i 6 91.333336  10.9530325 8.07 8.07 78   0     1
i 6 135.80705  11.526282  8.09 8.09 78   0     1
i 6 124.333336 11.449415  8.07 8.07 78   0     1
i 6 64.166664  10.93122   8.09 8.09 78   0     1
i 6 75.19502   10.971645  8.07 8.07 78   0     1
i 6 154.5      12.0       8.09 8.09 78   0     1
i 6 173.0      13.0       8.07 8.07 78   0     1
i 3 25.5       14.000001  7.02 7.02 66   -0.2  1
i 1 25.581871  13.836257  7.0  7.0  68   0.2   1
i 5 25.581871  13.836257  7.07 7.07 65   0     1
i 2 25.923002  13.153996  6.05 6.05 69   0.1   1
i 4 25.991228  13.017545  6.02 6.02 70   -0.1  1
i 3 49.166668  14.166667  7.02 7.02 66   -0.2  1
i 1 49.249516  14.000975  7.0  7.0  68   0.2   1
i 5 49.249516  14.000975  7.07 7.07 65   0     1
i 2 49.594707  13.310591  6.05 6.05 69   0.1   1
i 4 49.663742  13.172515  6.02 6.02 70   -0.1  1
i 3 0.0        15.0       7.02 7.02 66   -0.25 1
i 1 0.08771929 14.82456   7.0  7.0  68   0.15  1
i 5 0.08771929 14.82456   7.07 7.07 65   -0.05 1
i 2 0.45321637 14.093566  6.05 6.05 69   0.05  1
i 4 0.5263158  13.947368  6.02 6.02 70   -0.15 1
i 3 71.833336  18.0       7.02 7.02 66   -0.2  1
i 1 71.9386    17.789473  7.0  7.0  68   0.2   1
i 5 71.9386    17.789473  7.07 7.07 65   0     1
i 2 72.3772    16.91228   6.05 6.05 69   0.1   1
i 4 72.46491   16.736841  6.02 6.02 70   -0.1  1
i 3 140.0      18.0       7.02 7.02 66   -0.2  1
i 1 140.10527  17.789473  7.0  7.0  68   0.2   1
i 5 140.10527  17.789473  7.07 7.07 65   0     1
i 2 140.54385  16.91228   6.05 6.05 69   0.1   1
i 4 140.63158  16.736841  6.02 6.02 70   -0.1  1
i 3 111.166664 18.0       7.02 7.02 66   -0.2  1
i 1 111.27193  17.789473  7.0  7.0  68   0.2   1
i 5 111.27193  17.789473  7.07 7.07 65   0     1
i 2 111.710526 16.91228   6.05 6.05 69   0.1   1
i 4 111.79824  16.736841  6.02 6.02 70   -0.1  1
i 3 344.27997  15.053362  7.02 7.02 66   -0.25 1
i 1 344.368    14.877297  7.0  7.0  68   0.15  1
i 5 344.368    14.877297  7.07 7.07 65   -0.05 1
i 2 344.7348   14.143703  6.05 6.05 69   0.05  1
i 4 344.80817  13.9969845 6.02 6.02 70   -0.15 1
i 3 332.40454  14.551582  7.0  7.0  66   -0.15 1
i 1 332.48962  14.381388  6.1  6.1  68   0.25  1
i 5 332.48962  14.381388  7.05 7.05 65   0.05  1
i 2 332.84424  13.672246  6.03 6.03 69   0.15  1
i 4 332.91513  13.530418  6.0  6.0  70   -0.05 1
i 3 319.6928   14.049806  7.02 7.02 66   -0.2  1
i 1 319.775    13.885479  7.0  7.0  68   0.2   1
i 5 319.775    13.885479  7.07 7.07 65   0     1
i 2 320.1173   13.200791  6.05 6.05 69   0.1   1
i 4 320.1858   13.063854  6.02 6.02 70   -0.1  1
i 3 307.98465  15.053362  7.0  7.0  66   -0.2  1
i 1 308.0727   14.877297  6.1  6.1  68   0.2   1
i 5 308.0727   14.877297  7.05 7.05 65   0     1
i 2 308.43948  14.143703  6.03 6.03 69   0.1   1
i 4 308.51285  13.9969845 6.0  6.0  70   -0.1  1
i 6 310.8401   11.027096  8.09 8.09 78   0     1
i 6 299.78894  11.032401  8.07 8.07 78   0     1
i 3 295.7747   14.217064  7.02 7.02 66   -0.2  1
i 1 295.85785  14.050782  7.0  7.0  68   0.2   1
i 5 295.85785  14.050782  7.07 7.07 65   0     1
i 2 296.20425  13.357943  6.05 6.05 69   0.1   1
i 4 296.27356  13.219376  6.02 6.02 70   -0.1  1
i 3 283.73203  16.05692   7.0  7.0  66   -0.2  1
i 1 283.82593  15.869119  6.1  6.1  68   0.2   1
i 5 283.82593  15.869119  7.05 7.05 65   0     1
i 2 284.21716  15.086617  6.03 6.03 69   0.1   1
i 4 284.2954   14.930119  6.0  6.0  70   -0.1  1
i 6 283.95883  10.979562  8.09 8.09 78   0     1
i 3 269.18042  18.064034  7.02 7.02 66   -0.2  1
i 1 269.28607  17.852758  7.0  7.0  68   0.2   1
i 5 269.28607  17.852758  7.07 7.07 65   0     1
i 2 269.72623  16.972445  6.05 6.05 69   0.1   1
i 4 269.81427  16.796381  6.02 6.02 70   -0.1  1
i 3 262.99182  21.409225  7.1  7.1  62.0 -0.2  1
i 1 263.117    21.158825  8.0  8.0  64.0 0.2   1
i 5 263.117    21.158825  7.05 7.05 61.0 0     1
i 6 272.86014  11.027891  8.07 8.07 78   0     1
i 2 263.6387   20.11549   8.07 8.07 65.0 0.1   1
i 4 263.74304  19.906824  8.1  8.1  66.0 -0.1  1
i 6 256.66196  11.013136  8.07 8.07 78   0     1
i 3 245.09505  21.409225  8.0  8.0  62.0 -0.2  1
i 1 245.22025  21.158825  8.02 8.02 64.0 0.2   1
i 5 245.22025  21.158825  7.07 7.07 61.0 0     1
i 2 245.74191  20.11549   8.09 8.09 65.0 0.1   1
i 4 245.84625  19.906824  9.0  9.0  66.0 -0.1  1
i 3 245.42957  16.05692   7.0  7.0  66   -0.2  1
i 1 245.52347  15.869119  6.1  6.1  68   0.2   1
i 5 245.52347  15.869119  7.05 7.05 65   0     1
i 2 245.91472  15.086617  6.03 6.03 69   0.1   1
i 4 245.99297  14.930119  6.0  6.0  70   -0.1  1
i 6 245.59683  10.984011  8.09 8.09 78   0     1
i 3 229.70718  18.064034  7.02 7.02 66   -0.2  1
i 1 229.8128   17.852758  7.0  7.0  68   0.2   1
i 5 229.8128   17.852758  7.07 7.07 65   0     1
i 2 230.25296  16.972445  6.05 6.05 69   0.1   1
i 4 230.341    16.796381  6.02 6.02 70   -0.1  1
i 3 223.18404  21.409225  7.1  7.1  62.0 -0.2  1
i 1 223.30923  21.158825  8.0  8.0  64.0 0.2   1
i 5 223.30923  21.158825  7.05 7.05 61.0 0     1
i 2 223.8309   20.11549   8.07 8.07 65.0 0.1   1
i 4 223.93526  19.906824  8.1  8.1  66.0 -0.1  1
i 6 223.03973  11.517962  8.07 8.07 78   0     1
i 6 211.47588  11.463279  8.09 8.09 78   0     1
i 3 201.27304  21.409225  8.0  8.0  62.0 -0.2  1
i 1 201.39824  21.158825  8.02 8.02 64.0 0.2   1
i 5 201.39824  21.158825  7.07 7.07 61.0 0     1
i 2 201.91989  20.11549   8.09 8.09 65.0 0.1   1
i 4 202.02423  19.906824  9.0  9.0  66.0 -0.1  1
i 3 200.77126  18.064034  7.02 7.02 66   -0.2  1
i 1 200.87689  17.852758  7.0  7.0  68   0.2   1
i 5 200.87689  17.852758  7.07 7.07 65   0     1
i 2 201.31706  16.972445  6.05 6.05 69   0.1   1
i 4 201.40509  16.796381  6.02 6.02 70   -0.1  1
i 6 192.24103  12.042689  8.09 8.09 78   0     1
i 3 180.53285  18.064034  7.0  7.0  66   -0.2  1
i 1 180.63847  17.852758  6.1  6.1  68   0.2   1
i 5 180.63847  17.852758  7.05 7.05 65   0     1
i 2 181.07866  16.972445  6.03 6.03 69   0.1   1
i 4 181.16667  16.796381  6.0  6.0  70   -0.1  1
i 3 36.166668  15.0       7.0  7.0  66   -0.2  1
i 1 36.254387  14.82456   6.1  6.1  68   0.2   1
i 5 36.254387  14.82456   7.05 7.05 65   0     1
i 2 36.619884  14.093566  6.03 6.03 69   0.1   1
i 4 36.692986  13.947368  6.0  6.0  70   -0.1  1
i 3 59.333332  16.0       7.0  7.0  66   -0.2  1
i 1 59.4269    15.812865  6.1  6.1  68   0.2   1
i 5 59.4269    15.812865  7.05 7.05 65   0     1
i 2 59.81676   15.033138  6.03 6.03 69   0.1   1
i 4 59.894737  14.877193  6.0  6.0  70   -0.1  1
i 3 12.333333  14.499999  7.0  7.0  66   -0.15 1
i 1 12.418128  14.330408  6.1  6.1  68   0.25  1
i 5 12.418128  14.330408  7.05 7.05 65   0.05  1
i 2 12.771442  13.62378   6.03 6.03 69   0.15  1
i 4 12.842105  13.482455  6.0  6.0  70   -0.05 1
i 3 97.5       16.0       7.0  7.0  66   -0.2  1
i 1 97.59357   15.812865  6.1  6.1  68   0.2   1
i 5 97.59357   15.812865  7.05 7.05 65   0     1
i 2 97.98343   15.033138  6.03 6.03 69   0.1   1
i 4 98.0614    14.877193  6.0  6.0  70   -0.1  1
i 3 160.16667  18.0       7.0  7.0  66   -0.2  1
i 1 160.27194  17.789473  6.1  6.1  68   0.2   1
i 5 160.27194  17.789473  7.05 7.05 65   0     1
i 2 160.71053  16.91228   6.03 6.03 69   0.1   1
i 4 160.79825  16.736841  6.0  6.0  70   -0.1  1
e
</CsScore>
</CsoundSynthesizer>
