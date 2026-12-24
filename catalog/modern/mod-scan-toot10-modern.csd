<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot10-modern.csd: Scanned Toot 10: Damping
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab11@global:i = ftgen(11, 0, 128, 7, 0, 30, 0, 2, 1, 2, 0, 30, 0, 30, 0, 2, -1, 2, 0, 30, 0)
Tab111@global:i = ftgen(111, 0, 128, 10, 1, 0, 0, 0, 1, 0, 0, 0, 1)
Tab1111@global:i = ftgen(1111, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab22@global:i = ftgen(22, 0, 128, -7, 1, 128, .9)
Tab222@global:i = ftgen(222, 0, 128, -7, 1, 128, .8)
Tab2222@global:i = ftgen(2222, 0, 128, -7, 1, 128, .6)
Tab3@global:i = ftgen(3, 0, 16384, -23, "128-string")
Tab33@global:i = ftgen(33, 0, 16384, -23, "128-stringcircular")
Tab333@global:i = ftgen(333, 0, 16384, -23, "128x8-cylinder")
Tab3333@global:i = ftgen(3333, 0, 16384, -23, "128x8-torus")
Tab33333@global:i = ftgen(33333, 0, 16384, -23, "128x8-grid")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 64, 2, 64, 0)
Tab44@global:i = ftgen(44, 0, 128, -7, 0, 64, 6, 64, 0)
Tab444@global:i = ftgen(444, 0, 128, -7, 0, 64, 12, 64, 0)
Tab4444@global:i = ftgen(4444, 0, 128, -7, 0, 64, 20, 64, 0)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab55@global:i = ftgen(55, 0, 128, -7, .01, 64, 1, 64, .01)
Tab555@global:i = ftgen(555, 0, 128, -7, 1, 128, .0001)
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)
Tab66@global:i = ftgen(66, 0, 128, -7, 0, 128, .02)
Tab666@global:i = ftgen(666, 0, 128, -7, .02, 128, 0)
Tab6666@global:i = ftgen(6666, 0, 128, -7, .01, 128, .01)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab8@global:i = ftgen(8, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)

instr 1
  disp:i = 0
  condfn:i = p7
  imasf:i = p8
  velf:i = p9
  spgmtrxf:i = p10
  cntrf:i = p11
  dampf:i = p12
  spgstf:k = line:k(p13, p3, p14)
  kmasf:k = line:k(p15, p3, p16)
  cntr:k = line:k(p17, p3, p18)
  scnrat:i = p19
  damp:k = line:k(p20, p3, p21)
  a0:a = a(0)
  // icondfn,iscnrat,ivelf,imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp, ilplkpos, irplkpos, kpos, kstrngth, ain, idisp, id
  scanu condfn, scnrat, velf, imasf, spgmtrxf, cntrf, dampf, kmasf, spgstf, cntr, damp, 0.4, 0.5, 0.5, 0, a0, disp, 1
  // scans    kamp,  kfreq, itrj, iid
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 1, 3)
  a1 = dcblock(a1)
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
// Initial Condition/State
// Initial Masses
// Dynamic Masses
// Spring matrix
// Centering Force
// Damping
// Initial Velocity
// Trajectory
// Pluck
// Sine wave
// DAMPING STUDY - DYNAMIC
i 1 0 2  80 7.00 1 1    2 6    3    4    5   .2 .2 2 2 .2  .2   .05 -.05 -.5
i 1 + .  80 7.07 1 1    2 6    3    4    55  .2 .2 2 2 1   3    .01 -.4  -.01
i 1 + 5  80 8.00 1 1    2 6    3    4    555 .2 .2 2 2 2   1    .1  -.1  -.01
i 1 + 2  80 7.00 1 11   2 66   33   44   5   .2 .2 2 2 .2  .4   .05 -.2  -.02
i 1 + .  80 7.07 1 11   2 66   33   44   55  .2 .2 2 2 .4  .8   .03 -.01 -.3
i 1 + 5  80 8.00 1 11   2 66   33   44   555 .2 .2 2 2 .3  .01  .01 -.04 -.2
i 1 + 2  80 7.00 1 111  2 666  333  444  5   .2 .2 2 2 .1  .2   .1  -.3  -.03
i 1 + .  80 7.07 1 111  2 666  333  444  55  .2 .2 2 2 .01 .2   .2  -.03 -.1
i 1 + 5  80 8.00 1 111  2 666  333  444  555 .2 .2 2 2 .5  .01  .02 -.2  -.05
i 1 + 2  80 7.00 1 1111 2 6666 3333 4444 5   .2 .2 2 2 .1  .3   .06 -.02 -.04
i 1 + .  80 7.07 1 1111 2 6666 3333 4444 55  .2 .2 2 2 .01 .02  .02 -.5  -.03
i 1 + 20 80 8.00 1 1111 2 6666 3333 4444 555 .2 .2 2 2 .1  .001 .1  -.01 -.4
e
</CsScore>
</CsoundSynthesizer>
