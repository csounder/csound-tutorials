<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-stem-modern.csd: Emonster
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// stereo in of emonster
// i1 0 dur file skip lp1 lp2 lp3 lp4 lp5 lp6 rvt gain
instr 1
  file:i = p4
  skip:i = p5
  lp1:i = 1./p6
  lp2:i = 1./p7
  lp3:i = 1./p8
  lp4:i = 1./p9
  lp5:i = 1./p10
  lp6:i = 1./p11
  rvt:i = p12
  atk:i = 0.01
  idk:i = 0.05
  sust:i = p3 - (atk + idk)
  igain:i = 0.25 * p13
  ia:i = 0.02
  is:i = p3 - (2 * ia)

  env:k = linseg:k(0, atk, igain, sust, igain, idk, 0)
  clean:k = linseg:k(0, ia, 1, is, 1, ia, 0)
  in1:a, in2:a soundin "beat1.aif", skip
  in1 = in1 * clean
  in2 = in2 * clean
  echo1:a = comb(in1, rvt, lp1)
  echo2:a = comb(in2, rvt, lp2)
  echo1 = echo1 + in1
  echo2 = echo2 + in2
  echo3:a = comb(echo1, rvt, lp3)
  echo4:a = comb(echo1, rvt, lp4)
  echo5:a = comb(echo2, rvt, lp5)
  echo6:a = comb(echo2, rvt, lp6)
  out1:a = (echo1 + echo3 + echo5) * env
  out2:a = (echo2 + echo4 + echo6) * env
  outs out1, out2
endin
</CsInstruments>
<CsScore>
// i1 0 dur file skip lp1 lp2 lp3 lp4 lp5 lp6 rvt gain

i 1 0 22 1 0 15 71.33 433 300 27.3 190.1 .5 1.0
</CsScore>
</CsoundSynthesizer>
