<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-lorenz3-modern.csd: Lorenz Attractor in Stereo
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// lorenz attractor
instr 1
  ax:a init p5
  ay:a init p6
  az:a init p7
  as:a init p8
  ar:a init p9
  ab:a init p10
  ah:a init p11
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  xnew:a = ax + ah * as * (ay - ax)
  ynew:a = ay + ah * (-ax * az + ar * ax - ay)
  znew:a = az + ah * (ax * ay - ab * az)
  ax = xnew
  ay = ynew
  az = znew
  outs ax * ampenv, ay * ampenv
endin
</CsInstruments>
<CsScore>
t 0 400
//  Start Dur Amp   X  Y  Z  S  R  B     h
i 1 0     8   .0183 .6 .6 .6 10 28 2.667 .01
i 1 +     .   .0183 .6 .6 .6 22 28 2.667 .01
i 1 .     .   .0183 .6 .6 .6 32 28 2.667 .01
</CsScore>
</CsoundSynthesizer>
