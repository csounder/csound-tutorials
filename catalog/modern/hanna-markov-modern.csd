<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hanna-markov-modern.csd: Markov Melodies
// A. D. Hanna. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 64, -2, 7.10, 7.02, 7.07, 8.05, 9.02, 7.05, 8.10, 8.02, 7.07, 8.07, 8.05, 8.02, 8.10, 9.02, 7.07, 9.07, 8.00, 7.02, 8.02, 8.10, 7.07, 7.05, 8.00, 8.02, 9.02, 9.02, 8.10, 7.07, 8.05, 9.02, 8.02, 9.07)
Tab3@global:i = ftgen(3, 0, 64, -2, 7.11, 7.03, 7.08, 8.06, 9.03, 7.06, 8.11, 8.03, 7.08, 8.08, 8.06, 8.03, 8.11, 9.03, 7.08, 9.08, 8.01, 7.03, 8.03, 8.11, 7.08, 7.06, 8.01, 8.03, 9.03, 9.03, 8.11, 7.06, 8.06, 9.03, 8.03, 9.08)

// this orchestra is an attempt at realising pitch and onset-time
// using markov processes.  the current problem has to do
// with clicking of envelopes    a.d. hanna
// modified envelopes to reduce popping m vigorito

ga1@global:a init 0

instr 1
  tablesize:i = 32                     // pitch tables 2 and 3 are indexed from 0 to 31
  ratchoose:i = p9                     // determines which of two tempos are used

  dclick:k = linseg:k(0, 0.04, 1, p3 - 0.08, 1, 0.04, 0)

  // a neat way to represent markov chains.
  // choose between two subsets of the set "furniture"
  if (ratchoose == 0) igoto furnituretositon
  if (ratchoose == 1) igoto furnituretoputstuffin

furnituretositon:
  // being here depends on outcome of p9

  index:k = phasor:k(p5 * p6)
plantatulip:
  env:k = linen:k(1, 0.04, 1 / p5, 1 / p5 * 0.5)

  notechoose:i = p8
  // choose between two pitch tables
  // the second of which is a transposition
  // of the first in the order of 1 semitone.
  if (notechoose == 1) igoto chair
  if (notechoose == 0) igoto sofa

chair:                                 // being here depends on the outcome of p9 and p8
  ipitch:i = table:i(i(index) * tablesize, 2)
  igoto resume

sofa:                                  // being here depends on the outcome of p9 and p8
  ipitch = table:i(i(index) * tablesize, 3)
  igoto resume

resume:
  timout 0, 1 / p5, pluckatulip
  reinit plantatulip

furnituretoputstuffin:
  // being here depends on outcome of p9
  index = phasor:k((p5 * p6) * 1.125)  // varies phase of lfo vs beat
  // thus creating melodic patterns
plantadaisy:
  env = linen:k(1, 0.04, 1 / p5, 1 / p5 * 0.5)

  notechoose = p8
  if (notechoose == 1) igoto bookcase
  if (notechoose == 0) igoto wardrobe

bookcase:                              // being here depends on the outcome of p9 and p8
  ipitch = table:i(i(index) * tablesize, 2)
  igoto goon

wardrobe:                              // being here depends on the outcome of p9 and p8
  ipitch = table:i(i(index) * tablesize, 3)
  igoto goon

goon:
  timout 0, 1 / p5, pluckatulip
  reinit plantadaisy

pluckatulip:

  a2:a = oscili:a(ampdbfs(p4) * env * dclick, cpspch(ipitch + p7), 1) // p7 = octave transposition
  ga1 = a2 + ga1
  outs a2, a2

endin

instr 50

  freq:k = expseg:k(0.01, p3 * 0.2, 0.4, p3 * 0.2, 1, p3 * 0.2, 1.5, p3 * 0.2, 0.1, p3 * 0.2, 0.05)
  k1:k = oscili:k(0.5, freq * p4, 1)   // kfreq*p4=cps of pan
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  a1:a = reverb2(ga1, 2.1, 0.5)
  outs k2 * a1, a1 * k3 * (-1)
  ga1 = 0
endin
</CsInstruments>
<CsScore>
// SCORE

i 50 0 28 10

// BEGIN OF FIELD 1  SECONDS: 0.00 - 28.00
// ins    time    dur     p4      p5      p6      p7      p8      p9

i 1 0      0.25  -25 3.29 0.46 -1 0 1
i 1 0.25   0.375 -25 3.36 0.78 1  1 0
i 1 0.625  1     -25 6.95 0.39 1  1 1
i 1 1.625  1.25  -25 3.32 0.53 -1 1 0
i 1 2.75   0.25  -25 4.2  0.86 1  0 1
i 1 3.75   1.25  -25 7.36 0.15 1  0 0
i 1 4.125  1     -25 6.2  0.99 -1 0 0
i 1 4.375  0.375 -25 1.12 0.69 1  0 0
i 1 4.75   0.25  -25 4.28 0.42 -1 0 1
i 1 5.75   0.375 -25 1.69 0.18 1  0 1
i 1 6.875  1     -25 8.19 0.91 1  1 0
i 1 7.875  1.25  -25 3.28 0.34 -1 0 1
i 1 8.25   0.25  -25 3.3  0.11 1  0 0
i 1 8.5    1.25  -25 1.97 1    1  1 0
i 1 8.875  1     -25 2.82 0.11 -1 0 0
i 1 9.875  0.375 -25 3.4  0.21 1  1 0
i 1 11     0.25  -25 3.01 0.97 1  1 1
i 1 12     0.375 -25 5.54 0.18 -1 1 0
i 1 12.375 1     -25 1.44 0.98 1  1 1
i 1 12.625 1.25  -25 4.33 0.86 1  1 1
i 1 13     0.25  -25 6.15 0.77 -1 1 1
i 1 14     1.25  -25 6.48 0.24 1  1 0
i 1 15.125 1     -25 3.91 0.62 -1 1 1
i 1 16.125 0.375 -25 1.12 0.33 1  0 1
i 1 16.5   0.25  -25 7.43 0.73 1  1 1
i 1 16.75  0.375 -25 2.59 0.9  -1 0 0
i 1 17.125 1     -25 5.57 0.13 1  0 1
i 1 18.125 1.25  -25 4.08 0.77 1  0 0
i 1 19.25  0.25  -25 8.57 0.37 -1 0 1
i 1 20.25  1.25  -25 2.42 0.3  1  1 0
i 1 20.625 1     -25 4.24 0.52 1  0 1
i 1 20.875 0.375 -25 5.75 0.67 -1 1 1
i 1 21.25  0.25  -25 1.24 0.64 1  0 0
i 1 22.25  0.375 -25 8.26 0.75 1  1 0
i 1 23.375 1     -25 7.23 0.24 -1 0 0
i 1 24.375 1.25  -25 3.9  0.62 1  1 1
i 1 24.75  0.25  -25 6.14 0.58 -1 1 0
i 1 25     1.25  -25 7.11 0.96 1  0 0
i 1 25.375 1     -25 6.33 0.14 1  1 0
i 1 26.375 0.375 -25 8.53 0.92 -1 0 0
i 1 27.5   0.25  -25 7.9  0.4  1  0 1

// END OF FIELD 1  NUMBER OF EVENTS: 41
</CsScore>
</CsoundSynthesizer>
