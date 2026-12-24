<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-rev3-modern.csd: Tighter Reverb
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gfeed@global:i = 0.5
glp1@global:i = 1 / 30
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
groll@global:i = 2500
instr 1
  // tighter reverb
  // i1 0 dur file skip gain iorig
  orig:i = p7
  rev:i = (1.0 - orig)

  file:i = p4
  skip:i = p5
  igain:i = p6
  // for mono input
  sigin:a = soundin("dl_break1.aif", skip)
  sigin = sigin * igain
  junk:a = alpass(sigin, 0.7, 0.044)
  left:a = alpass(junk, 0.3, 0.037)

  del1:k = randi:k(0.01, 1, 0.666)
  del1 = del1 + 0.02
  ddl1:a delayr 0.3
  feed1:a = deltapi(del1)
  feed1 = feed1 + gfeed * left
  delayw left

  // global reverb

  globin:a = (feed1) * 0.2
  tap1:a = comb(globin, 3.3, glp1)
  tap2:a = comb(globin, 3.3, glp2)
  tap3:a = comb(globin, 3.3, glp3)
  globrev:a = alpass(tap1 + tap2 + tap3, 2.6, 0.085)
  globrev = tone(globrev, groll)

  del3:k = randi:k(0.003, 1, 0.888)
  del3 = del3 + 0.05
  ddl3:a delayr 0.2
  gr1:a = deltapi(del3)
  delayw globrev

  revl:a = gr1 + feed1
  outl:a = (sigin * orig) + (revl * rev)
  outall outl
endin

instr 100
endin
</CsInstruments>
<CsScore>
// i1 0 dur file skip gain iorig

i 1 0 3 1 0 1. .5
</CsScore>
</CsoundSynthesizer>
