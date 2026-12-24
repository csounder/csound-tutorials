<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-juicebottle-modern.csd: Juice Bottle
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "stoneflute.aif", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 65536, 1, "stoneflute.aif", .01, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// Juice Bottle.orc
// created by per byrne villez 1997

instr 1
  ifq:i = p4
  // jitter
  k50:k = randi:k(0.01, 20, 0.8135)
  k60:k = randi:k(0.01, 9, 0.3111)
  k70:k = randi:k(0.01, 0.8, 0.6711)

  kjitter:k = (k50 + k60 + k70) * p4

  // from one shot to granulation fundamental
  sing:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, ifq, p3 * 0.96, ifq)

  // kdur CHANGE (DETERMINES OVERLAPS!!!)
  dur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5)

  dec:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5) // kdec CHANGE

  env:k = linseg:k(0.305, p3 * 0.02, 0.305, p3 * 0.02, 0.061, p3 * 0.96, 0.0153) // level compensator

  kf0:k = sing + kjitter
  twist:k = linseg:k(1, p3, 1.2)                          // add movement by sliding the formant freq slightly
  twist2:k = linseg:k(1, p3, 1.1)                         // slightly different on other channel

  // see csound  manual for FOF argument descriptions
  a1:a = fof(env, kf0, twist, 0, 0, 0.003, dur, dec, 150, 1, 19, p3, 0, 1)
  a2:a = fof(env, kf0, twist2, 0, 0, 0.003, dur, dec, 150, 2, 19, p3, 0, 1)
  outs a1, a2

endin
</CsInstruments>
<CsScore>
//  CREATED BY:PER BYRNE VILLEZ   1997

// SCORE
// start idur ifq

i 1 0 5 123.47
e
</CsScore>
</CsoundSynthesizer>
