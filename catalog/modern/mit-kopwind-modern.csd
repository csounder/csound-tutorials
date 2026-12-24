<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-kopwind-modern.csd: Wind from Distant Lands
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

gmaxamp@global:i = 32000

instr 1
  // the wind -- from far, distant lands across the sea
  // down mountains, through trees...

  // p3            =         duration
  // p4            =         amplitude (1 = full-volume)
  // p5            =         basic wind frequency register (cps)

  dist:k = expon:k(1000, p3, 1)
  fswp:k = expon:k(20000, p3, p5)
  ran:a = randi:a(p4, p5)
  wind:a = tone(ran, fswp)

  revb:a = reverb(wind, 1)
  rev:a = revb / 9

  // distance cue
  dryamt:k = 1 / dist
  revamt:k = 1 / sqrt(dist)

  sig:a = (wind * dryamt) + (rev * revamt) * gmaxamp

  // panning
  pwrl:k = linseg:k(0.4, p3, 0)
  lsig:a = sig * pwrl
  rsig:a = sig * (1 - pwrl)
  outs lsig / 32768, rsig / 32768
endin
</CsInstruments>
<CsScore>
// TEST SCORE FOR FM EXPERIMENTS

// SINE TABLE

//Instr Time Dur CarAmp CarPch
i 1     0    5   1      10000
i 1     3    2   .5     5000
e
·
</CsScore>
</CsoundSynthesizer>
