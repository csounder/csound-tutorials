<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-reverb12-modern.csd: Chorus Reverb
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// chorus, comb based reverb - stereo in stereo out,
// but you can use the commented lines for mono input.

gfeed@global:i = 0.5
glp1@global:i = 1 / 10
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
groll@global:i = 3000

instr 1

  nputdur:i = p8
  atk:i = p9
  idk:i = 0.2
  decay:i = 0.2

  // data for output envelope
  outsust:i = p3 - decay
  dur:i = nputdur - (atk + idk)
  sust:i = p3 - (atk + dur + idk)
  orig:i = p7
  rev:i = 1.0 - p7
  file:i = p4
  skip:i = p5
  igain:i = p6

  // for mono input
  sigin:a = soundin("dl_break1.aif", skip)
  sigin = sigin * igain
  junk:a = alpass(sigin, 1.7, 0.1)
  left:a = alpass(junk, 1.01, 0.07)
  junk = alpass(sigin, 1.5, 0.2)
  right:a = alpass(junk, 1.33, 0.05)

  // for stereo input
  // kclean  linseg  0,iatk,igain,idur,igain,idk,0,isust,0
  // ain1,ain2 soundin ifile,iskip
  // ain1  =   ain1*kclean
  // ain2  =   ain2*kclean
  // ajunk  alpass  ain1,1.7,.1
  // aleft  alpass  ajunk,1.01,.07
  // ajunk  alpass  ain2,1.5,.2
  // aright  alpass  ajunk,1.33,.05

  del1:k = randi:k(0.01, 1, 0.666)
  del1 = del1 + 0.1
  ddl1:a delayr 0.3
  feed1:a = deltapi(del1)
  feed1 = feed1 + gfeed * left
  delayw left

  del2:k = randi:k(0.01, 0.95, 0.777)
  del2 = del2 + 0.1
  ddl2:a delayr 0.3
  feed2:a = deltapi(del2)
  feed2 = feed2 + gfeed * right
  delayw right

  // global reverb

  globin:a = (feed1 + feed2) * 0.05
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

  del4:k = randi:k(0.003, 1, 0.999)
  del4 = del4 + 0.05
  ddl4:a delayr 0.2
  gr2:a = deltapi(del4)
  delayw globrev

  revl:a = gr1 + feed1
  revr:a = gr2 + feed2
  // for mono input
  outl:a = (sigin * orig) + (revl * rev)
  outr:a = (sigin * orig) + (revr * rev)
  // for stereo input
  // aoutl  =   (ain1*iorig)+(arevl*irev)
  // aoutr  =   (ain2*iorig)+(arevr*irev)

  kout:k = linseg:k(1, outsust, 1, decay, 0)
  outs outl * kout, outr * kout
endin
</CsInstruments>
<CsScore>
// ins start dur  sndin   skip   gain  %_of_original_signal   soundin_duration   attack
i 1 0 7 5 0 1 .5 2.5 .01
</CsScore>
</CsoundSynthesizer>
