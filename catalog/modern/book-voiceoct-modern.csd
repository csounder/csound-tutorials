<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-voiceoct-modern.csd: Voice, Octaves Down
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "speech1.aiff", 0.04123, 0, 0)
Tab2@global:i = ftgen(2, 0, 32768, 1, "speech1.aiff", 0.04, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// voiceoct.orc
// created by per byrne villez 1997

instr 1
  ifq:i = p4

  // jitter
  k50:k = randi:k(0.01, 1 / 0.05, 0.8135)                 // random jitter
  k60:k = randi:k(0.01, 1 / 0.111, 0.3111)
  k70:k = randi:k(0.01, 1 / 1.219, 0.6711)
  kjitter:k = (k50 + k60 + k70) * ifq

  // THIS LINE SUBSTITUTES  THE LINE kfund IN EXAMPLE VoiceGlide1.orc
  oct:k = linseg:k(7, p3 * 0.04, 7, p3 * 0.3, 0, p3 * 0.66, 0)

  dur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5) // CHANGES SIZE OF kdur
  dec:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5) // CHANGES SIZES OF kdec

  env:k = linseg:k(1.1, p3 * 0.02, 1.1, p3 * 0.02, 0.22, p3 * 0.96, 0.0549) // level envelope

  kf0:k = ifq + kjitter
  forms:k = linseg:k(1, p3, 2)

  a1:a = fof(env, kf0, forms, oct, 0, 0.003, dur, dec, 150, 1, 19, p3, 0, 1)
  a2:a = fof(env, kf0, forms, oct, 0, 0.003, dur, dec, 150, 2, 19, p3, 0, 1)
  outs a1, a2
endin
</CsInstruments>
<CsScore>
// CREATED  BY PER BYRNE VILLEZ   1997

// SCORE
//  start idur ifq
i 1 0     10   149
e
</CsScore>
</CsoundSynthesizer>
