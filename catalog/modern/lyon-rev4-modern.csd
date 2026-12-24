<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev4-modern.csd: Reverb with Four Faders
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// 2in 2out
// i1 0 dur file skip iorig cmbgain alpassgain tapgain globalgain

instr 1
  combgain:i = p7
  alpassgain:i = p8
  tapgain:i = p9
  globgain:i = p10
  rvt:i = 1.7
  file:i = p4
  skip:i = p5
  orig:i = p6
  rev:i = 1.-orig
  lp1a:i = 1 / 11.1235
  lp1b:i = 1 / 14.3716
  lp1c:i = 1 / 17.691
  lp2a:i = 1 / 13.5271
  lp2b:i = 1 / 15.5351
  lp2c:i = 1 / 19.1173
  patk:i = 0.2
  psust:i = p3 - patk

  a1:a, a2:a soundin "beat1.aif", skip
  ddl1:a delayr 0.2
  tap1a:a = deltap(0.007)
  tap1b:a = deltap(0.011)
  tap1c:a = deltap(0.023)
  tap1d:a = deltap(0.047)
  tap1e:a = deltap(0.061)
  tap1f:a = deltap(0.079)
  tap1g:a = deltap(0.093)
  delayw a1
  ddl2:a delayr 0.2
  tap2a:a = deltap(0.005)
  tap2b:a = deltap(0.013)
  tap2c:a = deltap(0.027)
  tap2d:a = deltap(0.043)
  tap2e:a = deltap(0.071)
  tap2f:a = deltap(0.083)
  tap2g:a = deltap(0.107)
  delayw a2
  tap1a = tap1a * 0.9
  tap1b = tap1b * 0.8
  tap1c = tap1c * 0.7
  tap1d = tap1d * 0.6
  tap1e = tap1e * 0.5
  tap1f = tap1f * 0.4
  tap1g = tap1g * 0.3
  tap2a = tap2a * 0.9
  tap2b = tap2b * 0.8
  tap2c = tap2c * 0.7
  tap2d = tap2d * 0.6
  tap2e = tap2e * 0.5
  tap2f = tap2f * 0.4
  tap2g = tap2g * 0.3
  at1:a = tap1a + tap1b + tap1c + tap1d + tap1e + tap1f + tap1g
  at2:a = tap2a + tap2b + tap2c + tap2d + tap2e + tap2f + tap2g
  at1 = at1 * tapgain
  at2 = at2 * tapgain
  p1a:a = alpass(at1, 0.5, 0.0467)
  ap1:a = alpass(p1a, 3, 0.0731)
  p2a:a = alpass(at2, 0.5, 0.0531)
  ap2:a = alpass(p2a, 3, 0.0697)
  ap1 = ap1 * alpassgain
  ap2 = ap2 * alpassgain
  penv:k = linseg:k(0, patk, 1, psust, 1)
  cp1:a = penv * ap1
  cp2:a = penv * ap2
  comb1a:a = comb(cp1, rvt, lp1a)
  comb1b:a = comb(cp1, rvt, lp1b)
  comb1c:a = comb(cp1, rvt, lp1c)
  comb2a:a = comb(cp2, rvt, lp2a)
  comb2b:a = comb(cp2, rvt, lp2b)
  comb2c:a = comb(cp2, rvt, lp2c)
  ac1:a = (comb1a + comb1b + comb1c) * combgain
  ac2:a = (comb2a + comb2b + comb2c) * combgain
  rev1:a = at1 + ap1 + ac1
  rev2:a = at2 + ap2 + ac2
  out1:a = (rev1 * rev) + (a1 * orig)
  out2:a = (rev2 * rev) + (a2 * orig)
  outs out1 * globgain, out2 * globgain
endin
</CsInstruments>
<CsScore>
// i1 0 dur file skip iorig cmbgain alpassgain tapgain globalgain

i 1 0 3 1 0 .1 .3 .5 .5 .9
</CsScore>
</CsoundSynthesizer>
