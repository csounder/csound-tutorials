<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-overblownbottle-modern.csd: Overblown Bottle
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "stoneflute.aif", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 65536, 1, "stoneflute.aif", .01, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// created by:per byrne villez  1997
// overblown  juice bottle

instr 1

  // jitter
  k50:k = randi:k(0.6, 200, 0.8135)
  k60:k = randi:k(0.6, 190, 0.3111)
  k70:k = randi:k(0.6, 210, 0.6711)

  kjitter:k = (k50 + k60 + k70) * p4

  // from one shot to fundamental
  sing:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, p4, p3 * 0.96, p4)

  // kdur CHANGE (DETERMINES OVERLAPS!!!)
  dur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5)

  dec:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5) // kdec CHANGE
  env:k = linseg:k(0.305, p3 * 0.02, 0.305, p3 * 0.02, 0.061, p3 * 0.96, 0.0153) // level compensator

  kf0:k = sing + kjitter

  twist:k = linseg:k(2.1, p3, 1.0)

  twist2:k = linseg:k(2.2, p3, 1.1)                       // add slide on right channel

  a1:a = fof(env, kf0, twist, 0, 0, 0.003, dur, dec, 170, 1, 19, p3, 0, 1)
  a2:a = fof(env, kf0, twist2, 0, 0, 0.003, dur, dec, 170, 2, 19, p3, 0, 1)

  outs a1, a2

endin
</CsInstruments>
<CsScore>
//  OVERBLOWN  BOTTLE.SCO
//  CREATED BY:PER BYRNE VILLEZ  1997

// score
// start idur ifq

i 1 0 5 123.47
e
</CsScore>
</CsoundSynthesizer>
