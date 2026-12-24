<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-drum-sequence2-modern.csd: A Drum Sequencer That Varies
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab50@global:i = ftgen(50, 0, 1024, 10, 1)  // .2 ;.2
Tab1@global:i = ftgen(1, 0, 64, -2, 0, 4, 7, 12)
Tab2@global:i = ftgen(2, 0, 64, -2, 2, 5, 9, 14)
Tab10@global:i = ftgen(10, 0, 64, -2, 1, 2)
Tab20@global:i = ftgen(20, 0, 64, -2, 60, 67)
Tab30@global:i = ftgen(30, 0, 64, -2, 12, 0, -12)
Tab100@global:i = ftgen(100, 0, 64, -2, 1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31)
Tab101@global:i = ftgen(101, 0, 64, -2, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30, 32)
Tab102@global:i = ftgen(102, 0, 64, -2, 1, 5, 9, 13, 17, 21, 25, 29)

alwayson "clock"
alwayson "sequencer"
alwayson "variation"
alwayson "hihatvar"
seed 0
instr 1999                          // the end
  event_i "e", 0, 45
endin

instr clock

  gTempo@global:k = 130
  gSubdiv@global:k = 4
  gTicks@global:k = (gTempo / 60) * gSubdiv
  gMetro@global:k = metro(gTicks)
  // printk2   gkMetro
  // giTicks

  // giCnt    cntCreate  16, 1
  // gi     count

reset:
  gCount@global:k init 1
  if (gMetro == 1) then
  gCount += 1
  endif
  if (gCount == gSubdiv * 8 + 1) then
  reinit reset
  endif
  rireturn

  // printk2 gkCount

  // counter going up till isubdiv
  // reset:
  // gkcount init 0
  // if (kmetro == 1) then
  // gkcount += 1
  // endif
  // if (gkcount == isubdiv*50) then
  // reinit RESET
  // endif
  // rireturn

  // isubdiv = 16
  // gibpm = 100
  // gidur = ((60/gibpm)/isubdiv) // duration of each note at chosen subdiv
  // kmetro metro (gibpm/60)*isubdiv //Metro clocking at chosen subdivision (16th notes)

endin

instr sequencer

  // if gkCount == 1 then

  KickRnd:k = rspline:k(0, 15, 0.1, 1)
  KickRnd = int(KickRnd)
  KickRnd = table:k(KickRnd, 100)

  // kKickRnd =  int(kKickRnd)

  if gCount == 1 then
  gKickTrig@global:k = 1
  elseif gCount == 13 then
  gKickTrig = 1
  elseif gCount == KickRnd then
  gKickTrig = 1
  else
  gKickTrig = 0
  endif

  SnareRnd:k = rspline:k(0, 15, 0.1, 1)
  SnareRnd = int(SnareRnd)
  SnareRnd = table:k(SnareRnd, 100)
  gSnareRnd@global:k = SnareRnd

  if gCount == 9 then
  gSnareTrig@global:k = 1
  gSnareVel@global:k = 0.7
  elseif gCount == 25 then
  gSnareTrig = 1
  gSnareVel = 0.7
  // elseif gkCount == 28 then
  // gkSnareTrig = 1
  elseif gCount == SnareRnd then
  gSnareTrig = 1
  gSnareVel = random:k(0.1, 0.4)
  else
  gSnareTrig = 0
  endif

  // if gkCount
  // turnoff
  // turnon

  schedkwhen gKickTrig, 0.2, 4, "Kick", 0, 2

  schedkwhen gSnareTrig, 0.2, 4, "snare", 0, 2, gSnareVel

  // schedkwhen  gkMetro, 0, 0, "tick", 0, 0.1

  schedkwhen gMetro, 0, 2, "hihat", 0, 0.2

endin

instr variation

  // triad pair
  gosctr@global:k = oscili:k(0.99, 0.2)
  gosctr = gosctr + 1.01

  // printk2 gkosctr
  // giosctr   =    i(gkosctr)

  // scale degree
  gktriad@global:k = oscili:k(5, 0.5)
  gitriad@global:i = i(gktriad)
  // gksd    table   gkoscsd, gitriad
  // printk2 gkosctr

  goscph@global:k = oscili:k(2, 0.5)
  goscph = goscph + 2
  // gioscph   =    i(gkoscph)
  // printk2 gkoscph

  gsplsd@global:k = rspline:k(0, 4, 4, 8)

  gspltr@global:k = rspline:k(1, 2, 0.3, 4)

  gsplrt@global:k = rspline:k(0, 2, 0.1, 0.5)

  gsploct@global:k = rspline:k(0, 4, 0.5, 2)
  // printk2 gksploct

endin

instr tick

  // triad pair
  rndspl:k = rspline:k(0, 2, 0.00001, 0.0001)
  osctr:k = oscili:k(2, 0.1)
  // indx    =    i(kosctr)
  ktriad:k = table:k(gosctr, 10)

  itriad:i = i(gosctr)
  // print itriad
  ifn:i = itriad
  // ipchndx    random   0, 4
  // kpchndx   rspline  0, 4, 0.01, 0.1

  // isdndx    =    i(gkosctr)
  // ktriad
  spltr:i = i(gspltr)
  kscaledeg:k = table:k(gsplsd, spltr, 0, 0, 1)
  iscaledeg:i = i(kscaledeg)

  // root note
  splrt:k = rspline:k(0, 2, 0.05, 0.1)
  ndxrt:i = i(gsplrt)
  // print indxrt
  root:i = table:i(ndxrt, 20, 0, 0, 1)

  // oct transposition
  ksploct:k = rspline:k(0, 3, 0.001, 0.01)
  isploct:i = i(gsploct)
  oct:i = table:i(isploct, 30)

  amp:i = 0.5
  Env:a = expsegr:a(0.001, 0.01, 1, 0.3, 0.001, 0.1, 0.001)
  aTick:a = oscili:a(Env * amp, cpsmidinn(iscaledeg + root))

  outs aTick, aTick

endin

instr kick

  Env:a = expsegr:a(0.01, 0.01, 1, 2, 0.01, 0.1, 0.01)
  Amp:i = 0.2

  PchEnv:a = expsegr:a(0.01, 0.01, 1, 0.25, 0.01, 0.1, 0.01)

  aKick:a = oscili:a(Env * Amp, cpsmidinn(30) * (1 + (PchEnv * 3)))

  Dist:a = distort(aKick, 0.3, 50)

  outs Dist, Dist

endin

instr snare

  // if gkCount == gkSnareRnd then
  // iAmp = 0.2
  // else iAmp = 0.7
  // endif

  Amp:i = p4
  Env:a = expsegr:a(0.001, 0.01, 0.5, 0.3, 0.001, 0.1, 0.001)
  DEnv:a = expsegr:a(0.001, 0.01, 1, 0.2, 0.001, 0.1, 0.001)
  PchEnv:a = expsegr:a(0.01, 0.01, 1, 0.3, 0.01, 0.1, 0.01)
  Pink:a = pinker()
  Pink = Pink * Env
  Dink:a = oscili:a(DEnv * DEnv, cpsmidinn(37) * (1 + (PchEnv * 3)))
  aNoise:a = pinker()
  NoiseEnv:a = expsegr:a(0.001, 0.15, 0.15, 2, 0.001, 0.1, 0.001)
  Filt:a = atone(aNoise * NoiseEnv, 10000)

  aSnare:a = Pink + Dink + Filt

  Dist:a = distort(aSnare, 0.4, 50)

  outs Dist * Amp, Dist * Amp

endin

instr hihatvar

  gkOscAcc@global:k = oscili:k(0.15, gTempo / 60)
  gaOscAcc@global:a = oscili:a(0.05, gTempo / 60, 50)

endin

instr hihat

  AccVar:i = i(gkOscAcc) + 0.3
  // iRndLng   random   0.05, 0.2
  kRndLng:k = rspline:k(0.05, 0.2, 0.05, 0.1)
  iRndLng:i = i(kRndLng)
  kRndLng2:k = rspline:k(0.0001, 0.3, 0.001, 0.01)
  iRndLng2:i = i(kRndLng2)
  LngVar:i = i(gkOscAcc) + iRndLng  // +iRndLng2
  kRndAtt:k = rspline:k(0.005, 0.03, 0.005, 0.05)
  iRndAtt:i = i(kRndAtt)
  Env:a = expsegr:a(0.001, iRndAtt, AccVar, LngVar, 0.001, iRndLng2, 0.001)
  Pink:a = pinker()

  Pink = atone(Pink, 5500)

  Pink = distort(Pink, 0.5, 50)

  outs Pink * Env, Pink * Env

endin
</CsInstruments>
<CsScore>
// TRIADS

// f 2 0 64  -2  2 5 8 11 14

i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
