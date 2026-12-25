<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-red-wheel-modern.csd: Red Wheel
// Ted Pease. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "redwheel.aif", .55, 4, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 65536, 1, "redwheel.aif", 0, 4, 1)
Tab5@global:i = ftgen(5, 0, 8192, 10, 1)

instr 1
  env1:k = line:k(1, 0.5, 0)
  sig1:a = oscil:a(0.305 * env1, 200, 5)
  outs sig1, sig1
endin

instr 5         // "red wheel"
  dur:i = p3
  i1:i = 0.0916 // xamp
  i2:i = 50     // ivoice
  i3:i = 4      // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 1      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0      // igskip
  i9:i = 0      // igskip_os
  i10:i = 1.47  // ilength
  k11:k = 0.02  // kgap -gap in sec
  i12:i = 5     // igap_os -offset %
  k13:k = 0.005 // kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.5   // iseed
  i17a:i = 0.51
  i18:i = 1     // ipitch1
  i19:i = 2     // envelope ftable

  kenv1:k = oscil:k(0.004, 1, 5)
  env2:k = oscil:k(0.004, 1.1, 5)
  k11a:k = k11 + kenv1
  k11b:k = k11 + env2
  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11a, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11b, i12, k13, i14, i15, i16, i17a, i18, i19)
  aenv1:a = linseg:a(0, 5, 1)
  outs sig1 * aenv1, sig2 * aenv1
endin

instr 16        // "red wheel"
  dur:i = p3
  i1:i = 0.0366 // xamp
  i2:i = 50     // ivoice
  i3:i = 8      // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 1      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0      // igskip
  i9:i = 0      // igskip_os
  i10:i = 1.46  // ilength
  k11:k = 0.002 // kgap -gap in sec
  i12:i = 10    // igap_os -offset %
  k13:k = 0.002 // kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.5   // iseed
  i17a:i = 0.51
  i18:i = 0.5   // ipitch1
  i19:i = 2     // envelope ftable

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)
  env1:a = linseg:a(1, 0.25, 1, 0.1, 0)
  outs sig1 * env1, sig2 * env1
endin

instr 6         // long noise
  dur:i = p3
  i1:i = 0.122  // xamp
  i2:i = 80     // ivoice
  i3:i = 0.25   // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 1      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.146  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.181 // ilength
  k11:k = 0.05  // kgap -gap in sec
  i12:i = 100   // igap_os -offset %
  // k13           =         .03       ;kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.5   // iseed
  i17a:i = 0.63
  i18:i = 1     // ipitch1
  i19:i = 2     // envelope ftable

  k13:k = linseg:k(0.0001, dur / 3, 0.03, dur * (2 / 3), 0.0001)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)
  env1:a = linseg:a(0, 0.05, 0.5, (dur - 0.05) / 2, 1, (dur - 0.05) / 2, 0.5)
  outs sig1 * env1, sig2 * env1
endin

instr 7         // eighth note pops
  dur:i = p3    // qurter = .428571 eighth = .2142857 sixteenth = .1071428
  i1:i = 0.0305 // xamp
  i2:i = 50     // ivoice
  i3:i = 3      // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.55   // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.936 // ilength
  k11:k = 0.2142857 // kgap -gap in sec
  i12:i = 0     // igap_os -offset %
  k13:k = 0.002 // kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.5   // iseed
  i18:i = 1     // ipitch1
  // envelope ftable

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18)
  env1:a = linseg:a(0, dur, 1)
  outs sig1 * env1, sig1 * env1
endin

instr 11        // EIGHTH NOTE POPS w/o fade in
  dur:i = p3    // qurter = .428571 eighth = .2142857 sixteenth = .1071428
  i1:i = 0.0244 // xamp
  i2:i = 50     // ivoice
  i3:i = 3      // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.55   // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.936 // ilength
  k11:k = 0.2142857 // kgap -gap in sec
  i12:i = 0     // igap_os -offset %
  k13:k = 0.002 // kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.5   // iseed
  i18:i = 1     // ipitch1
  // envelope ftable

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18)
  env1:a = linseg:a(1, dur, 1)
  outs sig1 * env1, sig1 * env1
endin

instr 13        // sixteenth note pops
  dur:i = p3    // qurter = .428571 eighth = .2142857 sixteenth = .1071428
  i1:i = 0.0458 // xamp
  i2:i = 50     // ivoice
  i3:i = 3      // iratio -pointer speed
  i4a:i = 1     // imode -+forward -backward
  i4b:i = -1
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.55   // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.936 // ilength
  k11:k = 0.1071428 // kgap -gap in sec
  i12:i = 0     // igap_os -offset %
  k13:k = 0.002 // kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.5   // iseed
  i18:i = 1     // ipitch1
  // envelope ftable

  k13a:k = line:k(0.002, dur, 0.01)

  sig1:a = granule(i1, i2, i3, i4a, i5, i6, i7, i8, i9, i10, k11, i12, k13a, i14, i15, i16, i17, i18)
  sig2:a = granule(i1, i2, i3, i4b, i5, i6, i7, i8, i9, i10, k11, i12, k13a, i14, i15, i16, i17, i18)
  env1:a = linseg:a(0, dur, 1)
  outs sig1 * env1, sig2 * env1
endin

instr 8         // (i don't want to take the time to figure out how
  // to insert silence right now)
  sig1:a = oscil:a(0, 1, 5)
  outs sig1, sig1
endin

instr 9         // piggy bass
  dur:i = p3
  i1:i = p4     // xamp
  i2:i = 10     // ivoice
  i3:i = 1      // iratio -pointer speed
  i4:i = -1     // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  k11:k = 0.015 // kgap -gap in sec
  i12:i = 0     // igap_os -offset %
  k13:k = 0.01  // kgsize
  i14:i = 3     // igsize_os -offset %
  i15:i = 10    // iattack -attack, % of grain size
  i16:i = 10    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.43
  i18:i = p5    // ipitch1
  i19:i = 2     // envelope ftable

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)
  env1:a = linseg:a(1, 0.2, 0.1, 0.2, 0)
  outs sig1 * env1, sig1 * env1
endin

instr 17        // PIGGY LOW BASS w/repeating high "ed"
  dur:i = p3
  i1:i = 0.0336 // xamp
  i2:i = 20     // ivoice
  i3:i = 0.5    // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  k11:k = 0.002 // kgap -gap in sec
  i12:i = 20    // igap_os -offset %
  k13:k = 0.02  // kgsize
  i14:i = 3     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.53
  i18:i = 0.2   // ipitch1
  i19:i = 2     // envelope ftable

  i3b:i = 1
  // k11b          =         .002           ;kgap
  i12b:i = 0    // igap_os
  // k13b          =         .05            ;kgsize
  // i14b          =         0              ;kgsize_os
  i18b:i = 2    // ipitch1

  k13b:k = line:k(0.06, dur, 0.02)

  k11b:k = linseg:k(0, 0.5, 0, 3, 0.02)
  k14b:k = linseg:k(0, 0.5, 0, 3, 100)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)

  env2:a = linseg:a(0, 1, 1)

  env4:k = line:k(80, dur, 3)
  env3:k = oscil:k(0.0244, env4, 5)

  sig1b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17, i18b, i19)
  sig2b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17a, i18b, i19)

  env5:k = line:k(1, dur, 0)

  env6:k = linseg:k(1, dur / 4, 0.25, dur / 4, 1, dur / 4, 0.25)
  env7:k = linseg:k(0.25, dur / 4, 1, dur / 4, 0.25, dur / 4, 1)

  env1:a = linseg:a(0, 0.03, 1, 1, 0)
  a1:a = env1 * sig1 + env2 * sig1b
  a2:a = env1 * sig2 + env2 * sig2b
  outs a1 * env5 * env6, a2 * env5 * env7
endin

instr 22        // PIGGY LOW BASS w/repeating high "ed"
  dur:i = p3
  i1:i = 0.0397 // xamp
  i2:i = 20     // ivoice
  i3:i = 0.5    // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  k11:k = 0.002 // kgap -gap in sec
  i12:i = 20    // igap_os -offset %
  k13:k = 0.02  // kgsize
  i14:i = 3     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.53
  i18:i = 0.2   // ipitch1
  i19:i = 2     // envelope ftable

  i3b:i = 1
  // k11b          =         .002           ;kgap
  i12b:i = 0    // igap_os
  // k13b          =         .05            ;kgsize
  // i14b          =         0              ;kgsize_os
  i18b:i = 2    // ipitch1

  k13b:k = line:k(0.06, dur, 0.02)

  k11b:k = linseg:k(0, 0.5, 0, 3, 0.02)
  k14b:k = linseg:k(0, 0.5, 0, 3, 100)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)

  env2:a = linseg:a(0, 1, 1)

  env4:k = line:k(80, dur, 3)
  env3:k = oscil:k(0.0244, env4, 5)

  sig1b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17, i18b, i19)
  sig2b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17a, i18b, i19)

  env5:k = line:k(1, dur, 0)

  env6:k = linseg:k(1, dur / 4, 0.25, dur / 4, 1, dur / 4, 0.25)
  env7:k = linseg:k(0.25, dur / 4, 1, dur / 4, 0.25, dur / 4, 1)

  env1:a = linseg:a(0, 0.03, 1, 1, 0)
  a1:a = env1 * sig1 + env2 * sig1b
  a2:a = env1 * sig2 + env2 * sig2b
  outs a1 * env5 * env6, a2 * env5 * env7
endin

instr 10        // long noise pans right to left
  dur:i = p3
  i1:i = 0.107  // xamp
  i2:i = 80     // ivoice
  i3:i = 0.25   // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 1      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.160  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.181 // ilength
  k11:k = 0.05  // kgap -gap in sec
  i12:i = 100   // igap_os -offset %
  // k13           =         .03                 ;kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.5   // iseed
  i17a:i = 0.5
  i18:i = 1     // ipitch1
  i19:i = 2     // envelope ftable

  k13:k = linseg:k(0.0001, dur, 0.03)
  k13a:k = linseg:k(0.03, dur, 0.0001)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13a, i14, i15, i16, i17a, i18, i19)
  env1:a = linseg:a(0, dur / 2, 1, dur / 2, 0.25)
  outs sig1 * env1, sig2 * env1
endin

instr 12        // high ptiched attack
  dur:i = p3
  i1:i = 0.061  // xamp
  i2:i = 80     // ivoice
  i3:i = 2      // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 4      // ipshift
  i8:i = 1.11   // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.37  // ilength
  k11:k = 0.05  // kgap -gap in sec
  i12:i = 50    // igap_os -offset %
  k13:k = 0.03  // kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.47  // iseed
  i17a:i = 0.32
  i18:i = 1.3   // ipitch1
  i19:i = 5.89
  i20:i = 3.65
  i21:i = 4.2
  // envelope ftable

  k11a:k = expseg:k(0.001, dur, 0.1)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11a, i12, k13, i14, i15, i16, i17, i18, i19, i20, i21)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11a, i12, k13, i14, i15, i16, i17a, i18, i19, i20, i21)
  env1:a = linseg:a(1, 0.1, 0.5, dur - 0.1, 0)
  outs sig1 * env1, sig2 * env1
endin

instr 14        // high ptiched attack
  dur:i = p3
  i1:i = 0.061  // xamp
  i2:i = 80     // ivoice
  i3:i = 2      // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 4      // ipshift
  i8:i = 1.11   // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.37  // ilength
  k11:k = 0.05  // kgap -gap in sec
  i12:i = 50    // igap_os -offset %
  k13:k = 0.03  // kgsize
  i14:i = 0     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.47  // iseed
  i17a:i = 0.32
  i18:i = 1.3   // ipitch1
  i19:i = 5.89
  i20:i = 3.65
  i21:i = 4.2
  // envelope ftable

  k11a:k = expseg:k(0.001, dur, 0.1)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11a, i12, k13, i14, i15, i16, i17, i18, i19, i20, i21)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11a, i12, k13, i14, i15, i16, i17a, i18, i19, i20, i21)
  env1:a = linseg:a(1, 0.1, 0.5, dur - 0.1, 0)
  outs sig1 * env1, sig2 * env1
endin

instr 19        // repeating high "ed"
  dur:i = p3

  i2:i = 20     // ivoice
  i3:i = 0.75   // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  // k11           =         .002                ;kgap          -gap in sec
  i12:i = 50    // igap_os -offset %
  // k13           =         .02                 ;kgsize
  k14:k = 100   // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.53
  i18:i = 1.5   // ipitch1
  i19:i = 2     // envelope ftable

  k13:k = line:k(0.1, dur, 0.02)

  k11:k = linseg:k(0, 0.5, 0, 3, 0.02)
  k14 = linseg:k(0, 25, 0, 3, 100)

  env2:a = linseg:a(0, 1, 1)

  env4:k = line:k(80, dur, 3)
  env3:k = oscil:k(0.0244, env4, 5)

  sig1:a = granule(0.0916 + env3, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i(k14), i15, i16, i17, i18, i19)
  sig2:a = granule(0.0916 + env3, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i(k14), i15, i16, i17a, i18, i19)

  env8:k = linseg:k(1, dur / 6, 0.25, dur / 6, 1, dur / 6, 0.25, dur / 6, 1, dur / 6, 0.25, dur / 6, 1)
  env7:k = linseg:k(0.25, dur / 6, 1, dur / 6, 0.25, dur / 6, 1, dur / 6, 0.25, dur / 6, 1, dur / 6, 0.25)

  env6:k = linseg:k(0, dur / 2, 1, dur / 2, 0.5)

  env1:a = linseg:a(0, 0.03, 1, 1, 0)
  a1:a = sig1
  a2:a = sig2
  outs a1 * env6 * env7, a2 * env6 * env8
endin

instr 20        // foghorn
  dur:i = p3
  i1:i = 0.0366 // xamp
  i2:i = 80     // ivoice
  i3:i = 20     // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 4      // ipshift
  i8:i = 1.176  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.2   // ilength (.93)
  k11:k = 0.05  // kgap -gap in sec
  i12:i = 50    // igap_os -offset %
  k13:k = 0.1   // kgsize
  i14:i = 20    // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.47  // iseed
  i17a:i = 0.32
  i18:i = 1.1   // ipitch1
  i19:i = 1
  i20:i = 0.9
  i21:i = 1

  i18b:i = 0.5
  i19b:i = 0.5
  i20b:i = 0.5
  i21b:i = 0.5
  // envelope ftable

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19, i20, i21)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19, i20, i21)
  sig3:a = granule(i1 + 0.0305, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18b, i19b, i20b, i21b)
  sig4:a = granule(i1 + 0.0305, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18b, i19b, i20b, i21b)

  kenv1:k = line:k(1, dur, 0)
  env2:k = line:k(0, dur, 1)

  a1:a = sig1 * kenv1
  a2:a = sig2 * kenv1
  a3:a = sig3 * env2
  a4:a = sig4 * env2

  aenv1:a = linseg:a(0, 0.1, 1, dur - 0.2, 0.5, 0.1, 0)
  outs (a3 + a1) * aenv1, (a4 + a2) * aenv1
endin

instr 21        // end foghorn
  dur:i = p3
  i1:i = 0.244  // xamp
  i2:i = 20     // ivoice
  i3:i = 20     // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 4      // ipshift
  i8:i = 1.176  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.093 // ilength
  k11:k = 0.05  // kgap -gap in sec
  i12:i = 50    // igap_os -offset %
  k13:k = 0.2   // kgsize
  i14:i = 50    // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.47  // iseed
  i17a:i = 0.32
  i18:i = 1.1   // ipitch1
  i19:i = 1
  i20:i = 0.9
  i21:i = 1

  i18b:i = 0.5
  i19b:i = 0.5
  i20b:i = 0.5
  i21b:i = 0.5

  i18c:i = 0.25
  i19c:i = 0.25
  i20c:i = 0.25
  i21c:i = 0.25

  // envelope ftable

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19, i20, i21)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19, i20, i21)
  sig3:a = granule(i1 + 0.0305, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18b, i19b, i20b, i21b)
  sig4:a = granule(i1 + 0.0305, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18b, i19b, i20b, i21b)
  sig5:a = granule(i1 + 0.0305, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18c, i19c, i20c, i21c)
  sig6:a = granule(i1 + 0.0305, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18c, i19c, i20c, i21c)

  env1:k = linseg:k(1, dur / 3, 0, dur / 3, 0, dur / 3, 0)
  env2:k = linseg:k(0, dur / 3, 1, dur / 3, 0, dur / 3, 0)
  env3:k = linseg:k(0, dur / 3, 0, dur / 3, 1, dur / 3, 1)

  a1:a = sig1 * env1
  a2:a = sig2 * env1
  a3:a = sig3 * env2
  a4:a = sig4 * env2
  a5:a = sig5 * env3
  a6:a = sig6 * env3

  env1 = linseg:k(0.25, 1, 1, dur - 6, 1, 5, 0)
  outs (a5 + a3 + a1) * env1, (a6 + a4 + a2) * env1
endin

instr 23        // says "red wheel"
  idur:i = p3
  amp:i = 0.366
  dens:i = 50
  trans:i = 1
  spd:i = p4
  oct:k = 0
  band:k = 0
  ris:k = 0.02
  kdur:k = 0.04
  dec:k = 0.02
  olaps:i = 20
  fna:i = 1
  fnb:i = 2
  totdur:i = idur
  iphs:i = 0
  tmode:i = 1

  i1:i = sr / ftlen(fna)
  spd2:a = phasor:a(i1 * spd)
  sig1:a = fog(amp, dens, trans, spd2, oct, band, ris, kdur, dec, olaps, fna, fnb, totdur, iphs, tmode)
  outs sig1, sig1
endin

instr 24        // PIGGY LOW BASS w/repeating high "ed"
  dur:i = p3
  i1:i = 0.0397 // xamp
  i2:i = 20     // ivoice
  i3:i = 0.5    // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  k11:k = 0.002 // kgap -gap in sec
  i12:i = 20    // igap_os -offset %
  k13:k = 0.02  // kgsize
  i14:i = 3     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.53
  i18:i = 0.2   // ipitch1
  i19:i = 2     // envelope ftable

  i3b:i = 1
  // k11b          =         .002                ;kgap
  i12b:i = 0    // igap_os
  // k13b          =         .05                 ;kgsize
  // i14b          =         0                   ;kgsize_os
  i18b:i = 2    // ipitch1

  k13b:k = line:k(0.06, dur, 0.02)

  k11b:k = linseg:k(0, 0.5, 0, 3, 0.02)
  k14b:k = linseg:k(0, 0.5, 0, 3, 100)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)

  env2:a = linseg:a(0, 1, 1)

  env4:k = line:k(80, dur, 3)
  env3:k = oscil:k(0.0244, env4, 5)

  sig1b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17, i18b, i19)
  sig2b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17a, i18b, i19)

  env5:k = line:k(1, dur, 0)

  env6:k = linseg:k(1, dur / 4, 0.25, dur / 4, 1, dur / 4, 0.25)
  env7:k = linseg:k(0.25, dur / 4, 1, dur / 4, 0.25, dur / 4, 1)

  env1:a = linseg:a(0, 0.03, 1, 1, 0)
  a1:a = env1 * sig1 + env2 * sig1b
  a2:a = env1 * sig2 + env2 * sig2b
  outs a1 * env5 * env6, a2 * env5 * env7
endin

instr 25        // piggy low bass w/repeating high "ed"
  dur:i = p3
  i1:i = 0.0397 // xamp
  i2:i = 20     // ivoice
  i3:i = 0.5    // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  k11:k = 0.002 // kgap -gap in sec
  i12:i = 20    // igap_os -offset %
  k13:k = 0.02  // kgsize
  i14:i = 3     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.53
  i18:i = 0.2   // ipitch1
  i19:i = 2     // envelope ftable

  i3b:i = 1
  // k11b          =         .002                ;kgap
  i12b:i = 0    // igap_os
  // k13b          =         .05                 ;kgsize
  // i14b          =         0                   ;kgsize_os
  i18b:i = 2    // ipitch1

  k13b:k = line:k(0.06, dur, 0.02)

  k11b:k = linseg:k(0, 0.5, 0, 3, 0.02)
  k14b:k = linseg:k(0, 0.5, 0, 3, 100)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)

  env2:a = linseg:a(0, 1, 1)

  env4:k = line:k(80, dur, 3)
  env3:k = oscil:k(0.0244, env4, 5)

  sig1b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17, i18b, i19)
  sig2b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17a, i18b, i19)

  env5:k = line:k(1, dur, 0)

  env6:k = linseg:k(1, dur / 4, 0.25, dur / 4, 1, dur / 4, 0.25)
  env7:k = linseg:k(0.25, dur / 4, 1, dur / 4, 0.25, dur / 4, 1)

  env1:a = linseg:a(0, 0.03, 1, 1, 0)
  a1:a = env1 * sig1 + env2 * sig1b
  a2:a = env1 * sig2 + env2 * sig2b
  outs a1 * env5 * env6, a2 * env5 * env7
endin

instr 26        // piggy low bass w/repeating high "ed"
  dur:i = p3
  i1:i = 0.0397 // xamp
  i2:i = 20     // ivoice
  i3:i = 0.5    // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  k11:k = 0.002 // kgap -gap in sec
  i12:i = 20    // igap_os -offset %
  k13:k = 0.02  // kgsize
  i14:i = 3     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.53
  i18:i = 0.2   // ipitch1
  i19:i = 2     // envelope ftable

  i3b:i = 1
  // k11b          =         .002                ;kgap
  i12b:i = 0    // igap_os
  // k13b          =         .05                 ;kgsize
  // i14b          =         0                   ;kgsize_os
  i18b:i = 2    // ipitch1

  k13b:k = line:k(0.06, dur, 0.02)

  k11b:k = linseg:k(0, 0.5, 0, 3, 0.02)
  k14b:k = linseg:k(0, 0.5, 0, 3, 100)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)

  env2:a = linseg:a(0, 1, 1)

  env4:k = line:k(80, dur, 3)
  env3:k = oscil:k(0.0244, env4, 5)

  sig1b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17, i18b, i19)
  sig2b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17a, i18b, i19)

  env5:k = line:k(1, dur, 0)

  env6:k = linseg:k(1, dur / 4, 0.25, dur / 4, 1, dur / 4, 0.25)
  env7:k = linseg:k(0.25, dur / 4, 1, dur / 4, 0.25, dur / 4, 1)

  env1:a = linseg:a(0, 0.03, 1, 1, 0)
  a1:a = env1 * sig1 + env2 * sig1b
  a2:a = env1 * sig2 + env2 * sig2b
  outs a1 * env5 * env6, a2 * env5 * env7
endin

instr 27        // PIGGY LOW BASS w/repeating high "ed"
  dur:i = p3
  i1:i = 0.0397 // xamp
  i2:i = 20     // ivoice
  i3:i = 0.5    // iratio -pointer speed
  i4:i = 1      // imode -+forward -backward
  i5:i = 0      // ithd -threshold value
  i6:i = 4      // ifn -source ftable
  i7:i = 1      // ipshift
  i8:i = 0.714  // igskip
  i9:i = 0      // igskip_os
  i10:i = 0.427 // ilength
  k11:k = 0.002 // kgap -gap in sec
  i12:i = 20    // igap_os -offset %
  k13:k = 0.02  // kgsize
  i14:i = 3     // igsize_os -offset %
  i15:i = 50    // iattack -attack, % of grain size
  i16:i = 50    // idecay -decay, % of grain size
  i17:i = 0.43  // iseed
  i17a:i = 0.53
  i18:i = 0.2   // ipitch1
  i19:i = 2     // envelope ftable

  i3b:i = 1
  // k11b          =         .002                ;kgap
  i12b:i = 0    // igap_os
  // k13b          =         .05                 ;kgsize
  // i14b          =         0                   ;kgsize_os
  i18b:i = 2    // ipitch1

  k13b:k = line:k(0.06, dur, 0.02)

  k11b:k = linseg:k(0, 0.5, 0, 3, 0.02)
  k14b:k = linseg:k(0, 0.5, 0, 3, 100)

  sig1:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17, i18, i19)
  sig2:a = granule(i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, k11, i12, k13, i14, i15, i16, i17a, i18, i19)

  env2:a = linseg:a(0, 1, 1)

  env4:k = line:k(80, dur, 3)
  env3:k = oscil:k(0.0244, env4, 5)

  sig1b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17, i18b, i19)
  sig2b:a = granule(0.0305 + env3, i2, i3b, i4, i5, i6, i7, i8, i9, i10, k11b, i12b, k13b, i(k14b), i15, i16, i17a, i18b, i19)

  env5:k = line:k(1, dur, 0)

  env6:k = linseg:k(1, dur / 4, 0.25, dur / 4, 1, dur / 4, 0.25)
  env7:k = linseg:k(0.25, dur / 4, 1, dur / 4, 0.25, dur / 4, 1)

  env1:a = linseg:a(0, 0.03, 1, 1, 0)
  a1:a = env1 * sig1 + env2 * sig1b
  a2:a = env1 * sig2 + env2 * sig2b
  outs a1 * env5 * env6, a2 * env5 * env7
endin
</CsInstruments>
<CsScore>
t 0 60

i 23 0   .94 1
i 8  .94 2

s
t 0 140

i 7  1  32
i 11 33 4.06

i 6 0 37.06

i 5 15 22.06
e
</CsScore>
</CsoundSynthesizer>
