<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-waveswarm-modern.csd: Wave Swarm
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "perotin.aif", 0.01, 0, 0)
Tab2@global:i = ftgen(2, 0, 32768, 1, "perotin.aif", 0.01, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// created  by per byrne villez  1997

instr 1

  // fast JITTER1 signals
  k50:k = randi:k(0.01, 20, 0.8135)
  k60:k = randi:k(0.01, 9, 0.5111)
  k70:k = randi:k(0.01, 8, 0.6711)

  // sum the jitters and modulate the fundamental
  kjitter:k = (k50 + k60 + k70) * p4

  // sway secondary funds to create thickner for a1 and a2
  fund1:k = linseg:k(50, p3 * 0.5, 49, p3 * 0.5, 50)
  fund2:k = linseg:k(51, p3 * 0.5, 53, p3 * 0.5, 51)

  // grain amplitude envelopes
  dur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 1)
  dec:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 1)

  // overall amplitude envelope
  env:k = linseg:k(0.162, p3 * 0.02, 0.162, p3 * 0.02, 0.18, p3 * 0.96, 0.27)

  kf1:k = fund1 + kjitter                           // SUM a1 FUND WITH kjitter
  kf2:k = fund2 + (kjitter * 1.1)                   // ditto for a2

  twist:k = expseg:k(36, p3 * 0.8, 1, p3 * 0.2, 1)  // deviate formant freqs
  twist2:k = expseg:k(36.3, p3 * 0.8, 1.03, p3 * 0.2, 1.03)

  a1:a = fof(env, kf1, twist, 1, 0, 0.003, dur, dec, 75, 1, 19, p3, 0, 1)
  a2:a = fof(env, kf2, twist2, 1, 0, 0.003, dur, dec, 75, 2, 19, p3, 0, 1)

  outs a1, a2
endin
</CsInstruments>
<CsScore>
// CREATED  BY PER BYRNE VILLEZ   1997

// SCORE
//  start idur ifq
i 1 0     20   75
e
</CsScore>
</CsoundSynthesizer>
