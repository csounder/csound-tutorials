<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-reverb11-modern.csd: Reverb with Moving Resonance
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gpiotwo@global:i = 1.571
// mono in, stereo out - allpass reverb with spatialized resonance
instr 1
  il1:i = 0.55
  il2:i = 0.15
  il3:i = 0.65
  il4:i = 0.25
  il5:i = 0.75
  il6:i = 0.35
  il7:i = 0.85
  il8:i = 0.45

  gil1@global:i = sin(il1 * gpiotwo)
  gil2@global:i = sin(il2 * gpiotwo)
  gil3@global:i = sin(il3 * gpiotwo)
  gil4@global:i = sin(il4 * gpiotwo)
  gil5@global:i = sin(il5 * gpiotwo)
  gil6@global:i = sin(il6 * gpiotwo)
  gil7@global:i = sin(il7 * gpiotwo)
  gil8@global:i = sin(il8 * gpiotwo)
  gir1@global:i = cos(il1 * gpiotwo)
  gir2@global:i = cos(il2 * gpiotwo)
  gir3@global:i = cos(il3 * gpiotwo)
  gir4@global:i = cos(il4 * gpiotwo)
  gir5@global:i = cos(il5 * gpiotwo)
  gir6@global:i = cos(il6 * gpiotwo)
  gir7@global:i = cos(il7 * gpiotwo)
  gir8@global:i = cos(il8 * gpiotwo)

  cf1:i = 100
  cf2:i = 200
  cf3:i = 400
  cf4:i = 800
  cf5:i = 1600
  cf6:i = 3200
  cf7:i = 6400
  cf8:i = 12800
  bfac:i = 0.6
  bw1:i = cf1 * bfac
  bw2:i = cf2 * bfac
  bw3:i = cf3 * bfac
  bw4:i = cf4 * bfac
  bw5:i = cf5 * bfac
  bw6:i = cf6 * bfac
  bw7:i = cf7 * bfac
  bw8:i = cf8 * bfac
  lpt1:i = 0.037
  lpt2:i = 0.047
  lpt3:i = 0.0513
  lpt4:i = 0.0638
  lpt5:i = 0.0821
  lpt6:i = 0.0916
  lpt7:i = 0.114
  lpt8:i = 0.237
  rvt1:i = 3.
  rvt2:i = 2.13
  rvt3:i = 2.27
  rvt4:i = 1.56
  rvt5:i = 1.1
  rvt6:i = 0.8
  rvt7:i = 0.4
  rvt8:i = 0.2
  mono:a = soundin("dl_break1.aif", p5, 4)
  rev1:a = alpass(mono, rvt1, lpt1)
  rev2:a = alpass(mono, rvt2, lpt2)
  rev3:a = alpass(mono, rvt3, lpt3)
  rev4:a = alpass(mono, rvt4, lpt4)
  rev5:a = alpass(mono, rvt5, lpt5)
  rev6:a = alpass(mono, rvt6, lpt6)
  rev7:a = alpass(mono, rvt7, lpt7)
  rev8:a = alpass(mono, rvt8, lpt8)
  res1:a = reson(rev1, cf1, bw1, 1)
  res2:a = reson(rev2, cf2, bw2, 1)
  res3:a = reson(rev3, cf3, bw3, 1)
  res4:a = reson(rev4, cf4, bw4, 1)
  res5:a = reson(rev5, cf5, bw5, 1)
  res6:a = reson(rev6, cf6, bw6, 1)
  res7:a = reson(rev7, cf7, bw7, 1)
  res8:a = reson(rev8, cf8, bw8, 1)
  lsub1:a = (res1 * gil1) + (res2 * gil2) + (res3 * gil3) + (res4 * gil4)
  lsub2:a = (res5 * gil5) + (res6 * gil6) + (res7 * gil7) + (res8 * gil8)
  left:a = lsub1 + lsub2
  rsub1:a = (res1 * gir1) + (res2 * gir2) + (res3 * gir3) + (res4 * gir4)
  rsub2:a = (res5 * gir5) + (res6 * gir6) + (res7 * gir7) + (res8 * gir8)
  right:a = rsub1 + rsub2
  outs (left) * 0.55, (right) * 0.55
endin
</CsInstruments>
<CsScore>
i 1 0 7.5 5 0
</CsScore>
</CsoundSynthesizer>
