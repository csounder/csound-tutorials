<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-markley-modern.csd: Slow Scan
// Robert Markley. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab22@global:i = ftgen(22, 0, 128, -7, 1, 128, .9)
Tab2222@global:i = ftgen(2222, 0, 128, -7, 1, 128, .6)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128")
Tab33@global:i = ftgen(33, 0, 16384, -23, "circularstring-128")
Tab44@global:i = ftgen(44, 0, 128, -7, 0, 64, 6, 64, 0)
Tab444@global:i = ftgen(444, 0, 128, -7, 0, 64, 12, 64, 0)
Tab555@global:i = ftgen(555, 0, 128, -7, 1, 128, .0001)
Tab55@global:i = ftgen(55, 0, 128, -7, 1, 128, 1)
Tab66@global:i = ftgen(66, 0, 128, -7, 0, 128, .02)
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 128, 128)

instr 1
  mass:k = line:k(p11, p3, p12)
  centr:k = line:k(p14, p3, p15)
  damp:k = line:k(p17, p3, p18)
  pos:k = expon:k(p21, p3, p22)
  strngth:k = expon:k(p23, p3, p24)
  a0:a = a(0)
  // scanu init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif,  kcentr,  kdamp, ileft, iright, kpos,  kstrngth, ain, idisp, id
  scanu -1, p16, p10, p6, p7, p8, p9, mass, p13, centr, damp, p19, p20, pos, strngth, a0, 0, 1
  // ar scans kamp,      kfreq,      ifntraj, id
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 1)
  a1 = dcblock(a1)
  a1 = butterlp(a1, p27)
  env:k = linenr:k(1, p25, p26, 0.001)
  outall (a1 * env) / 2979
endin

// 1 2  3   4   5  6 7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
// mass sprgmtx cntrfc damp veloc --mass-- stiff --cntr-- scnrt --damp-- lpos rpos --pos-- --strgth-- atk dec cutoff
// i1 0  30  70 7.00 22  33  4 5 6 2 3 .001 .02 .6 .9 -.2 -.05 .5 .5 .9 .1 .005 .01 .001 5 750
</CsInstruments>
<CsScore>
// Initial condition
// Masses
// Spring matrices
// Centering force
// Damping
// Initial velocity
// Trajectories
// 1 2  3   4   5  6 7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27
// mass sprgmtx cntrfc damp veloc --mass-- stiff --cntr-- scnrt --damp-- lpos rpos --pos-- --strgth-- atk dec cutoff
i 1 0  16 70 6.00 2    33 44  555 66 .75 1.5 .001 .02 .6 .9  -.2  -.05 .5 .5 1 .1 .05  .001 .001 5
    750
i 1 5  11 80 8.10 2222 3  444 555 66 5   8   1    .7  .4 .45 -.2  -.05 .5 .5 1 .1 .005 .001 .001 5
    2500
i 1 7  9  83 8.03 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 9  7  85 8.07 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 20 6  83 8.03 2222 3  444 555 66 5   8   .5   .7  .4 .45 -.2  -.05 .5 .5 1 .1 .005 .001 .001 1.5
    2500
i 1 20 6  83 8.07 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 20 6  85 8.10 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 23 15 70 6.00 2    33 44  555 66 .75 1.5 .001 .02 .6 .9  -.2  -.05 .5 .5 1 .1 .05  .001 1    4
    750
i 1 26 6  83 8.06 2222 3  444 555 66 10  8   .5   .7  .4 .45 -.02 -.05 .5 .5 1 .1 .005 .001 .001 2
    2500
i 1 26 6  83 8.08 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 26 6  85 9.00 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 32 6  83 8.03 2222 3  444 555 66 10  8   1    .7  .4 .45 -.02 -.05 .5 .5 1 .1 .005 .001 .001 4
    2500
i 1 32 6  83 8.10 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 32 6  80 9.00 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 40 3  83 8.03 2222 3  444 555 66 5   8   1    .7  .4 .45 -.2  -.05 .5 .5 1 .1 .005 .001 .001 1.5
    2500
i 1 40 .  83 8.10 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 40 .  80 9.00 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 43 3  83 8.06 2222 3  444 555 66 5   8   1    .7  .4 .45 -.2  -.05 .5 .5 1 .1 .005 .001 .001 1.5
    2500
i 1 43 .  83 8.08 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 43 .  80 9.00 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 46 6  83 8.03 2222 3  444 555 66 5   8   1    .7  .4 .45 -.2  -.05 .5 .5 1 .1 .005 .001 .001 4
    2500
i 1 46 .  83 8.10 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 46 .  80 9.00 .    .  .   .   .  .   .   .    .   .  .   .    .    .  .  . .  .    .    .    .
    .
i 1 55 10 70 6.00 2    33 44  555 66 .75 1.5 .001 .02 .6 .9  -.2  -.05 .5 .5 1 .1 .05  .001 1    5
    750
e
</CsScore>
</CsoundSynthesizer>
