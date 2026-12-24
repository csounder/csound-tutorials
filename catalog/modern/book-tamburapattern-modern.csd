<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tamburapattern-modern.csd: Tambura Pattern
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "santur1.aiff", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 32768, 1, "santur1.aiff", .01, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// created by:per byrne villez

instr 1                                                   // instrument number
  idur:i = p3                                             // ASSIGN pfieled 3 TO idur (NOTE DURATION)
  ifq:i = p4                                              // ASSIGN pfield 4 TO ifq

  // jitter  adds random fluctuation to the fundamental

  k50:k = randi:k(0.01, 1 / 0.05, 0.8135)                 // random jitter
  k60:k = randi:k(0.01, 1 / 0.111, 0.3111)
  k70:k = randi:k(0.01, 1 / 1.219, 0.6711)

  kjitter:k = (k50 + k60 + k70) * ifq

  sing:k = linseg:k(ifq - 2, p3 * 0.02, ifq - 3, p3 * 0.02, ifq, p3 * 0.96, ifq - 4) // fund movement
  kdur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5)
  dec:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5) // kdec CHANGE
  env:k = linseg:k(0.0793, p3 * 0.02, 0.0793, p3 * 0.02, 0.0635, p3 * 0.76, 0.00159, p3 * 0.2, 0)

  kf0:k = sing + kjitter

  twist:k = linseg:k(1, p3 * 0.7, 1.2, p3 * 0.2, 1.1, p3 * 0.1, 1) // twist formant frequency of a1
  twist2:k = linseg:k(1, p3 * 0.7, 1.21, p3 * 0.2, 1.12, p3 * 0.1, 1) // twist formant frequency of a2

  // left channel FOF oscillator
  a1:a = fof(env, sing, twist, 0, 0, 0.003, kdur, dec, 200, 1, 19, idur, 0, 1)
  // right channel FOF oscillator
  a2:a = fof(env, sing, twist2, 0, 0, 0.003, kdur, dec, 200, 2, 19, idur, 0, 1)

  outs a1, a2                                             // output signals a1 on left and a2 on right
endin                                                     // instrument end
</CsInstruments>
<CsScore>
// CREATED BY:PER BYRNE VILLEZ

// SCORE INITIALIZATION
// See fof/sample a primer or csound manual

// score
//    start idur  ifq       ;typical 'tampura pattern'
i 1 0   10   123.47
i 1 .6  7    185
i 1 1.2 17   183
i 1 1.8 10   123.47
i 1 6   7    185.47
i 1 6.1 8.9  164.81
i 1 6.2 8.8  162
i 1 6.3 10.7 123.47
e
</CsScore>
</CsoundSynthesizer>
