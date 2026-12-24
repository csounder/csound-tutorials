<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev7-modern.csd: Industrial Reverb
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// mono -> mono reverb
// industrial sound
// i1 0 dur file skip srcdur gain revtime
instr 1
  file:i = p4
  skip:i = p5
  ndur:i = p6
  igain:i = p7
  rvt:i = p8
  tail:i = p3 - ndur
  idel1:i = 0.07
  idel2:i = idel1 + 0.053
  // irvt          =         1.33
  clpt1:i = 1 / 33
  clpt2:i = 1 / 47.12
  clpt3:i = 1 / 53.59
  clpt4:i = 1 / 67.13
  clpt5:i = 1 / 83.16
  clpt6:i = 1 / 106.0
  allrvt:i = 0.15
  all1:i = 0.02
  all2:i = 0.031
  orig:i = 0.7
  irev:i = (1.-orig)
  timout ndur, tail, contin
  raw:a = soundin("hamlet.aif", skip)
  raw = raw * igain
contin:
  adel1:a = delay(raw, idel1)
  adel2:a = delay(raw, idel2)
  cmb1:a = comb(raw, rvt, clpt1)
  cmb2:a = comb(raw, rvt, clpt2)
  cmb3:a = comb(adel1, rvt, clpt3)
  cmb4:a = comb(adel1, rvt, clpt4)
  cmb5:a = comb(adel2, rvt, clpt5)
  cmb6:a = comb(adel2, rvt, clpt6)
  cmbsum1:a = cmb1 + cmb3 + cmb5
  cmbsum2:a = cmb2 + cmb4 + cmb6
  llp1:a = alpass(cmbsum1, allrvt, all1)
  llp2:a = alpass(cmbsum2, allrvt, all2)
  arev:a = llp1 + llp2
  arev = arev * irev
  lrev:a = atone(arev, 50)
  raw = raw * orig
  outall (lrev + raw) * 0.75
endin

instr 100
endin
</CsInstruments>
<CsScore>
// i1 0 dur file skip srcdur gain revtime

i 1 0 3 1 0 .8 1 3
</CsScore>
</CsoundSynthesizer>
