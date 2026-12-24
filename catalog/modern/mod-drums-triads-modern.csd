<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-drums-triads-modern.csd: Triads with a Beat
// Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 64, -2, 0, 4, 7, 12)
Tab2@global:i = ftgen(2, 0, 64, -2, 2, 5, 9, 14)
Tab10@global:i = ftgen(10, 0, 64, -2, 1, 2)
Tab20@global:i = ftgen(20, 0, 64, -2, 60, 67)
Tab30@global:i = ftgen(30, 0, 64, -2, 12, 0, -12)

alwayson "clock"
alwayson "sequencer"
alwayson "variation"
instr 1999                                // the end
  event_i "e", 0, 45
endin

instr clock

  gTempo@global:k = 100 + rnd(14)
  gSubdiv@global:k = 4
  gTicks@global:k = (gTempo / 60) * gSubdiv
  gMetro@global:k = metro(gTicks)
  // printk2   gkMetro

  // giCnt    cntCreate  16, 1
  // gi     count

reset:
  gCount@global:k init 1
  if (gMetro == 1) then
  gCount += 1
  endif
  if (gCount == gSubdiv * 4 + 1) then
  reinit reset
  endif
  rireturn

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

  subdiv:i = 16
  gbpm@global:i = 100
  gdur@global:i = ((60 / gbpm) / subdiv)  // duration of each note at chosen subdiv
  kmetro:k = metro((gbpm / 60) * subdiv)  // Metro clocking at chosen subdivision (16th notes)

endin

instr sequencer

  if gCount == 1 then
  gTrig@global:k = 1
  else
  gTrig = 0
  endif

  if gCount == 9 then
  gSnaretrig@global:k = 1
  else
  gSnaretrig = 0
  endif

  schedkwhen gTrig, 0, 1, "low", 0, 1

  schedkwhen gSnaretrig, 0, 1, "snare", 0, 1

  schedkwhen gMetro, 0, 0, "tick", 0, 0.1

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
  Env:a = expsegr:a(0.001, rnd(0.01), rnd(1), rnd(0.03), rnd(0.001), rnd(0.01), 0.001)
  // aTick    oscili   aEnv*iamp, cpsmidinn(iscaledeg+iroot)
  aTick:a = pinker()

  outs aTick * Env * rnd(0.51), aTick * Env * rnd(0.41)

endin

instr low

  amp:i = 0.5
  Env:a = expsegr:a(0.001, rnd(0.01), rnd(1), rnd(1), rnd(0.001), 0.1, 0.001)
  Tick:a = oscili:a(Env * amp, cpsmidinn(30))

  outs Tick, Tick

endin

instr snare

  Env:a = expsegr:a(0.001, rnd(0.01), rnd(0.3), rnd(1), rnd(0.001), rnd(0.1), 0.001)
  Pink:a = pinker()

  outs Pink * Env, Pink * Env

endin
</CsInstruments>
<CsScore>
// TRIADS

// f 2 0 64  -2  2 5 8 11 14

i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
