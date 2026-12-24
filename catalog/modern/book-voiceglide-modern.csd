<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-voiceglide-modern.csd: Voice Glide
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "speech1.aiff", 0.04123, 0, 0)
Tab2@global:i = ftgen(2, 0, 32768, 1, "speech1.aiff", 0.04, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// voiceglide.orc
// created by:per byrne villez

instr 1
  idur:i = p3
  ifq:i = p4

  // jitter
  k50:k = randi:k(0.01, 1 / 0.05, 0.8135)
  k60:k = randi:k(0.01, 1 / 0.111, 0.3111)
  k70:k = randi:k(0.01, 1 / 1.219, 0.6711)

  kjitter:k = (k50 + k60 + k70) * ifq

  fund:k = linseg:k(1, p3 * 0.04, 1, p3 * 0.3, ifq, p3 * 0.66, ifq) // GLIDES FROM 1Hz TO ifq
  kdur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5) // CHANGES SIZE OF kdur
  dec:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5) // CHANGES SIZES OF kdec

  // overall level envelope
  env:k = linseg:k(1.1, p3 * 0.02, 1.1, p3 * 0.02, 0.22, p3 * 0.96, 0.0549)

  kf0:k = fund + kjitter
  forms:k = linseg:k(1, p3, 2)

  a1:a = fof(env, kf0, forms, 0, 0, 0.003, kdur, dec, 150, 1, 19, idur, 0, 1)
  a2:a = fof(env, kf0, forms, 0, 0, 0.003, kdur, dec, 150, 2, 19, idur, 0, 1)

  outs a1, a2
endin
</CsInstruments>
<CsScore>
// CREATED BY PER BYRNE VILLEZ  1997

// SCORE
//  start idur ifq
i 1 0     10   149
e
</CsScore>
</CsoundSynthesizer>
