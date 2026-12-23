<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2607-modern.csd: Smearing
// R. Erik Spjut. From The Csound Book, chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
OneCycle@global:i   = ftgen(1, 0, 0, -1, "oneCycleMidC.aif", 0, 0, 0)  // one cycle of middle C
FiveCycles@global:i = ftgen(2, 0, 0, -1, "fiveCyclesMidC.aif", 0, 0, 0)  // five cycles of middle C
ManyCycles@global:i = ftgen(3, 0, 0, -1, "388CyclesMidC.aif", 0, 0, 0)  // 388 cycles of middle C
MiddleC@global:i    = ftgen(4, 0, 0, -1, "middleC.aif", 0, 0, 0)  // middle C that fades in and out
A440@global:i       = ftgen(5, 0, 0, -1, "a440.aif", 0, 0, 0)  // A 440 that fades in and out

instr 2607                                   // smearing demos
  outall(ftconv:a(soundin:a(p5), p6, 1024) * p4)
endin
</CsInstruments>
<CsScore>
// One cycle of middle C
//ins   strt   dur   scale  signal       response
i 2607  0      0.72  .02    "hello.aif"  1
i 2607  1.22   2.86  .024   "fox.aif"    1

// Five cycles of middle C
//ins   strt   dur   scale  signal       response
i 2607  4.58   0.74  .012   "hello.aif"  2
i 2607  5.82   2.88  .012   "fox.aif"    2

// 388 cycles of middle C
//ins   strt   dur   scale  signal       response
i 2607  9.2    2.2   .011   "hello.aif"  3
i 2607  11.9   4.34  .0064  "fox.aif"    3

// Middle C that fades in and out
//ins   strt   dur   scale  signal       response
i 2607  16.74  2.2   .013   "hello.aif"  4
i 2607  19.44  4.34  .0071  "fox.aif"    4

// A 440 that fades in and out
//ins   strt   dur   scale  signal       response
i 2607  24.28  2.2   .0016  "hello.aif"  5
i 2607  26.98  4.34  .0027  "fox.aif"    5
</CsScore>
</CsoundSynthesizer>
