<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev5-modern.csd: Reverb from Eight Reverbs
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// 1 in 1 out

// file skip iorig igain revtimestretch
instr 1
  file:i = p4
  skip:i = p5
  orig:i = p6
  igain:i = p7
  stretch:i = p8
  rvt1:i = 0.2 * stretch
  rvt2:i = 0.5 * stretch
  rvt3:i = 2.1 * stretch
  rvt4:i = 3.06 * stretch

  irev:i = 1 - orig

  raw:a = soundin("guitar.aif", skip)
  raw = raw * igain
  ar1:a = alpass(raw, rvt1, 0.04)
  ar2:a = alpass(ar1, rvt2, 0.035)
  ar3:a = alpass(ar2, rvt3, 0.065)
  ar4:a = alpass(ar3, rvt4, 0.0491)
  rl1:a = tone(ar1, 10000)
  rl2:a = tone(ar2, 6000)
  rl3:a = tone(ar3, 3000)
  rl4:a = tone(ar4, 1000)
  arev:a = rl1 + rl2 + rl3 + rl4
  outall (irev * arev) + (orig * raw)
endin
</CsInstruments>
<CsScore>
i 1 0 8.366735 1 0 .6 1.
</CsScore>
</CsoundSynthesizer>
