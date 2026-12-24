<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-toot13-modern.csd: Scanned Toot 13: Sound Shakes the String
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
Tab3@global:i = ftgen(3, 0, 16384, -23, "128-string")
Tab33@global:i = ftgen(33, 0, 16384, -23, "128-stringcircular")
Tab333@global:i = ftgen(333, 0, 16384, -23, "128x8-cylinder")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 64, 2, 64, 0)
Tab44@global:i = ftgen(44, 0, 128, -7, 0, 64, 6, 64, 0)
Tab444@global:i = ftgen(444, 0, 128, -7, 0, 64, 12, 64, 0)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab55@global:i = ftgen(55, 0, 128, -7, .01, 64, 1, 64, .01)
Tab555@global:i = ftgen(555, 0, 128, -7, 1, 128, .0001)
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)
Tab66@global:i = ftgen(66, 0, 128, -7, 0, 128, .02)
Tab666@global:i = ftgen(666, 0, 128, -7, .02, 128, 0)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)
Tab8@global:i = ftgen(8, 0, 128, 7, 0, 60, 0, 2, 1, 2, 0, 60, 0)
Tab9@global:i = ftgen(9, 0, 1024, 10, 1)

strset 100, "samp_fox.aif"
strset 101, "samp_hellorcb.aif"
strset 102, "samp_whiteNoise.aif"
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
  lplkpos:i = p22
  rplkpos:i = p23
  isoundin:i = p24
  a0:a = soundin(isoundin)
  a0 = a0 * 32768
  // icondfn,iscnrat,ivelf,imasf, ispgmtrxf, icntrf, idampf, kmasf, kspgstf, kcntr, kdamp,ilplkpos,irplkpos, kpos, kstrngth, ain, idisp, id
  scanu condfn, scnrat, velf, imasf, spgmtrxf, cntrf, dampf, kmasf, spgstf, cntr, damp, lplkpos, rplkpos, 0, 0, a0 / 26000, disp, 1
  // scans    kamp,  kfreq, itrj, iid
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 1)
  a1 = dcblock(a1)
  env:k = linen:k(1, 0.03, p3, 0.2)
  outall (a1 * env) / 105703
endin
</CsInstruments>
<CsScore>
// Initial Condition/State
// Initial Masses
// Spring matrix
// Centering Force
// Damping
// Initial Velocity
// Trajectory
// Pluck
// Sine wave
// INPUT STUDY
i 1 0 1 80 9.00 1 1    2   6   3   4   5   .2 .2 2 2 .2 .4  .05 -.2  -.02 .1 .5 100
i 1 + . 80 8.07 1 -1   22  66  33  44  55  .2 .2 2 2 .3 .01 .01 -.04 -.2  .5 .4 100
i 1 + . 80 8.00 1 1111 2   6   3   4   5   .2 .2 2 2 .1 .2  .1  -.3  -.03 .9 .1 100
i 1 + . 80 7.07 1 111  22  66  33  44  55  .2 .2 2 2 .5 .01 .02 -.2  -.05 .2 .1 100
i 1 + 3 80 7.00 1 -11  222 666 333 444 555 .2 .3 2 1 .3 .1  .05 -.02 -.2  .1 .5 100
i 1 + 1 80 9.00 1 1    2   6   3   4   5   .2 .2 2 2 .2 .4  .05 -.2  -.02 .1 .5 101
i 1 + . 80 8.07 1 -1   22  66  33  44  55  .2 .2 2 2 .3 .01 .01 -.04 -.2  .5 .4 101
i 1 + . 80 8.00 1 1111 2   6   3   4   5   .2 .2 2 2 .1 .2  .1  -.3  -.03 .9 .1 101
i 1 + . 80 7.07 1 111  22  66  33  44  55  .2 .2 2 2 .5 .01 .02 -.2  -.05 .2 .1 101
i 1 + 3 80 7.00 1 -11  222 666 333 444 555 .2 .3 2 1 .3 .1  .05 -.02 -.2  .1 .5 101
i 1 + 1 80 9.00 1 1    2   6   3   4   5   .2 .2 2 2 .2 .4  .05 -.2  -.02 .1 .5 102
i 1 + . 80 8.07 1 -1   22  66  33  44  55  .2 .2 2 2 .3 .01 .01 -.04 -.2  .5 .4 102
i 1 + . 80 8.00 1 1111 2   6   3   4   5   .2 .2 2 2 .1 .2  .1  -.3  -.03 .9 .1 102
i 1 + . 80 7.07 1 111  22  66  33  44  55  .2 .2 2 2 .5 .01 .02 -.2  -.05 .2 .1 102
i 1 + 6 80 7.00 1 -11  222 666 333 444 555 .2 .3 2 1 .3 .1  .05 -.02 -.2  .1 .5 102
e
</CsScore>
</CsoundSynthesizer>
