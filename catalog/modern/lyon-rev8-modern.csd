<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev8-modern.csd: Reverb with Wandering Resonances
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 20
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// mono -> mono or stereo reverb
// with resonance moving
// f1 0 16384 10 1
// i1 0 dur file skip srcdur gain iorig ; mono input
// i2 0 dur file skip srcdur gain iorig ; stereo input

instr 1
  rvt:i = 1.5
  file:i = p4
  skip:i = p5
  ndur:i = p6
  igain:i = p7
  orig:i = p8
  tail:i = p3 - ndur
  rev:i = 1.-orig
  // next line only for stereo output
  orig = orig * 0.707
  bfac:i = 0.15
  dev:i = 0.3
  icf1:i = 4000
  icf2:i = 2000
  icf3:i = 1000
  cf1amp:i = icf1 * dev
  cf2amp:i = icf2 * dev
  cf3amp:i = icf3 * dev
  rspeed1:i = 0.61
  rspeed2:i = 0.72
  rspeed3:i = 0.819
  cmbres1:i = 37.5
  cmbres2:i = 39.1352
  cmbres3:i = 30.8677
  cmbres4:i = 32.7032
  cmbres5:i = 34.6478
  cmbres6:i = 36.7081
  lp1:i = 1./cmbres1
  lp2:i = 1./cmbres2
  lp3:i = 1./cmbres3
  lp4:i = 1./cmbres4
  lp5:i = 1./cmbres5
  lp6:i = 1./cmbres6
  dev2:i = 0.5
  bfac2:i = 0.5
  icf4:i = 3000
  icf5:i = 5000
  cf4amp:i = icf4 * dev2
  cf5amp:i = icf5 * dev2
  rspeed4:i = 0.21
  rspeed5:i = 0.389
  timout ndur, tail, contin
  raw:a = soundin("dl_break1.aif", skip)
  raw = raw * igain
contin:
  cfdev1:k = oscil:k(cf1amp, rspeed1, 1)
  kcf1:k = icf1 + cfdev1
  bw1:k = kcf1 * bfac
  res1:a = reson(raw, kcf1, bw1, 1)
  cfdev2:k = oscil:k(cf2amp, rspeed2, 1)
  kcf2:k = icf2 + cfdev2
  bw2:k = kcf2 * bfac
  res2:a = reson(raw, kcf2, bw2, 1)
  cfdev3:k = oscil:k(cf3amp, rspeed3, 1)
  kcf3:k = icf3 + cfdev3
  bw3:k = kcf3 * bfac
  res3:a = reson(raw, kcf3, bw3, 1)
  comb1:a = comb(res1, rvt, lp1)
  comb2:a = comb(res1, rvt, lp2)
  comb3:a = comb(res2, rvt, lp3)
  comb4:a = comb(res2, rvt, lp4)
  comb5:a = comb(res3, rvt, lp5)
  comb6:a = comb(res3, rvt, lp6)
  csum1:a = comb1 + comb3 + comb5
  csum2:a = comb2 + comb4 + comb6
  cfdev4:k = oscil:k(cf4amp, rspeed4, 1)
  kcf4:k = icf4 + cfdev4
  bw4:k = kcf4 * bfac
  res4:a = reson(csum1, kcf4, bw4, 1)
  cfdev5:k = oscil:k(cf5amp, rspeed5, 1)
  kcf5:k = icf5 + cfdev5
  bw5:k = kcf5 * bfac
  res5:a = reson(csum2, kcf5, bw5, 1)
  // stereo output
  mono:a = raw * orig
  left:a = res4 * rev + mono
  right:a = res5 * rev + mono
  outs (left) * 3, (right) * 3
  // mono output
  // arev     =         ares4 + ares5
  // out       (iorig*araw)+(irev*arev)
endin

instr 2
  rvt:i = 1.5
  file:i = p4
  skip:i = p5
  ndur:i = p6
  igain:i = p7
  orig:i = p8
  tail:i = p3 - ndur
  rev:i = 1.-orig
  // next line only for stereo output
  orig = orig * 0.707
  bfac:i = 0.15
  dev:i = 0.3
  icf1:i = 4000
  icf2:i = 2000
  icf3:i = 1000
  cf1amp:i = icf1 * dev
  cf2amp:i = icf2 * dev
  cf3amp:i = icf3 * dev
  rspeed1:i = 0.61
  rspeed2:i = 0.72
  rspeed3:i = 0.819
  cmbres1:i = 37.5
  cmbres2:i = 39.1352
  cmbres3:i = 30.8677
  cmbres4:i = 32.7032
  cmbres5:i = 34.6478
  cmbres6:i = 36.7081
  lp1:i = 1./cmbres1
  lp2:i = 1./cmbres2
  lp3:i = 1./cmbres3
  lp4:i = 1./cmbres4
  lp5:i = 1./cmbres5
  lp6:i = 1./cmbres6
  dev2:i = 0.5
  bfac2:i = 0.5
  icf4:i = 3000
  icf5:i = 5000
  cf4amp:i = icf4 * dev2
  cf5amp:i = icf5 * dev2
  rspeed4:i = 0.21
  rspeed5:i = 0.389
  timout ndur, tail, contin
  a1:a, a2:a soundin "beat1.aif", skip
  a1 = a1 * igain
  a2 = a2 * igain
contin:
  cfdev1:k = oscil:k(cf1amp, rspeed1, 1)
  kcf1:k = icf1 + cfdev1
  bw1:k = kcf1 * bfac
  res1:a = reson(a1, kcf1, bw1, 1)
  cfdev2:k = oscil:k(cf2amp, rspeed2, 1)
  kcf2:k = icf2 + cfdev2
  bw2:k = kcf2 * bfac
  res2:a = reson(a2, kcf2, bw2, 1)
  cfdev3:k = oscil:k(cf3amp, rspeed3, 1)
  kcf3:k = icf3 + cfdev3
  bw3:k = kcf3 * bfac
  res3:a = reson(a1 + a2, kcf3, bw3, 1)
  comb1:a = comb(res1, rvt, lp1)
  comb2:a = comb(res1, rvt, lp2)
  comb3:a = comb(res2, rvt, lp3)
  comb4:a = comb(res2, rvt, lp4)
  comb5:a = comb(res3, rvt, lp5)
  comb6:a = comb(res3, rvt, lp6)
  csum1:a = comb1 + comb3 + comb5
  csum2:a = comb2 + comb4 + comb6
  cfdev4:k = oscil:k(cf4amp, rspeed4, 1)
  kcf4:k = icf4 + cfdev4
  bw4:k = kcf4 * bfac
  res4:a = reson(csum1, kcf4, bw4, 1)
  cfdev5:k = oscil:k(cf5amp, rspeed5, 1)
  kcf5:k = icf5 + cfdev5
  bw5:k = kcf5 * bfac
  res5:a = reson(csum2, kcf5, bw5, 1)
  // stereo output
  left:a = res4 * rev + (a1 * orig)
  right:a = res5 * rev + (a2 * orig)
  outs (left) * 3, (right) * 3
  // mono output
  // arev     =         ares4 + ares5
  // out       (iorig*araw)+(irev*arev)
endin
</CsInstruments>
<CsScore>
// i2 0 dur file skip srcdur gain iorig ; stereo input

i 1 0 3 1 0 .8 1 .4
</CsScore>
</CsoundSynthesizer>
