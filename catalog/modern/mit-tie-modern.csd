<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-tie-modern.csd: Four Notes in One Breath
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  dur:i = abs(p3)
  iamp:i = p6
  icps:i = cpspch(p5)
  tie:i = tival()
  tieing:i = (abs(p3) != p3 ? 1 : 0)
  oldcps:i = cpspch(p7)
  oldamp:i = p8
  ic:i = p9
  kc:k init ic
  ib:i = p10
  kb:k init ib

  kcps:k = linseg:k(oldcps, 0.1, icps, dur - 0.1, icps)
  kamp:k = linseg:k((tie == 1 ? oldamp : 0), 0.1, iamp, dur - 0.2, iamp, 0.2, (tieing == 1 ? iamp : 0))
  tigoto end
  vib:k = oscil:k(kcps / 60, 7.5, 1)
  kcf:k = port(kc, 0.05, ic)
  kbw:k = port(kb, 0.05, ib)
  a1:a = buzz(kamp, kcps + vib, int(sr / (kcps * 2)), 1)
  a2:a = reson(a1, kcf, kbw)
  sig:a = balance(a2, a1)
  outall sig
end:
endin
</CsInstruments>
<CsScore>
// instr    st   dur  x    pch  amp  oldpch    oldamp
i 1.1 0   .8  0 8.0000 1.65 8.00 0   200  50
i 1.1 .8  -.5 . 8.0250 >    pp5  pp6 1000 100
i 1.1 1.3 -.6 . 8.0167 >    .    .   700  25
i 1.1 1.9 .3  . 8.0133 3.3  .    .   1500 300
i 1.1 2.2 .5  . 8.0216 2.47 .    .   1000 200

e
</CsScore>
</CsoundSynthesizer>
