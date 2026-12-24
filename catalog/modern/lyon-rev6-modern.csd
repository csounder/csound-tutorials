<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev6-modern.csd: Ambient
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// i1 0 8 1 .4 2.2 35 36 37.173 39.766 1.1 .077 .0631 .85 .15
// 1 in 2 out ambient
// i1 0 dur file skip rvt1 res1 res2 res3 res4
// echo_rvt echolpt1 echolpt2 iorig iecho

instr 1
  igain:i = p16
  file:i = p4
  skip:i = p5
  rvt1:i = p6      // audio comb reverb length
  lpt1:i = 1 / p7  // audio comb resonances
  lpt2:i = 1 / p8
  lpt3:i = 1 / p9
  lpt4:i = 1 / p10
  echot:i = p11    // echo length
  lpt5:i = p12     // echo looptimes
  lpt6:i = p13
  orig:i = p14
  echo:i = p15
  rev:i = 1.-orig
  alpt:i = 0.07
  juice:i = 0.6
  roll:i = 2000
  pres:i = 5000
  pbw:i = 1000
  atk:i = 0.01
  idk:i = 0.05
  sust:i = p3 - (atk + idk)
  env:a = linseg:a(0, atk, igain, sust, igain, idk, 0)
  raw:a = soundin("guitar.aif", skip)
  cmb1:a = comb(raw, rvt1, lpt1)
  cmb2:a = comb(raw, rvt1, lpt2)
  cmb3:a = comb(raw, rvt1, lpt3)
  cmb4:a = comb(raw, rvt1, lpt4)
  cmbmix1:a = cmb1 + cmb2 * 0.5 + cmb3 * 0.25 + cmb4 * 0.125
  cmbmix2:a = cmb4 + cmb3 * 0.5 + cmb2 * 0.25 + cmb1 * 0.125
  echo1:a = comb(cmbmix1, lpt5, echot)
  echo2:a = comb(cmbmix2, lpt5, echot)
  ecmix1:a = (cmbmix1 * juice) + (echo1 * echo)
  ecmix2:a = (cmbmix2 * juice) + (echo2 * echo)
  lp1:a = alpass(ecmix2, alpt, 0.06)
  lp2:a = alpass(ecmix1, alpt, 0.063)
  pres1:a = reson(lp1, pres, pbw, 1)
  pres2:a = reson(lp2, pres, pbw, 1)
  revraw1:a = ecmix1 + lp1
  revraw2:a = ecmix2 + lp2
  lpf1:a = tone(revraw1, roll)
  lpf2:a = tone(revraw2, roll)
  ao:a = raw * orig
  out1:a = ao + (lpf1 + pres1) * rev
  out2:a = ao + (lpf2 + pres2) * rev
  outs out1 * env, out2 * env
endin
</CsInstruments>
<CsScore>
i 1 0 4.000000 1 0.000000 2.421249 35.801517 34.275620 46.886345 51.539425 0.575749 0.098021
    0.069816 0.600000 0.247023 1.000000
</CsScore>
</CsoundSynthesizer>
